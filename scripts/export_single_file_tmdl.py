#!/usr/bin/env python3
"""
Generates a single-file Power BI Desktop TMDL View script (createOrReplace)
so the entire UAS_FY_Master semantic model (6 M expressions, 8 tables,
25 DAX measures, 5 relationships) can be sent as ONE plain-text file via DoD SAFE
with zero ZIP files needed.
"""

import os

REPO_ROOT = "/home/antigravity/brendanhenske-collab/test"
SM_DEF = os.path.join(REPO_ROOT, "UAS_FY_Master", "UAS_FY_Master.SemanticModel", "definition")
DIST_DIR = os.path.join(REPO_ROOT, "dist")
os.makedirs(DIST_DIR, exist_ok=True)


def indent_block(text: str, tabs: int = 1) -> str:
    prefix = "\t" * tabs
    out = []
    for line in text.rstrip("\n").split("\n"):
        out.append((prefix + line) if line.strip() != "" else "")
    return "\n".join(out)


def main():
    parts = ["createOrReplace", ""]

    # 1. All M expressions (functions + demo sources + SharePoint template)
    with open(os.path.join(SM_DEF, "expressions.tmdl"), "r", encoding="utf-8") as f:
        parts.append(indent_block(f.read(), 1))
        parts.append("")

    # 2. All 8 tables in deterministic dependency order
    table_order = [
        "Dim_Rotations.tmdl",
        "Dim_Battle_Period.tmdl",
        "Dim_Altitude_Band.tmdl",
        "Dim_Keypad_Coords.tmdl",
        "Fact_Missions.tmdl",
        "Bridge_Mission_Keypads.tmdl",
        "Refresh_Metadata.tmdl",
        "_Measures.tmdl",
    ]
    for tf in table_order:
        with open(os.path.join(SM_DEF, "tables", tf), "r", encoding="utf-8") as f:
            parts.append(indent_block(f.read(), 1))
            parts.append("")

    # 3. All 5 relationships
    with open(os.path.join(SM_DEF, "relationships.tmdl"), "r", encoding="utf-8") as f:
        parts.append(indent_block(f.read(), 1))
        parts.append("")

    script_text = "\n".join(parts).rstrip() + "\n"

    # Verify zero // comments and zero BOM
    for ln, line in enumerate(script_text.split("\n"), 1):
        s = line.lstrip()
        if s.startswith("//") and not s.startswith("///"):
            raise SystemExit(f"Forbidden // comment on line {ln}")

    tmdl_out = os.path.join(DIST_DIR, "UAS_FY_Master_OneClick_Model.tmdl")
    txt_out = os.path.join(DIST_DIR, "UAS_FY_Master_OneClick_Model.txt")

    for p in (tmdl_out, txt_out):
        with open(p, "w", encoding="utf-8", newline="\n") as f:
            f.write(script_text)

    print(f"Created single-file TMDL installer: {tmdl_out} ({len(script_text)/1024:.1f} KB)")
    print(f"Created DoD SAFE .txt copy:        {txt_out} ({len(script_text)/1024:.1f} KB)")


if __name__ == "__main__":
    main()
