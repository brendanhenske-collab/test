#!/usr/bin/env python3
"""
1. Extracts standalone Backup_Scripts (PowerQuery_All_Scripts.pq, DAX_All_Measures.dax)
   directly from the TMDL files so they stay 100% synchronized.
2. Runs strict Power BI Desktop PBIP + TMDL + PBIR validation checks.
3. Computes ground-truth acceptance metrics from the synthetic CSVs for verification.
4. Packages the complete CUI-ready DoD SAFE ZIP archive.
"""

import csv
import json
import os
import re
import zipfile
from datetime import datetime

REPO_ROOT = "/home/antigravity/brendanhenske-collab/test"
PKG_ROOT = os.path.join(REPO_ROOT, "UAS_FY_Master")
SM_DIR = os.path.join(PKG_ROOT, "UAS_FY_Master.SemanticModel")
SM_DEF = os.path.join(SM_DIR, "definition")
RPT_DIR = os.path.join(PKG_ROOT, "UAS_FY_Master.Report")
RPT_DEF = os.path.join(RPT_DIR, "definition")
BACKUP_DIR = os.path.join(PKG_ROOT, "Backup_Scripts")
DIST_ZIP = os.path.join(REPO_ROOT, "dist", "UAS_FY_Master_DoD_SAFE.zip")

VALID_BUCKETS = {
    "barChart": {"Category", "Y", "Series", "Gradient", "Tooltips"},
    "clusteredBarChart": {"Category", "Y", "Series", "Gradient", "Tooltips"},
    "columnChart": {"Category", "Y", "Series", "Gradient", "Tooltips"},
    "clusteredColumnChart": {"Category", "Y", "Series", "Gradient", "Tooltips"},
    "lineChart": {"Category", "Y", "Y2", "Series", "Tooltips"},
    "lineClusteredColumnComboChart": {"Category", "Y", "Y2", "Series", "Tooltips"},
    "lineStackedColumnComboChart": {"Category", "Y", "Y2", "Series", "Tooltips"},
    "scatterChart": {"Category", "X", "Y", "Size", "Series", "Tooltips"},
    "pivotTable": {"Rows", "Columns", "Values"},
    "tableEx": {"Values"},
    "card": {"Values"},
    "slicer": {"Values"},
    "textbox": set(),
    "actionButton": set(),
}


def strip_quotes(name: str) -> str:
    name = name.strip()
    if name.startswith("'") and name.endswith("'"):
        return name[1:-1].replace("''", "'")
    return name


def parse_tmdl_model():
    tables = {}
    expressions = set()

    # Parse expressions.tmdl
    expr_path = os.path.join(SM_DEF, "expressions.tmdl")
    with open(expr_path, "r", encoding="utf-8") as f:
        expr_text = f.read()
    for m in re.finditer(r"^expression\s+('(?:[^']|'')+'|\S+)\s*=", expr_text, re.MULTILINE):
        expressions.add(strip_quotes(m.group(1)))

    # Parse tables/*.tmdl
    tdir = os.path.join(SM_DEF, "tables")
    for fname in sorted(os.listdir(tdir)):
        if not fname.endswith(".tmdl"):
            continue
        fpath = os.path.join(tdir, fname)
        with open(fpath, "r", encoding="utf-8") as f:
            txt = f.read()
        tm = re.search(r"^table\s+('(?:[^']|'')+'|\S+)", txt, re.MULTILINE)
        assert tm, f"No table declaration in {fname}"
        tname = strip_quotes(tm.group(1))
        cols = set()
        meas = set()
        sort_bys = []
        for cm in re.finditer(r"^\tcolumn\s+('(?:[^']|'')+'|\S+)", txt, re.MULTILINE):
            cols.add(strip_quotes(cm.group(1)))
        for mm in re.finditer(r"^\tmeasure\s+('(?:[^']|'')+'|\S+)\s*=", txt, re.MULTILINE):
            meas.add(strip_quotes(mm.group(1)))
        for sm in re.finditer(r"^\t\tsortByColumn:\s+('(?:[^']|'')+'|\S+)", txt, re.MULTILINE):
            sort_bys.append(strip_quotes(sm.group(1)))
        tables[tname] = {"columns": cols, "measures": meas, "sort_bys": sort_bys, "raw": txt}

    return tables, expressions, expr_text


def export_backup_scripts(tables, expr_text):
    os.makedirs(BACKUP_DIR, exist_ok=True)

    # 1. PowerQuery_All_Scripts.pq
    pq_parts = [
        "// =============================================================================",
        "// UAS FY MASTER — STANDALONE POWER QUERY (M) BACKUP PACK",
        "// Auto-extracted from UAS_FY_Master.SemanticModel/definition/",
        "// Use this only if you ever need to rebuild queries manually in a blank PBIX.",
        "// =============================================================================",
        "",
        "// --- SHARED FUNCTIONS & SOURCE TEMPLATES (expressions.tmdl) ---",
        expr_text.strip(),
        "",
        "// --- TABLE PARTITIONS ---",
    ]
    for tname, info in tables.items():
        m = re.search(r"\t\tsource =\n(.*?)\n\tannotation PBI_ResultType", info["raw"], re.DOTALL)
        if m:
            code = "\n".join(line[4:] if line.startswith("\t\t\t\t") else line for line in m.group(1).split("\n"))
            pq_parts.append(f"\n// === TABLE: {tname} ===\n{code.strip()}\n")

    with open(os.path.join(BACKUP_DIR, "PowerQuery_All_Scripts.pq"), "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(pq_parts) + "\n")

    # 2. DAX_All_Measures.dax
    dax_parts = [
        "// =============================================================================",
        "// UAS FY MASTER — STANDALONE DAX MEASURES BACKUP PACK",
        "// Auto-extracted from _Measures.tmdl",
        "// =============================================================================",
        "",
    ]
    raw_m = tables["_Measures"]["raw"]
    for block in re.split(r"(?=^\t(?:///|measure ))", raw_m, flags=re.MULTILINE):
        if "\tmeasure " in block:
            cleaned = "\n".join(line[1:] if line.startswith("\t") else line for line in block.strip("\n").split("\n"))
            dax_parts.append(cleaned + "\n")

    with open(os.path.join(BACKUP_DIR, "DAX_All_Measures.dax"), "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(dax_parts))


def validate_pbip(tables, expressions):
    errors = []

    # 1. BOM & Path Length Check across all files
    max_rel_len = 0
    for dirpath, _, filenames in os.walk(PKG_ROOT):
        for fn in filenames:
            fp = os.path.join(dirpath, fn)
            rel = os.path.relpath(fp, PKG_ROOT)
            max_rel_len = max(max_rel_len, len(rel))
            if len(rel) > 150:
                errors.append(f"Path too long for Windows safety ({len(rel)} chars): {rel}")

            if fn.endswith((".tmdl", ".json", ".pbip", ".pbir", ".pbism", ".platform")):
                with open(fp, "rb") as bf:
                    raw = bf.read()
                if raw.startswith(b"\xef\xbb\xbf"):
                    errors.append(f"UTF-8 BOM detected: {rel}")

            if fn.endswith((".json", ".pbip", ".pbir", ".pbism", ".platform")):
                try:
                    with open(fp, "r", encoding="utf-8") as jf:
                        json.load(jf)
                except Exception as e:
                    errors.append(f"Invalid JSON in {rel}: {e}")

            if fn.endswith(".tmdl"):
                with open(fp, "r", encoding="utf-8") as tf:
                    for ln, line in enumerate(tf, 1):
                        s = line.lstrip()
                        if s.startswith("//") and not s.startswith("///"):
                            errors.append(f"Forbidden // comment in TMDL {rel}:{ln}")
                        if "File.Contents(" in line:
                            errors.append(f"Local File.Contents() blocks Cloud Refresh in {rel}:{ln}")

    # 2. Mandatory .platform files
    for p in [os.path.join(SM_DIR, ".platform"), os.path.join(RPT_DIR, ".platform")]:
        if not os.path.isfile(p):
            errors.append(f"Missing mandatory .platform file: {p}")

    # 3. Namespace collision check (expressions vs tables)
    overlap = set(tables.keys()) & expressions
    if overlap:
        errors.append(f"TMDL namespace collision between expressions and tables: {overlap}")

    # 4. SortByColumn check
    for tname, info in tables.items():
        for sb in info["sort_bys"]:
            if sb not in info["columns"]:
                errors.append(f"Table {tname} sortByColumn '{sb}' not found in columns")

    # 5. Relationships check
    with open(os.path.join(SM_DEF, "relationships.tmdl"), "r", encoding="utf-8") as f:
        rel_txt = f.read()
    for m in re.finditer(r"(?:fromColumn|toColumn):\s+([^\s.]+)\.([^\s]+)", rel_txt):
        t = strip_quotes(m.group(1))
        c = strip_quotes(m.group(2))
        if t not in tables or c not in tables[t]["columns"]:
            errors.append(f"Broken relationship reference: {t}.{c}")

    # 6. version.json & pages.json checks
    vjson = json.load(open(os.path.join(RPT_DEF, "version.json"), encoding="utf-8"))
    if vjson.get("version") != "2.0.0" or "versionMetadata/1.0.0" not in vjson.get("$schema", ""):
        errors.append(f"Invalid version.json: {vjson}")

    pjson = json.load(open(os.path.join(RPT_DEF, "pages", "pages.json"), encoding="utf-8"))
    if not pjson.get("activePageName") or pjson["activePageName"] not in pjson.get("pageOrder", []):
        errors.append("pages.json missing valid activePageName in pageOrder")

    # 7. Registered resources & themeCollection schema consistency check
    rjson = json.load(open(os.path.join(RPT_DEF, "report.json"), encoding="utf-8"))
    rschema = rjson.get("$schema", "")
    is_v3_report = "/report/3." in rschema
    for tk in ("baseTheme", "customTheme"):
        tcfg = rjson.get("themeCollection", {}).get(tk)
        if tcfg and "reportVersionAtImport" in tcfg:
            rv = tcfg["reportVersionAtImport"]
            if is_v3_report and not isinstance(rv, dict):
                errors.append(f"report.json {tk}.reportVersionAtImport must be an object for report 3.x schema")
            if (not is_v3_report) and not isinstance(rv, str):
                errors.append(f"report.json {tk}.reportVersionAtImport must be a string for report 2.x schema")
    for pkg in rjson.get("resourcePackages", []):
        base = "SharedResources" if pkg["type"] == "SharedResources" else "RegisteredResources"
        for item in pkg.get("items", []):
            res_fp = os.path.join(RPT_DIR, "StaticResources", base, item["path"])
            if not os.path.isfile(res_fp):
                errors.append(f"Missing resource file referenced in report.json: {res_fp}")

    # 8. Pages & Visuals deep validation
    visual_count = 0
    for pid in pjson["pageOrder"]:
        pdir = os.path.join(RPT_DEF, "pages", pid)
        pj = json.load(open(os.path.join(pdir, "page.json"), encoding="utf-8"))
        if pj.get("name") != pid:
            errors.append(f"Page folder '{pid}' != page.json name '{pj.get('name')}'")
        vroot = os.path.join(pdir, "visuals")
        for vid in sorted(os.listdir(vroot)):
            vpath = os.path.join(vroot, vid, "visual.json")
            vj = json.load(open(vpath, encoding="utf-8"))
            visual_count += 1
            if vj.get("name") != vid:
                errors.append(f"Visual folder '{vid}' != visual.json name '{vj.get('name')}'")
            raw_str = json.dumps(vj)
            if '"selector": null' in raw_str:
                errors.append(f"Forbidden selector:null in {pid}/{vid}")
            vis = vj["visual"]
            vt = vis["visualType"]
            if vt not in VALID_BUCKETS:
                errors.append(f"Invalid/unverified visualType '{vt}' in {pid}/{vid}")
            if vt == "actionButton" and vj.get("howCreated") != "InsertVisualButton":
                errors.append(f"actionButton missing howCreated='InsertVisualButton' in {pid}/{vid}")
            qstate = vis.get("query", {}).get("queryState", {})
            for bucket, bobj in qstate.items():
                if bucket not in VALID_BUCKETS.get(vt, set()):
                    errors.append(f"Invalid bucket '{bucket}' for visualType '{vt}' in {pid}/{vid}")
                for pr in bobj.get("projections", []):
                    fld = pr.get("field", {})
                    if "Column" in fld:
                        ent = fld["Column"]["Expression"]["SourceRef"]["Entity"]
                        prop = fld["Column"]["Property"]
                        if ent not in tables or prop not in tables[ent]["columns"]:
                            errors.append(f"Unresolved Column ref {ent}.{prop} in {pid}/{vid}")
                    elif "Measure" in fld:
                        ent = fld["Measure"]["Expression"]["SourceRef"]["Entity"]
                        prop = fld["Measure"]["Property"]
                        if ent not in tables or prop not in tables[ent]["measures"]:
                            errors.append(f"Unresolved Measure ref {ent}.{prop} in {pid}/{vid}")

        # Bounds & overlap check per page
        pw, ph = pj.get("width", 1280), pj.get("height", 720)
        boxes = []
        for vid in sorted(os.listdir(vroot)):
            vj = json.load(open(os.path.join(vroot, vid, "visual.json"), encoding="utf-8"))
            p = vj["position"]
            x1, y1, x2, y2 = p["x"], p["y"], p["x"] + p["width"], p["y"] + p["height"]
            if x1 < 0 or y1 < 0 or x2 > pw or y2 > ph:
                errors.append(f"Out-of-bounds visual {pid}/{vid}: ({x1},{y1})-({x2},{y2}) > ({pw},{ph})")
            for o_vid, ox1, oy1, ox2, oy2 in boxes:
                if x1 < ox2 and x2 > ox1 and y1 < oy2 and y2 > oy1:
                    errors.append(f"Overlapping visuals on {pid}: {o_vid} and {vid}")
            boxes.append((vid, x1, y1, x2, y2))

    return errors, len(pjson["pageOrder"]), visual_count, max_rel_len


def compute_ground_truth():
    """Verify exact expected numbers on the 4 real FY26 historical CSVs."""
    totals = {}
    for rot in ["26-05", "26-06", "26-07", "26-10"]:
        fp = os.path.join(PKG_ROOT, "HistoricalData", f"Rotation_{rot}_Historical.csv")
        missions = 0
        flights = 0
        mins = 0.0
        red_flights = 0
        blue_flights = 0
        buf_missions = 0
        with open(fp, encoding="utf-8") as f:
            for row in csv.DictReader(f):
                missions += 1
                fraw = row["Total Flights"].strip().replace(",", "")
                mraw = row["Total flight minutes"].strip().replace(",", "")
                fv = 0 if fraw == "" else int(float(fraw))
                mv = 0.0 if mraw == "" else float(mraw)
                if mv > 14400:
                    mv = 0.0
                flights += fv
                mins += mv
                u = row["CO - BN"].upper()
                if "509" in u or "OPFOR" in u or "GERONIMO" in u:
                    red_flights += fv
                else:
                    blue_flights += fv
                alt = row["MSN Altitude"].upper().replace("SURFACE", "0").replace("SFC", "0").replace("GND", "0")
                nums = [int(x) for x in re.findall(r"\d+", alt)]
                if nums:
                    amin, amax = min(nums), max(nums)
                    if amin < 1300 and amax > 700:
                        buf_missions += 1
        totals[rot] = {
            "missions": missions,
            "flights": flights,
            "hours": round(mins / 60.0, 2),
            "blue_flights": blue_flights,
            "red_flights": red_flights,
            "buf_missions": buf_missions,
        }
    return totals


def create_dod_safe_zip():
    os.makedirs(os.path.dirname(DIST_ZIP), exist_ok=True)
    file_count = 0
    with zipfile.ZipFile(DIST_ZIP, "w", compression=zipfile.ZIP_DEFLATED) as zf:
        for dirpath, _, filenames in os.walk(PKG_ROOT):
            for fn in sorted(filenames):
                full = os.path.join(dirpath, fn)
                arcname = os.path.join("UAS_FY_Master", os.path.relpath(full, PKG_ROOT))
                zf.write(full, arcname)
                file_count += 1
    size_kb = os.path.getsize(DIST_ZIP) / 1024.0
    return file_count, size_kb


def main():
    tables, expressions, expr_text = parse_tmdl_model()
    export_backup_scripts(tables, expr_text)
    errors, num_pages, num_visuals, max_rel_len = validate_pbip(tables, expressions)

    if errors:
        print("VALIDATION FAILED:")
        for e in errors:
            print("  ERROR:", e)
        raise SystemExit(1)

    print("VALIDATION PASSED (0 errors)")
    print(f"  Tables:      {len(tables)} ({', '.join(sorted(tables.keys()))})")
    print(f"  Measures:    {len(tables['_Measures']['measures'])}")
    print(f"  Expressions: {len(expressions)} ({', '.join(sorted(expressions))})")
    print(f"  Pages:       {num_pages}")
    print(f"  Visuals:     {num_visuals}")
    print(f"  Max relpath: {max_rel_len} chars (safe well under Windows 260-char limit)")

    gt = compute_ground_truth()
    print("\nFY26 HISTORICAL DATA GROUND TRUTH:")
    tot_m = sum(v["missions"] for v in gt.values())
    tot_f = sum(v["flights"] for v in gt.values())
    tot_h = round(sum(v["hours"] for v in gt.values()), 2)
    tot_b = sum(v["blue_flights"] for v in gt.values())
    tot_r = sum(v["red_flights"] for v in gt.values())
    tot_buf = sum(v["buf_missions"] for v in gt.values())
    for rot, v in gt.items():
        print(f"  Rotation {rot}: {v['missions']} missions | {v['flights']} flights | {v['hours']:.1f} hrs | BLUE={v['blue_flights']} OPFOR={v['red_flights']} | Admin Buffer={v['buf_missions']}")
    print(f"  FY26 Combined: {tot_m} missions | {tot_f} flights | {tot_h:.1f} hrs | BLUE={tot_b} OPFOR={tot_r} | Admin Buffer={tot_buf}")

    fc, size_kb = create_dod_safe_zip()
    print(f"\nPACKAGED DoD SAFE ZIP: {DIST_ZIP} ({fc} files, {size_kb:.1f} KB)")


if __name__ == "__main__":
    main()

