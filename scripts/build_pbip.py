#!/usr/bin/env python3
"""
Builds the complete, schema-validated Power BI Project (PBIP + TMDL + PBIR)
for the Master FY UAS Airspace & Rotation Tracking Dashboard.

Calibrated directly against the user's actual Gov PBIX (26-10_2.82_UAS_Dashboard.pbix),
exact SharePoint ListSchema XML (Keypad_Tracker_26-10.csv), and Fullerton Keypad Map
(Fullerton_Keypads_Background.jpg, 2174x1093 = exact 18x9 grid):
- Embeds the exact CY25SU11.json base theme from the user's Gov Power BI Desktop build
- Embeds the exact 2174x1093 Fullerton A-R satellite map inside Page 2 Scatter Plotter's plotArea
  (pixel-aligned to X=0..18, Y=0..9 with sub-2px precision!)
- Maps EVERY exact SharePoint Internal Name (DTG, OC_x002f_TCS, UAS, LaunchKeypad, MSNKeypad,
  MSNStatus, TotalFlights, Totalflightminutes, SMRank_x002c_NameBR, SMBR, MonitoringNet,
  MSNAltitude, Notes0, EmergencyContactNumber, MissionClosed, ESTMSNDuration, CO_x002d_BN,
  UASTracker_x0023_, lost_x002f_crashed) AND Display Name
- Handles "Admin" altitude choice -> MEDEVAC Buffer (701-1299) + Crosses_MEDEVAC_Buffer = "Yes"
- Supports Main Box (Fullerton A-R), A-Series (AA-AT), and Fighter Quad (NE/NW/SE/SW)
- 100% native Power BI visuals (replaces legacy custom visuals & broken Flow button)
"""

import base64
import json
import os
import shutil
import uuid
import zipfile

ROOT = "/home/antigravity/brendanhenske-collab/test/UAS_FY_Master"
SM_DIR = os.path.join(ROOT, "UAS_FY_Master.SemanticModel")
SM_DEF = os.path.join(SM_DIR, "definition")
SM_TABLES = os.path.join(SM_DEF, "tables")
SM_CULTURES = os.path.join(SM_DEF, "cultures")

RPT_DIR = os.path.join(ROOT, "UAS_FY_Master.Report")
RPT_DEF = os.path.join(RPT_DIR, "definition")
RPT_PAGES = os.path.join(RPT_DEF, "pages")
RPT_BASE_THEMES = os.path.join(RPT_DIR, "StaticResources", "SharedResources", "BaseThemes")
RPT_REG_RES = os.path.join(RPT_DIR, "StaticResources", "RegisteredResources")

HIST_DIR = os.path.join(ROOT, "HistoricalData")
ORIG_PBIX = "/home/antigravity/upload/37ad8df3-af37-4c0a-ab11-d3f90c4bd05b/26-10_2.82_UAS_Dashboard.pbix"

SCHEMA_VIZ = "https://developer.microsoft.com/json-schemas/fabric/item/report/definition/visualContainer/2.4.0/schema.json"
SCHEMA_PAGE = "https://developer.microsoft.com/json-schemas/fabric/item/report/definition/page/2.0.0/schema.json"
SCHEMA_PAGES = "https://developer.microsoft.com/json-schemas/fabric/item/report/definition/pagesMetadata/1.0.0/schema.json"
SCHEMA_REPORT = "https://developer.microsoft.com/json-schemas/fabric/item/report/definition/report/2.1.0/schema.json"
SCHEMA_VERSION = "https://developer.microsoft.com/json-schemas/fabric/item/report/definition/versionMetadata/1.0.0/schema.json"
SCHEMA_PBIR = "https://developer.microsoft.com/json-schemas/fabric/item/report/definitionProperties/2.0.0/schema.json"
SCHEMA_PBISM = "https://developer.microsoft.com/json-schemas/fabric/item/semanticModel/definitionProperties/1.0.0/schema.json"
SCHEMA_PLATFORM = "https://developer.microsoft.com/json-schemas/fabric/gitIntegration/platformProperties/2.0.0/schema.json"


def stable_guid(seed: str) -> str:
    return str(uuid.uuid5(uuid.NAMESPACE_DNS, f"uas.fy.master.{seed}"))


def write_utf8(path: str, text: str) -> None:
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w", encoding="utf-8", newline="\n") as f:
        f.write(text)


def write_json(path: str, obj: dict) -> None:
    write_utf8(path, json.dumps(obj, indent=2, ensure_ascii=False) + "\n")


def read_b64(path: str) -> str:
    with open(path, "rb") as f:
        return base64.b64encode(f.read()).decode("ascii")


def indent_m(m_code: str, tabs: int) -> str:
    prefix = "\t" * tabs
    lines = m_code.strip("\n").split("\n")
    return "\n".join((prefix + line) if line.strip() != "" else "" for line in lines)


def tmdl_quote(name: str) -> str:
    special = set(" .:=+-*/()[]{}'\"#,")
    if any(c in special for c in name) or (name and name[0].isdigit()):
        return "'" + name.replace("'", "''") + "'"
    return name


def clean_old_build():
    for d in (SM_DIR, RPT_DIR):
        if os.path.isdir(d):
            shutil.rmtree(d)


# =============================================================================
# 1. PROJECT SHELL FILES
# =============================================================================
def build_shell_files():
    write_json(
        os.path.join(ROOT, "UAS_FY_Master.pbip"),
        {
            "$schema": "https://developer.microsoft.com/json-schemas/fabric/pbip/pbipProperties/1.0.0/schema.json",
            "version": "1.0",
            "artifacts": [{"report": {"path": "UAS_FY_Master.Report"}}],
            "settings": {"enableAutoRecovery": True},
        },
    )
    write_utf8(
        os.path.join(ROOT, ".gitignore"),
        "**/.pbi/localSettings.json\n**/.pbi/cache.abf\n",
    )
    write_json(
        os.path.join(SM_DIR, ".platform"),
        {
            "$schema": SCHEMA_PLATFORM,
            "metadata": {"type": "SemanticModel", "displayName": "UAS_FY_Master"},
            "config": {"version": "2.0", "logicalId": stable_guid("platform.semanticmodel")},
        },
    )
    write_json(
        os.path.join(SM_DIR, "definition.pbism"),
        {"$schema": SCHEMA_PBISM, "version": "4.2", "settings": {}},
    )
    write_json(
        os.path.join(RPT_DIR, ".platform"),
        {
            "$schema": SCHEMA_PLATFORM,
            "metadata": {"type": "Report", "displayName": "UAS_FY_Master"},
            "config": {"version": "2.0", "logicalId": stable_guid("platform.report")},
        },
    )
    write_json(
        os.path.join(RPT_DIR, "definition.pbir"),
        {
            "$schema": SCHEMA_PBIR,
            "version": "4.0",
            "datasetReference": {"byPath": {"path": "../UAS_FY_Master.SemanticModel"}},
        },
    )


# =============================================================================
# 2. SEMANTIC MODEL (TMDL)
# =============================================================================
def build_semantic_model():
    write_utf8(os.path.join(SM_DEF, "database.tmdl"), "database\n\tcompatibilityLevel: 1567\n")
    write_utf8(os.path.join(SM_CULTURES, "en-US.tmdl"), "cultureInfo en-US\n")

    tables = [
        "Dim_Rotations",
        "Dim_Battle_Period",
        "Dim_Altitude_Band",
        "Dim_Keypad_Coords",
        "Dim_Weather_Daily",
        "Fact_Missions",
        "Bridge_Mission_Keypads",
        "Refresh_Metadata",
        "_Measures",
    ]
    query_order = [
        "p_Enable_New_Rotation",
        "p_New_Source_Type",
        "p_New_Rotation_Code",
        "p_New_MBCT_Unit",
        "p_New_T1_Start_Date",
        "p_New_RSOI_Days",
        "p_New_FOF_Days",
        "p_New_SharePoint_Site_URL",
        "p_New_SharePoint_List_Name",
        "p_Weather_Source_Mode",
        "fn_ExpandKeypads",
        "fn_ParseAltitude",
        "fn_NormalizeRotationList",
        "SRC_Hist_26_05",
        "SRC_Hist_26_06",
        "SRC_Hist_26_07",
        "SRC_Hist_26_10",
        "SRC_Weather_Embedded_FY26",
        "SRC_Weather_Live_OpenMeteo",
        "SRC_Active_Rotation",
        "SRC_SharePoint_TEMPLATE",
        "SRC_CSV_TEMPLATE",
        "Dim_Rotations",
        "Dim_Battle_Period",
        "Dim_Altitude_Band",
        "Dim_Keypad_Coords",
        "Dim_Weather_Daily",
        "Fact_Missions",
        "Bridge_Mission_Keypads",
        "Refresh_Metadata",
    ]
    model_lines = [
        "model Model",
        "\tculture: en-US",
        "\tdefaultPowerBIDataSourceVersion: powerBI_V3",
        "\tsourceQueryCulture: en-US",
        "\tdataAccessOptions",
        "\t\tlegacyRedirects",
        "\t\treturnErrorValuesAsNull",
        "",
        f"\tannotation PBI_QueryOrder = {json.dumps(query_order)}",
        "\tannotation __PBI_TimeIntelligenceEnabled = 0",
        "",
    ]
    for t in tables:
        model_lines.append(f"ref table {tmdl_quote(t)}")
    model_lines.append("")
    model_lines.append("ref cultureInfo en-US")
    write_utf8(os.path.join(SM_DEF, "model.tmdl"), "\n".join(model_lines) + "\n")

    rels = [
        ("rel_missions_rotations", "Fact_Missions", "Rotation", "Dim_Rotations", "Rotation"),
        ("rel_missions_battleperiod", "Fact_Missions", "Battle_Period", "Dim_Battle_Period", "Battle_Period"),
        ("rel_missions_altband", "Fact_Missions", "Altitude_Band", "Dim_Altitude_Band", "Altitude_Band"),
        ("rel_missions_weather", "Fact_Missions", "Report_Date", "Dim_Weather_Daily", "Weather_Date"),
        ("rel_bridge_missions", "Bridge_Mission_Keypads", "Mission_Key", "Fact_Missions", "Mission_Key"),
        ("rel_bridge_keypads", "Bridge_Mission_Keypads", "Keypad_ID", "Dim_Keypad_Coords", "Keypad_ID"),
    ]
    rel_blocks = []
    for rname, ft, fc, tt, tc in rels:
        rel_blocks.append(
            f"relationship {stable_guid(rname)}\n"
            f"\tfromColumn: {tmdl_quote(ft)}.{tmdl_quote(fc)}\n"
            f"\ttoColumn: {tmdl_quote(tt)}.{tmdl_quote(tc)}\n"
        )
    write_utf8(os.path.join(SM_DEF, "relationships.tmdl"), "\n".join(rel_blocks))

    b64_2605 = read_b64(os.path.join(HIST_DIR, "Rotation_26-05_Historical.csv"))
    b64_2606 = read_b64(os.path.join(HIST_DIR, "Rotation_26-06_Historical.csv"))
    b64_2607 = read_b64(os.path.join(HIST_DIR, "Rotation_26-07_Historical.csv"))
    b64_2610 = read_b64(os.path.join(HIST_DIR, "Rotation_26-10_Historical.csv"))
    b64_weather = read_b64(os.path.join(HIST_DIR, "FortPolk_Weather_FY26.csv"))

    # Hardened fn_ExpandKeypads v4: strips JSON MultiChoice ["O5","O6"], fixes 04->O4 typos,
    # carries forward block letters ("O4, 5, 6"), splits space-separated keypads ("P4 P5"),
    # expands concatenated digits ("J589", "O5689"), ranges ("AK1-9"), slashes ("AM1/4/5/7/8"),
    # whole-block letter entries (["I","C","J","K","D","E"]), and Fighter Quad / QUADS!
    m_expand_keypads = """let
    fn = (rawText as nullable text) as list =>
        let
            ValidBlocks = {
                "A","B","C","D","E","F","G","H","I","J","K","L","M","N","O","P","Q","R",
                "AA","AB","AC","AD","AE","AF","AG","AH","AI","AJ","AK","AL","AM","AN","AO","AP","AQ","AR","AS","AT"
            },
            Raw0 = if rawText = null then "" else Text.Upper(rawText),
            StripJson = Text.Remove(Raw0, {"[", "]", Character.FromNumber(34), "'"}),
            NormSep = Text.Replace(Text.Replace(Text.Replace(StripJson, ";", ","), "#(lf)", ","), "#(cr)", ","),
            CommaTokens = List.Select(List.Transform(Text.Split(NormSep, ","), each Text.Trim(_)), each _ <> ""),
            SplitSpaces = List.Combine(
                List.Transform(
                    CommaTokens,
                    (tok) =>
                        if Text.Contains(tok, "FIGHTER QUAD") or Text.Contains(tok, "FOUR QUAD") or tok = "QUADS" then {tok}
                        else if Text.Contains(tok, " ") then
                            let
                                Parts = List.Select(Text.Split(tok, " "), each _ <> ""),
                                HasMultipleKps = List.Count(List.Select(Parts, each Text.Select(_, {"A".."Z"}) <> "")) > 1
                            in
                                if HasMultipleKps then Parts else {Text.Replace(tok, " ", "")}
                        else {tok}
                )
            ),
            HasProse = List.AnyTrue(
                List.Transform(
                    SplitSpaces,
                    each Text.Length(Text.Select(_, {"A".."Z"})) >= 4
                        and not Text.Contains(_, "QUAD")
                        and not Text.Contains(_, "FIGHTER")
                        and not Text.Contains(_, "FOUR")
                )
            ),
            FixZeroO = List.Transform(
                SplitSpaces,
                (tok) =>
                    if Text.StartsWith(tok, "0") and Text.Length(tok) >= 2 and List.Contains({"1".."9"}, Text.At(tok, 1))
                    then "O" & Text.Range(tok, 1)
                    else tok
            ),
            Carried = List.Accumulate(
                FixZeroO,
                [LastBlock = "", Items = {}],
                (state, tok) =>
                    let
                        IsFQ = Text.Contains(tok, "FIGHTER QUAD") or Text.Contains(tok, "FOUR QUAD") or tok = "QUADS",
                        Letters = Text.Select(tok, {"A".."Z"}),
                        Rest = Text.Remove(tok, {"A".."Z"}),
                        UseBlock = if Letters <> "" then Letters else state[LastBlock],
                        Expanded =
                            if IsFQ then
                                if Text.Contains(tok, "NE") then {"FQ-NE"}
                                else if Text.Contains(tok, "NW") then {"FQ-NW"}
                                else if Text.Contains(tok, "SE") then {"FQ-SE"}
                                else if Text.Contains(tok, "SW") then {"FQ-SW"}
                                else {"FQ-NE", "FQ-NW", "FQ-SE", "FQ-SW"}
                            else if Rest = "" and (not HasProse) and List.Contains(ValidBlocks, Letters) and tok = Letters then
                                List.Transform({1..9}, each Letters & Text.From(_))
                            else if UseBlock = "" or Rest = "" then {}
                            else
                                List.Combine(
                                    List.Transform(
                                        List.Select(Text.Split(Rest, "/"), each _ <> ""),
                                        (p) =>
                                            if Text.Contains(p, "-") then
                                                let
                                                    B = Text.Split(p, "-"),
                                                    S = try Number.FromText(B{0}) otherwise null,
                                                    E = try Number.FromText(B{1}) otherwise null
                                                in
                                                    if S <> null and E <> null and S >= 1 and E <= 9 and S <= E
                                                    then List.Transform({S..E}, each UseBlock & Text.From(_))
                                                    else {}
                                            else
                                                let
                                                    Digits = Text.Select(p, {"1".."9"}),
                                                    OnlyDigits = Text.Length(Digits) = Text.Length(p) and Text.Length(Digits) >= 1 and Text.Length(Digits) <= 9
                                                in
                                                    if OnlyDigits and Text.Length(Digits) = 1 then {UseBlock & Digits}
                                                    else if OnlyDigits and Text.Length(Digits) > 1 and Text.Length(Digits) <= 6 then
                                                        List.Transform(Text.ToList(Digits), each UseBlock & _)
                                                    else {}
                                    )
                                )
                    in
                        [
                            LastBlock = if (not IsFQ) and Letters <> "" then Letters else state[LastBlock],
                            Items = List.Combine({state[Items], Expanded})
                        ]
            ),
            Combined = List.Distinct(Carried[Items])
        in
            Combined
in
    fn"""

    # Enhanced fn_ParseAltitude: handles numeric spans, SFC/GND, word-only "Low"/"High", AND SharePoint choice "Admin"!
    m_parse_altitude = """let
    fn = (rawAlt as nullable text) as record =>
        let
            Raw = if rawAlt = null then "" else Text.Upper(Text.Trim(rawAlt)),
            IsAdminText = Text.Contains(Raw, "ADMIN"),
            SubSfc = Text.Replace(Text.Replace(Text.Replace(Raw, "SURFACE", "0"), "SFC", "0"), "GND", "0"),
            SubSep = Text.Replace(Text.Replace(SubSfc, "TO", "-"), "/", "-"),
            DigitsOnly = Text.Select(SubSep, {"0".."9", "-"}),
            Parts = List.Select(Text.Split(DigitsOnly, "-"), each _ <> ""),
            Nums = List.RemoveNulls(List.Transform(Parts, each try Number.FromText(_) otherwise null)),
            IsLowWord = (not IsAdminText) and List.Count(Nums) = 0 and Text.Contains(Raw, "LOW"),
            IsHighWord = (not IsAdminText) and List.Count(Nums) = 0 and Text.Contains(Raw, "HIGH"),
            AltMin =
                if IsAdminText and List.Count(Nums) = 0 then 701
                else if IsLowWord then 0
                else if IsHighWord then 1300
                else if List.Count(Nums) = 0 then null
                else List.Min(Nums),
            AltMax =
                if IsAdminText and List.Count(Nums) = 0 then 1299
                else if IsLowWord then 700
                else if IsHighWord then 2500
                else if List.Count(Nums) = 0 then null
                else List.Max(Nums),
            InAdminBuffer =
                if IsAdminText or (AltMin <> null and AltMax <> null and AltMin < 1300 and AltMax > 700)
                then "Yes"
                else "No",
            Band =
                if IsAdminText then "Admin Buffer (701-1299)"
                else if AltMax = null then "Unreported"
                else if AltMax <= 700 then "Low (SFC-700)"
                else if AltMin < 1300 and AltMax > 700 then "Admin Buffer (701-1299)"
                else if AltMin >= 1300 and AltMax <= 2500 then "High (1300-2500)"
                else "Above 2500 (>2500)"
        in
            [
                Alt_Min = AltMin,
                Alt_Max = AltMax,
                Altitude_Band = Band,
                In_Admin_Buffer = InAdminBuffer
            ]
in
    fn"""

    # Enhanced fn_NormalizeRotationList: maps EVERY exact SharePoint Internal Name + Display Name,
    # recovers Excel date-mangled unit names (e.g. 4-Feb -> 2-4, Feb-30 -> 2-30), and guards outliers!
    m_normalize_rotation = """let
    fn = (rawTable as table, rotationCode as text) as table =>
        let
            ColNames = Table.ColumnNames(rawTable),
            MonthMap = [JAN="1", FEB="2", MAR="3", APR="4", MAY="5", JUN="6", JUL="7", AUG="8", SEP="9", OCT="10", NOV="11", DEC="12"],
            UnmangleExcelUnit = (u as text) as text =>
                let
                    Parts = Text.Split(u, "-")
                in
                    if List.Count(Parts) = 2 then
                        let
                            P0 = Text.Trim(Parts{0}),
                            P1 = Text.Trim(Parts{1}),
                            M0 = Record.FieldOrDefault(MonthMap, P0, null),
                            M1 = Record.FieldOrDefault(MonthMap, P1, null),
                            N0 = try Number.FromText(P0) otherwise null,
                            N1 = try Number.FromText(P1) otherwise null
                        in
                            if M0 <> null and N1 <> null then M0 & "-" & Text.From(N1)
                            else if M1 <> null and N0 <> null then M1 & "-" & Text.From(N0)
                            else u
                    else u,
            ToTextSafe = (val as any) as nullable text =>
                if val = null then null
                else if Value.Is(val, type list) then
                    Text.Combine(
                        List.Transform(
                            val,
                            each if Value.Is(_, type record)
                                then (try Text.From(Record.Field(_, "Value")) otherwise "")
                                else (try Text.From(_) otherwise "")
                        ),
                        ", "
                    )
                else if Value.Is(val, type record) then
                    (try Text.From(Record.Field(val, "Value"))
                     otherwise try Text.From(Record.Field(val, "Title"))
                     otherwise null)
                else Text.From(val),
            FindCol = (candidates as list) as nullable text =>
                let
                    UpperMap = List.Transform(ColNames, each [Orig = _, Upper = Text.Upper(Text.Trim(_))]),
                    CandUpper = List.Transform(candidates, each Text.Upper(Text.Trim(_))),
                    Matches = List.Select(UpperMap, each List.Contains(CandUpper, [Upper]))
                in
                    if List.Count(Matches) > 0 then Matches{0}[Orig] else null,
            GetVal = (row as record, candidates as list) as any =>
                let
                    UpperMap = List.Transform(ColNames, each [Orig = _, Upper = Text.Upper(Text.Trim(_))]),
                    CandUpper = List.Transform(candidates, each Text.Upper(Text.Trim(_))),
                    OrderedCols = List.RemoveNulls(
                        List.Transform(
                            CandUpper,
                            (cu) =>
                                let m = List.Select(UpperMap, each [Upper] = cu)
                                in if List.Count(m) > 0 then m{0}[Orig] else null
                        )
                    ),
                    NonBlankVals = List.Select(
                        List.Transform(OrderedCols, each Record.FieldOrDefault(row, _, null)),
                        each _ <> null and Text.Trim(ToTextSafe(_)) <> ""
                    )
                in
                    if List.Count(NonBlankVals) > 0 then NonBlankVals{0} else null,
            ParseNumSafe = (val as any) as nullable number =>
                if val = null then null
                else
                    let
                        t = Text.Trim(Text.Replace(Text.From(val), ",", ""))
                    in
                        if t = "" then null else try Number.FromText(t, "en-US") otherwise try Number.From(val) otherwise null,
            HasNotes0 = FindCol({"Notes0"}) <> null,
            AddedIndex = Table.AddIndexColumn(rawTable, "_RowIdx", 1, 1, Int64.Type),
            Normalized = Table.AddColumn(
                AddedIndex,
                "_Rec",
                (row) =>
                    let
                        IdRaw = ToTextSafe(GetVal(row, {"ID", "Item ID"})),
                        MissionKey = rotationCode & "-" & (if IdRaw <> null and IdRaw <> "" then IdRaw else Text.From(row[_RowIdx])),
                        StatusRaw = ToTextSafe(GetVal(row, {"MSN Status", "MSNStatus", "Status"})),
                        StatusClean = if StatusRaw = null or Text.Trim(StatusRaw) = "" then "Unknown" else Text.Trim(StatusRaw),
                        FlightStatRaw = ToTextSafe(GetVal(row, if HasNotes0 then {"Flight Status", "Notes"} else {"Flight Status"})),
                        RepRaw = GetVal(row, {"Report Time", "DTG", "Report_Time", "Created"}),
                        RepDT = try DateTime.From(RepRaw, "en-US") otherwise try DateTime.FromText(Text.From(RepRaw), "en-US") otherwise null,
                        RepDate = if RepDT = null then null else Date.From(RepDT),
                        CloseRaw = GetVal(row, {"Mission Closed", "MissionClosed", "Mission_Closed"}),
                        CloseDT = try DateTime.From(CloseRaw, "en-US") otherwise try DateTime.FromText(Text.From(CloseRaw), "en-US") otherwise null,
                        EstDur = ToTextSafe(GetVal(row, {"EST MSN Duration", "ESTMSNDuration", "Est Duration"})),
                        OctCS = ToTextSafe(GetVal(row, {"OC/T Callsign", "OC_x002f_TCS", "OCT Callsign"})),
                        UnitRaw0 = ToTextSafe(GetVal(row, {"CO - BN", "CO_x002d_BN", "CO/BN", "Unit"})),
                        UnitRaw = if UnitRaw0 = null or Text.Trim(UnitRaw0) = "" then "Unspecified" else Text.Trim(UnitRaw0),
                        UnitUp = UnmangleExcelUnit(Text.Upper(UnitRaw)),
                        UnitClean =
                            if Text.Contains(UnitUp, "509") or Text.Contains(UnitUp, "OPFOR") or Text.Contains(UnitUp, "GERONIMO") then "1-509th (OPFOR)"
                            else if Text.Contains(UnitUp, "1-325") or Text.Contains(UnitUp, "1325") then "1-325"
                            else if Text.Contains(UnitUp, "2-325") then "2-325"
                            else if Text.Contains(UnitUp, "2-508") or Text.Contains(UnitUp, "2508") then "2-508"
                            else if Text.Contains(UnitUp, "1-508") then "1-508"
                            else if Text.Contains(UnitUp, "1-505") or Text.Contains(UnitUp, "1505") then "1-505"
                            else if Text.Contains(UnitUp, "2-506") then "2-506"
                            else if Text.Contains(UnitUp, "1-506") then "1-506"
                            else if Text.Contains(UnitUp, "1-187") then "1-187"
                            else if Text.Contains(UnitUp, "3-187") then "3-187"
                            else if Text.Contains(UnitUp, "1-326") then "1-326"
                            else if Text.Contains(UnitUp, "1-23") then "1-23"
                            else if Text.Contains(UnitUp, "2-4") then "2-4 IN"
                            else if Text.Contains(UnitUp, "2-30") or Text.Contains(UnitUp, "230") then "2-30 IN"
                            else if Text.Contains(UnitUp, "2-2") or UnitUp = "B CO 22" or UnitUp = "LUS 22 BN" then "2-2 IN"
                            else if Text.Contains(UnitUp, "5-25") then "5-25 FA"
                            else if Text.Contains(UnitUp, "1-5 AV") or UnitUp = "1-5" then "1-5 AVN"
                            else if Text.Contains(UnitUp, "710") or Text.Contains(UnitUp, "7-10") then "710 BSB / LSB"
                            else if UnitUp = "SF" or UnitUp = "SOF" or Text.Contains(UnitUp, "SPECIAL FORCES") or Text.Contains(UnitUp, "SOFD") then "SOFD / SF"
                            else if Text.Contains(UnitUp, "MFRC") then "MFRC"
                            else if Text.Contains(UnitUp, "2F") then "2F UAS"
                            else if UnitUp <> Text.Upper(UnitRaw) then UnitUp
                            else UnitRaw,
                        Force =
                            if Text.Contains(UnitUp, "509") or Text.Contains(UnitUp, "OPFOR") or Text.Contains(UnitUp, "GERONIMO")
                            then "RED"
                            else "BLUE",
                        AcRaw0 = ToTextSafe(GetVal(row, {"Aircraft Type", "UAS", "System Type", "UAS Type"})),
                        AcRaw = if AcRaw0 = null or Text.Trim(AcRaw0) = "" then "Unspecified" else Text.Trim(AcRaw0),
                        AcUp = Text.Upper(AcRaw),
                        AcClean =
                            if AcUp = "BUMBELBEE" or AcUp = "BUMBLEBEE" then "Bumblebee"
                            else if Text.Contains(AcUp, "TEAL 3") or Text.Contains(AcUp, "BLACK WID") then "Teal 3/Black Widow"
                            else if Text.Contains(AcUp, "MAVIK") or Text.Contains(AcUp, "MAVIC") or Text.Contains(AcUp, "MAVICK") or Text.Contains(AcUp, "MAVRICK") then "DJI Mavic"
                            else if AcUp = "SKYDIO" then "Skydio"
                            else if AcUp = "MANNED" then "Manned"
                            else if AcUp = "VECTOR" then "Vector"
                            else if AcUp = "C-100" or AcUp = "C100" then "C100"
                            else if AcUp = "228A" then "RQ-28A"
                            else if AcUp = "VHA TETHERED" then "VHA Tethered"
                            else if Text.Contains(AcUp, "GHOST") then "Ghost X"
                            else if Text.Contains(AcUp, "ARIES") or Text.Contains(AcUp, "AERIES") or Text.Contains(AcUp, "HELIO ARES") or Text.Contains(AcUp, "HELIO AIR") then "Hylio Aries"
                            else if Text.Contains(AcUp, "SKYLORD") then "SKYLORD"
                            else AcRaw,
                        LaunchRaw = ToTextSafe(GetVal(row, {"Launch Keypad", "LaunchKeypad", "Launch_Keypad"})),
                        LaunchClean =
                            if LaunchRaw = null then ""
                            else if Text.Contains(Text.Upper(LaunchRaw), "FIGHTER QUAD") then Text.Trim(LaunchRaw)
                            else Text.Upper(Text.Trim(Text.Replace(LaunchRaw, " ", ""))),
                        MsnKpRaw0 = ToTextSafe(GetVal(row, {"MSN Keypad", "MSNKeypad", "MSN_Keypad"})),
                        MsnKpRaw = if MsnKpRaw0 = null then "" else Text.Trim(MsnKpRaw0),
                        AltRaw0 = ToTextSafe(GetVal(row, {"MSN Altitude", "MSNAltitude", "Altitude"})),
                        AltRaw = if AltRaw0 = null then "" else Text.Trim(AltRaw0),
                        AltRec = fn_ParseAltitude(AltRaw),
                        FlightsNum = ParseNumSafe(GetVal(row, {"Total Flights", "TotalFlights", "Total_Flights"})),
                        MinsRawNum = ParseNumSafe(GetVal(row, {"Total flight minutes", "Totalflightminutes", "Total Flight Minutes", "Total_Flight_Minutes"})),
                        MinsOutlier = if MinsRawNum <> null and MinsRawNum > 14400 then "Yes (>240h)" else "No",
                        MinsClean = if MinsRawNum = null or MinsRawNum > 14400 then null else MinsRawNum,
                        FlightHrs = if MinsClean = null then null else MinsClean / 60.0,
                        MonNet = ToTextSafe(GetVal(row, {"Monitoring Net", "MonitoringNet"})),
                        TrackerNum = ToTextSafe(GetVal(row, {"UAS Tracker #", "UAS Tracker %23", "UASTracker_x0023_", "UAS_Tracker"})),
                        SmName = ToTextSafe(GetVal(row, {"SM Rank, Name", "SMRank_x002c_NameBR", "SM Rank Name"})),
                        SmRoster = ToTextSafe(GetVal(row, {"SM Battle Roster", "SMBR"})),
                        EmergContact = ToTextSafe(GetVal(row, {"Emergency Contact Number", "EmergencyContactNumber"})),
                        NotesTxt = ToTextSafe(GetVal(row, if HasNotes0 then {"Notes0"} else {"Notes"})),
                        LostCrashed = ToTextSafe(GetVal(row, {"lost / crashed", "lost / crashed ", "lost_x002f_crashed"}))
                    in
                        [
                            Mission_Key = MissionKey,
                            Rotation = rotationCode,
                            MSN_Status = StatusClean,
                            Flight_Status = FlightStatRaw,
                            Report_Time = RepDT,
                            Report_Date = RepDate,
                            Mission_Closed = CloseDT,
                            EST_MSN_Duration = EstDur,
                            OC_T_Callsign = OctCS,
                            Unit_Raw = UnitRaw,
                            Unit_Clean = UnitClean,
                            Force = Force,
                            Aircraft_Raw = AcRaw,
                            Aircraft_Clean = AcClean,
                            Launch_Keypad = LaunchClean,
                            MSN_Keypad_Raw = MsnKpRaw,
                            MSN_Altitude_Raw = AltRaw,
                            Alt_Min = AltRec[Alt_Min],
                            Alt_Max = AltRec[Alt_Max],
                            Altitude_Band = AltRec[Altitude_Band],
                            In_Admin_Buffer = AltRec[In_Admin_Buffer],
                            Total_Flights = FlightsNum,
                            Total_Flight_Minutes = MinsClean,
                            Minutes_Outlier_Flag = MinsOutlier,
                            Flight_Hours = FlightHrs,
                            Monitoring_Net = MonNet,
                            UAS_Tracker_Num = TrackerNum,
                            SM_Rank_Name = SmName,
                            SM_Battle_Roster = SmRoster,
                            Emergency_Contact = EmergContact,
                            Notes = NotesTxt,
                            Lost_Crashed = LostCrashed
                        ]
            ),
            Expanded = Table.ExpandRecordColumn(
                Table.SelectColumns(Normalized, {"_Rec"}),
                "_Rec",
                {
                    "Mission_Key", "Rotation", "MSN_Status", "Flight_Status", "Report_Time", "Report_Date",
                    "Mission_Closed", "EST_MSN_Duration", "OC_T_Callsign", "Unit_Raw", "Unit_Clean",
                    "Force", "Aircraft_Raw", "Aircraft_Clean", "Launch_Keypad", "MSN_Keypad_Raw",
                    "MSN_Altitude_Raw", "Alt_Min", "Alt_Max", "Altitude_Band", "In_Admin_Buffer",
                    "Total_Flights", "Total_Flight_Minutes", "Minutes_Outlier_Flag", "Flight_Hours", "Monitoring_Net",
                    "UAS_Tracker_Num", "SM_Rank_Name", "SM_Battle_Roster", "Emergency_Contact", "Notes", "Lost_Crashed"
                }
            )
        in
            Expanded
in
    fn"""

    def make_hist_m(b64_str: str, rot_code: str) -> str:
        return f"""let
    RawCsv = Csv.Document(
        Binary.FromText("{b64_str}", BinaryEncoding.Base64),
        [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]
    ),
    Promoted = Table.PromoteHeaders(RawCsv, [PromoteAllScalars=true]),
    Normalized = fn_NormalizeRotationList(Promoted, "{rot_code}")
in
    Normalized"""

    m_hist_2605 = make_hist_m(b64_2605, "26-05")
    m_hist_2606 = make_hist_m(b64_2606, "26-06")
    m_hist_2607 = make_hist_m(b64_2607, "26-07")
    m_hist_2610 = make_hist_m(b64_2610, "26-10")

    m_weather_embedded = f"""let
    RawCsv = Csv.Document(
        Binary.FromText("{b64_weather}", BinaryEncoding.Base64),
        [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]
    ),
    Promoted = Table.PromoteHeaders(RawCsv, [PromoteAllScalars=true]),
    Typed = Table.TransformColumnTypes(
        Promoted,
        {{
            {{"Weather_Date", type date}},
            {{"Precip_In", type number}},
            {{"Rain_In", type number}},
            {{"Wind_Max_kt", type number}},
            {{"Wind_Gust_kt", type number}},
            {{"Temp_Max_F", type number}},
            {{"Temp_Min_F", type number}},
            {{"WMO_Code", Int64.Type}},
            {{"Weather_Desc", type text}}
        }}
    ),
    WithSource = Table.AddColumn(Typed, "Weather_Source", each "Embedded FY26 Baseline (Fort Polk)", type text)
in
    WithSource"""

    m_weather_live = """let
    WmoLabel = (code as nullable number) as text =>
        if code = null then "Unknown"
        else if code = 0 then "Clear Sky"
        else if code = 1 or code = 2 or code = 3 then "Partly Cloudy / Overcast"
        else if code = 45 or code = 48 then "Fog / Mist"
        else if code >= 51 and code <= 57 then "Drizzle"
        else if code >= 61 and code <= 67 then "Rain"
        else if code >= 80 and code <= 82 then "Rain Showers"
        else if code >= 95 and code <= 99 then "Thunderstorm"
        else "WMO " & Text.From(code),
    EndArchiveDate = Date.AddDays(Date.From(DateTimeZone.UtcNow()), -2),
    EndArchiveStr = Date.ToText(if EndArchiveDate < #date(2026, 3, 2) then #date(2026, 3, 2) else EndArchiveDate, "yyyy-MM-dd"),
    RawBytes = Web.Contents(
        "https://archive-api.open-meteo.com",
        [
            RelativePath = "v1/archive",
            Headers = [#"Accept-Encoding" = "identity"],
            Query = [
                latitude = "31.045",
                longitude = "-93.192",
                start_date = "2026-03-01",
                end_date = EndArchiveStr,
                daily = "precipitation_sum,rain_sum,wind_speed_10m_max,wind_gusts_10m_max,temperature_2m_max,temperature_2m_min,weather_code",
                wind_speed_unit = "kn",
                precipitation_unit = "inch",
                temperature_unit = "fahrenheit",
                timezone = "America/Chicago"
            ]
        ]
    ),
    JsonDoc = Json.Document(RawBytes),
    d = JsonDoc[daily],
    times = d[time],
    n = List.Count(times),
    precips = d[precipitation_sum],
    rains = d[rain_sum],
    winds = d[wind_speed_10m_max],
    gusts = d[wind_gusts_10m_max],
    tmaxs = d[temperature_2m_max],
    tmins = d[temperature_2m_min],
    wmos = d[weather_code],
    rows =
        if n = 0 then {}
        else List.Transform(
            {0..n - 1},
            (i) =>
                let
                    wc = if wmos{i} = null then null else Int64.From(wmos{i})
                in
                    {
                        Date.FromText(times{i}),
                        if precips{i} = null then 0 else Number.From(precips{i}),
                        if rains{i} = null then 0 else Number.From(rains{i}),
                        if winds{i} = null then 0 else Number.From(winds{i}),
                        if gusts{i} = null then 0 else Number.From(gusts{i}),
                        if tmaxs{i} = null then null else Number.From(tmaxs{i}),
                        if tmins{i} = null then null else Number.From(tmins{i}),
                        wc,
                        WmoLabel(wc),
                        "Live Open-Meteo (Fort Polk)"
                    }
        ),
    Result = #table(
        type table [
            Weather_Date = date,
            Precip_In = number,
            Rain_In = number,
            Wind_Max_kt = number,
            Wind_Gust_kt = number,
            Temp_Max_F = nullable number,
            Temp_Min_F = nullable number,
            WMO_Code = nullable Int64.Type,
            Weather_Desc = text,
            Weather_Source = text
        ],
        rows
    )
in
    Result"""

    # Active rotation loader driven directly by Power BI Parameters (Home -> Transform data -> Edit parameters)!
    m_active_rot = """let
    EmptySchema = #table(
        {
            "Mission_Key", "Rotation", "MSN_Status", "Flight_Status", "Report_Time", "Report_Date",
            "Mission_Closed", "EST_MSN_Duration", "OC_T_Callsign", "Unit_Raw", "Unit_Clean",
            "Force", "Aircraft_Raw", "Aircraft_Clean", "Launch_Keypad", "MSN_Keypad_Raw",
            "MSN_Altitude_Raw", "Alt_Min", "Alt_Max", "Altitude_Band", "In_Admin_Buffer",
            "Total_Flights", "Total_Flight_Minutes", "Minutes_Outlier_Flag", "Flight_Hours", "Monitoring_Net",
            "UAS_Tracker_Num", "SM_Rank_Name", "SM_Battle_Roster", "Emergency_Contact", "Notes", "Lost_Crashed"
        },
        {}
    ),
    IsEnabled = Text.Upper(Text.Trim(if p_Enable_New_Rotation = null then "NO" else p_Enable_New_Rotation)) = "YES",
    SrcType = Text.Upper(Text.Trim(if p_New_Source_Type = null then "SHAREPOINT" else p_New_Source_Type)),
    RotCode = Text.Trim(if p_New_Rotation_Code = null then "26-11" else p_New_Rotation_Code),
    UrlOrPath = Text.Trim(if p_New_SharePoint_Site_URL = null then "" else p_New_SharePoint_Site_URL),
    ListTitle = Text.Trim(if p_New_SharePoint_List_Name = null then "" else p_New_SharePoint_List_Name),
    Result =
        if (not IsEnabled) or UrlOrPath = "" then EmptySchema
        else if SrcType = "CSV" then
            let
                RawCsv = Csv.Document(File.Contents(UrlOrPath), [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
                Promoted = Table.PromoteHeaders(RawCsv, [PromoteAllScalars=true])
            in
                fn_NormalizeRotationList(Promoted, RotCode)
        else
            let
                SiteTables = SharePoint.Tables(UrlOrPath, [Implementation="2.0", ViewMode="All"]),
                Matched = Table.SelectRows(SiteTables, each Text.Upper(Text.Trim([Title])) = Text.Upper(ListTitle)),
                RawList = Matched{0}[Items]
            in
                fn_NormalizeRotationList(RawList, RotCode)
in
    Result"""

    m_sp_template = """let
    RotationCode = "26-11",
    SharePointSiteURL = "https://your-gov-tenant.sharepoint-mil.us/sites/Rotation26-11",
    ListName = "Keypad Tracker 26-11",
    Source = SharePoint.Tables(SharePointSiteURL, [Implementation="2.0", ViewMode="All"]),
    ListRow = Table.SelectRows(Source, each [Title] = ListName),
    RawList = ListRow{0}[Items],
    Normalized = fn_NormalizeRotationList(RawList, RotationCode)
in
    Normalized"""

    m_csv_template = """let
    RotationCode = "26-11",
    CsvFilePath = "C:\\UAS_BI\\Keypad_Tracker_26-11.csv",
    RawCsv = Csv.Document(
        File.Contents(CsvFilePath),
        [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]
    ),
    Promoted = Table.PromoteHeaders(RawCsv, [PromoteAllScalars=true]),
    Normalized = fn_NormalizeRotationList(Promoted, RotationCode)
in
    Normalized"""

    def expr_block(name: str, m_code: str, result_type: str, desc: str) -> str:
        return (
            f"/// {desc}\n"
            f"expression {tmdl_quote(name)} =\n"
            f"{indent_m(m_code, 2)}\n"
            f"\tlineageTag: {stable_guid('expr.' + name)}\n\n"
            f"\tannotation PBI_NavigationStepName = Navigation\n\n"
            f"\tannotation PBI_ResultType = {result_type}\n"
        )

    def param_block(name: str, default_val: str, desc: str, allowed_list: list = None) -> str:
        list_meta = ""
        if allowed_list:
            quoted_vals = ", ".join(f'"{v}"' for v in allowed_list)
            list_meta = f'List={{{quoted_vals}}}, DefaultValue="{default_val}", '
        m_expr = f'"{default_val}" meta [IsParameterQuery=true, {list_meta}Type="Text", IsParameterQueryRequired=false]'
        return (
            f"/// {desc}\n"
            f"expression {tmdl_quote(name)} = {m_expr}\n"
            f"\tlineageTag: {stable_guid('expr.' + name)}\n\n"
            f"\tannotation PBI_NavigationStepName = Navigation\n\n"
            f"\tannotation PBI_ResultType = Text\n"
        )

    expr_text = "\n".join([
        param_block("p_Enable_New_Rotation", "No", "Set to Yes after filling in the new rotation URL/List Name below to connect and append the new rotation automatically.", ["No", "Yes"]),
        param_block("p_New_Source_Type", "SharePoint", "Choose SharePoint (live Teams List URL) or CSV (local file path) for the new rotation.", ["SharePoint", "CSV"]),
        param_block("p_New_Rotation_Code", "26-11", "New rotation code (e.g. 26-11, 27-01)."),
        param_block("p_New_MBCT_Unit", "1-101 ABN", "Rotational Training Unit / MBCT label shown in slicers and charts (e.g. 1-101 ABN)."),
        param_block("p_New_T1_Start_Date", "2026-09-20", "Calendar date of T-1 (YYYY-MM-DD). Auto-calculates R-1..R-10, T-1..T-15, and RD-1..RD-8."),
        param_block("p_New_RSOI_Days", "10", "Number of RSOI days before T-1 (default 10 -> R-1..R-10)."),
        param_block("p_New_FOF_Days", "14", "Number of Force on Force box days (13, 14, or 15 -> T-1..T-15)."),
        param_block("p_New_SharePoint_Site_URL", "", "Paste the new Teams SharePoint Site URL (https://.../sites/Rotation26-11) OR local CSV path when Source Type = CSV."),
        param_block("p_New_SharePoint_List_Name", "Keypad Tracker 26-11", "Exact SharePoint List title in the new Teams channel (ignored when Source Type = CSV)."),
        param_block("p_Weather_Source_Mode", "Offline_Embedded", "Fort Polk (31.045N, -93.192W) daily weather mode: Offline_Embedded (instant zero-credential FY26 Mar-Sep baseline) or Live_OpenMeteo (pulls live archive through today for 26-11+).", ["Offline_Embedded", "Live_OpenMeteo"]),
        expr_block("fn_ExpandKeypads", m_expand_keypads, "Function", "Expands JSON MultiChoice arrays, single/range/slash/space/concatenated/whole-block keypads, 0->O typos, and Fighter Quads."),
        expr_block("fn_ParseAltitude", m_parse_altitude, "Function", "Parses altitude text (including SharePoint Admin choice) into Low (SFC-700), Admin Buffer (701-1299), High (1300-2500), and Above 2500."),
        expr_block("fn_NormalizeRotationList", m_normalize_rotation, "Function", "Maps every exact SharePoint Internal Name and Display Name, fixes Excel-mangled unit dates, guards >240h outliers, and tags OPFOR 509th as RED."),
        expr_block("SRC_Hist_26_05", m_hist_2605, "Table", "Archived PII-scrubbed historical missions for Rotation 26-05 (3-82 ABN, 238 closed missions)."),
        expr_block("SRC_Hist_26_06", m_hist_2606, "Table", "Archived PII-scrubbed historical missions for Rotation 26-06 (3-101 ABN, 286 closed missions)."),
        expr_block("SRC_Hist_26_07", m_hist_2607, "Table", "Archived PII-scrubbed historical missions for Rotation 26-07 (3-10 MTN, 280 closed missions)."),
        expr_block("SRC_Hist_26_10", m_hist_2610, "Table", "Archived PII-scrubbed historical missions for Rotation 26-10 (2-82 ABN, 301 closed missions)."),
        expr_block("SRC_Weather_Embedded_FY26", m_weather_embedded, "Table", "Offline embedded FY26 Fort Polk (31.045N, -93.192W) daily weather baseline (Mar-Sep 2026, knots & inches) for instant zero-credential refresh."),
        expr_block("SRC_Weather_Live_OpenMeteo", m_weather_live, "Table", "Standalone live public Open-Meteo Archive loader for Fort Polk (31.045N, -93.192W, knots & inches, Accept-Encoding: identity). Activate via p_Weather_Source_Mode = Live_OpenMeteo."),
        expr_block("SRC_Active_Rotation", m_active_rot, "Table", "Parameter-driven live loader for the active monthly rotation. Configure via Home -> Transform data -> Edit parameters."),
        expr_block("SRC_SharePoint_TEMPLATE", m_sp_template, "Table", "Optional archive template: duplicate to permanently add additional live SharePoint rotation lists into Fact_Missions."),
        expr_block("SRC_CSV_TEMPLATE", m_csv_template, "Table", "Optional archive template: duplicate to load additional local rotation CSV exports into Fact_Missions."),
    ])
    write_utf8(os.path.join(SM_DEF, "expressions.tmdl"), expr_text)

    def write_table_tmdl(table_name: str, desc: str, columns: list, m_source: str, measures: list = None):
        lines = [
            f"/// {desc}",
            f"table {tmdl_quote(table_name)}",
            f"\tlineageTag: {stable_guid('tbl.' + table_name)}",
            "",
        ]
        if measures:
            for m in measures:
                if m.get("desc"):
                    lines.append(f"\t/// {m['desc']}")
                dax_lines = m["dax"].strip().split("\n")
                if len(dax_lines) == 1:
                    lines.append(f"\tmeasure {tmdl_quote(m['name'])} = {dax_lines[0]}")
                else:
                    lines.append(f"\tmeasure {tmdl_quote(m['name'])} =")
                    for dl in dax_lines:
                        lines.append(f"\t\t\t{dl}")
                if m.get("format"):
                    lines.append(f"\t\tformatString: {m['format']}")
                if m.get("folder"):
                    lines.append(f"\t\tdisplayFolder: {m['folder']}")
                lines.append(f"\t\tlineageTag: {stable_guid('meas.' + table_name + '.' + m['name'])}")
                lines.append("")

        for col in columns:
            if col.get("desc"):
                lines.append(f"\t/// {col['desc']}")
            cname = col["name"]
            lines.append(f"\tcolumn {tmdl_quote(cname)}")
            lines.append(f"\t\tdataType: {col['type']}")
            if col.get("hidden"):
                lines.append("\t\tisHidden")
            if col.get("format"):
                lines.append(f"\t\tformatString: {col['format']}")
            lines.append(f"\t\tlineageTag: {stable_guid('col.' + table_name + '.' + cname)}")
            lines.append(f"\t\tsummarizeBy: {col.get('summarize', 'none')}")
            lines.append(f"\t\tsourceColumn: {cname}")
            if col.get("sortBy"):
                lines.append(f"\t\tsortByColumn: {tmdl_quote(col['sortBy'])}")
            lines.append("")
            lines.append("\t\tannotation SummarizationSetBy = Automatic")
            lines.append("")

        lines.append(f"\tpartition {tmdl_quote(table_name)} = m")
        lines.append("\t\tmode: import")
        lines.append("\t\tsource =")
        lines.append(indent_m(m_source, 4))
        lines.append("")
        lines.append("\tannotation PBI_ResultType = Table")
        lines.append("")
        write_utf8(os.path.join(SM_TABLES, f"{table_name}.tmdl"), "\n".join(lines))

    # --- Dim_Rotations ---
    # Includes the 4 real FY26 JRTC rotations + automatically appends the active parameter-driven rotation when enabled!
    m_dim_rotations = """let
    BaseRows = {
        {"26-05", "3-82 ABN", "26-05 · 3-82 ABN", "FY26", #date(2026, 3, 11), 10, 13, 8, "Historical (Embedded)", "Archived CSV", "Keypad SUAS Tracker 26-05", "FY26 JRTC Rotation 26-05 (238 closed missions)", 2605},
        {"26-06", "3-101 ABN", "26-06 · 3-101 ABN", "FY26", #date(2026, 4, 8), 7, 13, 8, "Historical (Embedded)", "Archived CSV", "Tracker 26-06", "FY26 JRTC Rotation 26-06 (286 closed missions)", 2606},
        {"26-07", "3-10 MTN", "26-07 · 3-10 MTN", "FY26", #date(2026, 5, 9), 8, 13, 8, "Historical (Embedded)", "Archived CSV", "UAS Tracker 26-07", "FY26 JRTC Rotation 26-07 (280 closed missions)", 2607},
        {"26-10", "2-82 ABN", "26-10 · 2-82 ABN", "FY26", #date(2026, 8, 25), 9, 15, 8, "Historical (Embedded)", "Archived CSV", "Keypad Tracker 26-10", "FY26 JRTC Rotation 26-10 (301 closed missions)", 2610}
    },
    IsNewEnabled = Text.Upper(Text.Trim(if p_Enable_New_Rotation = null then "NO" else p_Enable_New_Rotation)) = "YES",
    NewCode = Text.Trim(if p_New_Rotation_Code = null then "26-11" else p_New_Rotation_Code),
    NewMbct = Text.Trim(if p_New_MBCT_Unit = null then "RTU" else p_New_MBCT_Unit),
    NewFY = "FY" & Text.Start(NewCode, 2),
    NewT1 = try Date.FromText(Text.Trim(p_New_T1_Start_Date)) otherwise #date(2026, 9, 20),
    NewRsoi = try Int64.From(Number.FromText(Text.Trim(p_New_RSOI_Days))) otherwise 10,
    NewFof = try Int64.From(Number.FromText(Text.Trim(p_New_FOF_Days))) otherwise 14,
    NewSort = try Int64.From(Number.FromText(Text.Select(NewCode, {"0".."9"}))) otherwise 9999,
    NewUrl = Text.Trim(if p_New_SharePoint_Site_URL = null then "" else p_New_SharePoint_Site_URL),
    NewList = Text.Trim(if p_New_SharePoint_List_Name = null then "" else p_New_SharePoint_List_Name),
    NewSrcType = Text.Trim(if p_New_Source_Type = null then "SharePoint" else p_New_Source_Type),
    NewRows =
        if IsNewEnabled and NewUrl <> "" then
            {{NewCode, NewMbct, NewCode & " · " & NewMbct, NewFY, NewT1, NewRsoi, NewFof, 8, "Active (" & NewSrcType & ")", NewUrl, NewList, "Added via Edit Parameters", NewSort}}
        else {},
    AllRows = List.Combine({BaseRows, NewRows}),
    Source = #table(
        type table [
            Rotation = text,
            MBCT_Unit = text,
            Rotation_Label = text,
            FY = text,
            T1_Start_Date = date,
            RSOI_Days = Int64.Type,
            FOF_Days = Int64.Type,
            RD_Days = Int64.Type,
            Rotation_Status = text,
            SharePoint_Site_URL = text,
            List_Name = text,
            Notes = text,
            Rotation_Sort = Int64.Type
        ],
        AllRows
    )
in
    Source"""

    write_table_tmdl(
        "Dim_Rotations",
        "Master FY Rotation Registry (26-05, 26-06, 26-07, 26-10 + active parameter-driven rotation). Automatically aligns R-1..R-10, T-1..T-15, and RD-1..RD-8 from T1_Start_Date.",
        [
            {"name": "Rotation", "type": "string", "sortBy": "Rotation_Sort"},
            {"name": "MBCT_Unit", "type": "string"},
            {"name": "Rotation_Label", "type": "string", "sortBy": "Rotation_Sort"},
            {"name": "FY", "type": "string"},
            {"name": "T1_Start_Date", "type": "dateTime", "format": "Short Date"},
            {"name": "RSOI_Days", "type": "int64"},
            {"name": "FOF_Days", "type": "int64"},
            {"name": "RD_Days", "type": "int64"},
            {"name": "Rotation_Status", "type": "string"},
            {"name": "SharePoint_Site_URL", "type": "string"},
            {"name": "List_Name", "type": "string"},
            {"name": "Notes", "type": "string"},
            {"name": "Rotation_Sort", "type": "int64", "hidden": True},
        ],
        m_dim_rotations,
    )

    # --- Dim_Battle_Period ---
    # Exact FY26 JRTC Rotational Schedule: Pre-Rotation, R-1..R-10 (RSOI ascending toward T-1),
    # T-1..T-15 (Force on Force / The Box), RD-1..RD-8 (Redeploy), Post-Rotation.
    m_dim_bp = """let
    PreRow = {{"Pre-Rotation", 0, "Pre-Rotation", -99}},
    RDays = List.Transform({1..10}, (i) => {"R-" & Text.From(i), i, "RSOI", -(11 - i)}),
    TDays = List.Transform({1..15}, (i) => {"T-" & Text.From(i), 10 + i, "Force on Force", i - 1}),
    RDDays = List.Transform({1..8}, (i) => {"RD-" & Text.From(i), 25 + i, "Redeploy", 14 + i}),
    PostRow = {{"Post-Rotation", 34, "Post-Rotation", 99}},
    UnkRow = {{"Unassigned", 35, "Unassigned", 999}},
    AllRows = List.Combine({PreRow, RDays, TDays, RDDays, PostRow, UnkRow}),
    Result = #table(
        type table [Battle_Period = text, Period_Sort = Int64.Type, Phase = text, Day_Offset = Int64.Type],
        AllRows
    )
in
    Result"""

    write_table_tmdl(
        "Dim_Battle_Period",
        "Chronologically sorted FY26 JRTC Battle Periods: Pre-Rotation, R-1..R-10 (RSOI), T-1..T-15 (FOF), RD-1..RD-8 (Redeploy), and Post-Rotation.",
        [
            {"name": "Battle_Period", "type": "string", "sortBy": "Period_Sort"},
            {"name": "Period_Sort", "type": "int64", "hidden": True},
            {"name": "Phase", "type": "string"},
            {"name": "Day_Offset", "type": "int64"},
        ],
        m_dim_bp,
    )

    # --- Dim_Altitude_Band ---
    m_dim_alt = """let
    Result = #table(
        type table [Altitude_Band = text, Band_Sort = Int64.Type, Is_Buffer_Band = text, Band_Rule = text],
        {
            {"Low (SFC-700)", 1, "No", "SFC to 700 ft AGL"},
            {"Admin Buffer (701-1299)", 2, "Yes", "701-1299 ft AGL Admin Buffer (or Admin choice)"},
            {"High (1300-2500)", 3, "No", "1300 to 2500 ft AGL"},
            {"Above 2500 (>2500)", 4, "No", "Greater than 2500 ft AGL"},
            {"Unreported", 5, "No", "Missing or unparseable altitude"}
        }
    )
in
    Result"""

    write_table_tmdl(
        "Dim_Altitude_Band",
        "Airspace altitude bands: Low (SFC-700), Admin Buffer (701-1299), High (1300-2500), Above 2500, and Unreported.",
        [
            {"name": "Altitude_Band", "type": "string", "sortBy": "Band_Sort"},
            {"name": "Band_Sort", "type": "int64", "hidden": True},
            {"name": "Is_Buffer_Band", "type": "string"},
            {"name": "Band_Rule", "type": "string"},
        ],
        m_dim_alt,
    )

    # --- Dim_Keypad_Coords ---
    # Embeds all 312 surveyed Fort Polk keypad cells (A-R Main Box + AA-AT A-Series) with exact
    # pixel-locked 0..100 Map_X/Map_Y onto FortPolk_All38_Keypads_Dark.jpg + real Lat/Lon + logical grid coords!
    coords_json_path = os.path.join(os.path.dirname(os.path.abspath(__file__)), "fortpolk_grid_coords.json")
    with open(coords_json_path, "r", encoding="utf-8") as cf:
        surveyed_cells = {c["Keypad_ID"]: c for c in json.load(cf)["cells"]}

    surveyed_m_rows = []
    for kpid in sorted(surveyed_cells.keys()):
        c = surveyed_cells[kpid]
        surveyed_m_rows.append(
            f'{{"{kpid}", {c["Map_X"]}, {c["Map_Y"]}, {c["Lat"]}, {c["Lon"]}, "Yes"}}'
        )
    surveyed_m_list = ",\n        ".join(surveyed_m_rows)

    m_dim_keypad = f"""let
    MainBlocks = {{
        {{"A", 0, 0}}, {{"B", 1, 0}}, {{"C", 2, 0}}, {{"D", 3, 0}}, {{"E", 4, 0}}, {{"F", 5, 0}},
        {{"G", 0, 1}}, {{"H", 1, 1}}, {{"I", 2, 1}}, {{"J", 3, 1}}, {{"K", 4, 1}}, {{"L", 5, 1}},
        {{"M", 0, 2}}, {{"N", 1, 2}}, {{"O", 2, 2}}, {{"P", 3, 2}}, {{"Q", 4, 2}}, {{"R", 5, 2}}
    }},
    ASeriesBlocks = {{
        {{"AA", 0, 0}}, {{"AB", 1, 0}}, {{"AC", 2, 0}}, {{"AD", 3, 0}}, {{"AE", 4, 0}},
        {{"AF", 0, 1}}, {{"AG", 1, 1}}, {{"AH", 2, 1}}, {{"AI", 3, 1}}, {{"AJ", 4, 1}},
        {{"AK", 0, 2}}, {{"AL", 1, 2}}, {{"AM", 2, 2}}, {{"AN", 3, 2}}, {{"AO", 4, 2}},
        {{"AP", 0, 3}}, {{"AQ", 1, 3}}, {{"AR", 2, 3}}, {{"AS", 3, 3}}, {{"AT", 4, 3}}
    }},
    BuildZone = (blocks as list, zoneName as text, maxRows as number) as list =>
        List.Combine(
            List.Transform(
                blocks,
                (b) =>
                    let
                        blk = b{{0}},
                        bCol = b{{1}},
                        bRow = b{{2}}
                    in
                        List.Transform(
                            {{1..9}},
                            (cell) =>
                                let
                                    subCol = Number.Mod(cell - 1, 3),
                                    subRowFromBottom = 2 - Number.IntegerDivide(cell - 1, 3),
                                    gridCol = bCol * 3 + subCol + 1,
                                    gridRow = bRow * 3 + subRowFromBottom + 1,
                                    plotX = Number.From(gridCol) - 0.5,
                                    plotY = Number.From(gridRow) - 0.5,
                                    matrixRowSort = (maxRows + 1) - gridRow,
                                    colLabel = "C" & Text.PadStart(Text.From(gridCol), 2, "0"),
                                    rowLabel = "R" & Text.PadStart(Text.From(gridRow), 2, "0")
                                in
                                    {{
                                        blk & Text.From(cell),
                                        blk,
                                        cell,
                                        zoneName,
                                        gridCol,
                                        gridRow,
                                        plotX,
                                        plotY,
                                        colLabel,
                                        rowLabel,
                                        matrixRowSort
                                    }}
                        )
            )
        ),
    FighterQuadRows = {{
        {{"FQ-NW", "FQ", 1, "Fighter Quad", 1, 2, 0.5, 1.5, "C01", "R02", 1}},
        {{"FQ-NE", "FQ", 2, "Fighter Quad", 2, 2, 1.5, 1.5, "C02", "R02", 1}},
        {{"FQ-SW", "FQ", 3, "Fighter Quad", 1, 1, 0.5, 0.5, "C01", "R01", 2}},
        {{"FQ-SE", "FQ", 4, "Fighter Quad", 2, 1, 1.5, 0.5, "C02", "R01", 2}}
    }},
    LogicalTable = #table(
        type table [
            Keypad_ID = text,
            Block_ID = text,
            Cell_Num = Int64.Type,
            Grid_Zone = text,
            Grid_Col = Int64.Type,
            Grid_Row = Int64.Type,
            Plot_X = number,
            Plot_Y = number,
            Matrix_Col = text,
            Matrix_Row = text,
            Matrix_Row_Sort = Int64.Type
        ],
        List.Combine({{
            BuildZone(MainBlocks, "Main Box (A-R)", 9),
            BuildZone(ASeriesBlocks, "A-Series (AA-AT)", 12),
            FighterQuadRows
        }})
    ),
    SurveyedGeo = #table(
        type table [Keypad_ID = text, Map_X = number, Map_Y = number, Lat = number, Lon = number, Is_On_Map = text],
        {{
        {surveyed_m_list}
        }}
    ),
    Joined = Table.NestedJoin(LogicalTable, {{"Keypad_ID"}}, SurveyedGeo, {{"Keypad_ID"}}, "_G", JoinKind.LeftOuter),
    Expanded = Table.ExpandTableColumn(Joined, "_G", {{"Map_X", "Map_Y", "Lat", "Lon", "Is_On_Map"}}),
    CleanFlag = Table.ReplaceValue(Expanded, null, "No", Replacer.ReplaceValue, {{"Is_On_Map"}})
in
    CleanFlag"""

    write_table_tmdl(
        "Dim_Keypad_Coords",
        "Fort Polk 38-block / 312-cell surveyed keypad coordinate table (Main Box A-R + A-Series AA-AT + Fighter Quads) pixel-locked to offline Bing Hybrid satellite imagery.",
        [
            {"name": "Keypad_ID", "type": "string"},
            {"name": "Block_ID", "type": "string"},
            {"name": "Cell_Num", "type": "int64"},
            {"name": "Grid_Zone", "type": "string"},
            {"name": "Grid_Col", "type": "int64"},
            {"name": "Grid_Row", "type": "int64"},
            {"name": "Plot_X", "type": "double", "format": "0.00"},
            {"name": "Plot_Y", "type": "double", "format": "0.00"},
            {"name": "Matrix_Col", "type": "string", "sortBy": "Grid_Col"},
            {"name": "Matrix_Row", "type": "string", "sortBy": "Matrix_Row_Sort"},
            {"name": "Matrix_Row_Sort", "type": "int64", "hidden": True},
            {"name": "Map_X", "type": "double", "format": "0.000"},
            {"name": "Map_Y", "type": "double", "format": "0.000"},
            {"name": "Lat", "type": "double", "format": "0.000000"},
            {"name": "Lon", "type": "double", "format": "0.000000"},
            {"name": "Is_On_Map", "type": "string"},
        ],
        m_dim_keypad,
    )

    # --- Fact_Missions ---
    m_fact_missions = """let
    IsNewEnabled = Text.Upper(Text.Trim(if p_Enable_New_Rotation = null then "NO" else p_Enable_New_Rotation)) = "YES",
    Combined =
        if IsNewEnabled then
            Table.Combine({
                SRC_Hist_26_05,
                SRC_Hist_26_06,
                SRC_Hist_26_07,
                SRC_Hist_26_10,
                SRC_Active_Rotation
            })
        else
            Table.Combine({
                SRC_Hist_26_05,
                SRC_Hist_26_06,
                SRC_Hist_26_07,
                SRC_Hist_26_10
            }),
    JoinedRot = Table.NestedJoin(Combined, {"Rotation"}, Dim_Rotations, {"Rotation"}, "_Rot", JoinKind.LeftOuter),
    ExpandedRot = Table.ExpandTableColumn(JoinedRot, "_Rot", {"FY", "T1_Start_Date", "RSOI_Days", "FOF_Days", "RD_Days"}),
    AddedOffset = Table.AddColumn(
        ExpandedRot,
        "Day_Offset",
        each if [Report_Date] = null or [T1_Start_Date] = null then null
             else Duration.Days([Report_Date] - [T1_Start_Date]),
        Int64.Type
    ),
    AddedBP = Table.AddColumn(
        AddedOffset,
        "Battle_Period",
        each
            let
                rsoi = if [RSOI_Days] = null then 10 else [RSOI_Days],
                fof = if [FOF_Days] = null then 14 else [FOF_Days],
                rd = if [RD_Days] = null then 8 else [RD_Days],
                d = [Day_Offset]
            in
                if d = null then "Unassigned"
                else if d < -rsoi then "Pre-Rotation"
                else if d <= -1 then "R-" & Text.From(rsoi + 1 + d)
                else if d < fof then "T-" & Text.From(d + 1)
                else if d < (fof + rd) then "RD-" & Text.From(d - fof + 1)
                else "Post-Rotation",
        type text
    ),
    CoordLookup = Table.Buffer(Table.SelectColumns(Dim_Keypad_Coords, {"Keypad_ID", "Grid_Zone", "Plot_X", "Plot_Y"})),
    CoordRec = Record.FromList(
        Table.ToRecords(CoordLookup),
        CoordLookup[Keypad_ID]
    ),
    AddedSpatial = Table.AddColumn(
        AddedBP,
        "_Spatial",
        (row) =>
            let
                LaunchList = fn_ExpandKeypads(row[Launch_Keypad]),
                MsnList = fn_ExpandKeypads(row[MSN_Keypad_Raw]),
                AllKps = List.Distinct(List.Combine({LaunchList, MsnList})),
                ValidAll = List.Select(AllKps, each Record.HasFields(CoordRec, _)),
                KpCount = List.Count(ValidAll),
                LaunchId = if List.Count(LaunchList) > 0 and Record.HasFields(CoordRec, LaunchList{0}) then LaunchList{0} else null,
                LaunchCoord = if LaunchId <> null then Record.Field(CoordRec, LaunchId) else null,
                PrimaryZone =
                    if LaunchCoord <> null then LaunchCoord[Grid_Zone]
                    else if List.Count(ValidAll) > 0 then Record.Field(CoordRec, ValidAll{0})[Grid_Zone]
                    else "Unmapped",
                Dists =
                    if LaunchCoord = null then {}
                    else List.RemoveNulls(
                        List.Transform(
                            ValidAll,
                            (kp) =>
                                let c = Record.Field(CoordRec, kp)
                                in
                                    if c[Grid_Zone] = LaunchCoord[Grid_Zone] then
                                        Number.Round(
                                            Number.Sqrt(
                                                Number.Power(c[Plot_X] - LaunchCoord[Plot_X], 2) +
                                                Number.Power(c[Plot_Y] - LaunchCoord[Plot_Y], 2)
                                            ),
                                            2
                                        )
                                    else null
                        )
                    ),
                MaxRange = if List.Count(Dists) = 0 then null else List.Max(Dists)
            in
                [
                    Keypads_Covered = KpCount,
                    Max_Range_Cells = MaxRange,
                    Primary_Grid_Zone = PrimaryZone
                ]
    ),
    ExpandedSpatial = Table.ExpandRecordColumn(
        AddedSpatial,
        "_Spatial",
        {"Keypads_Covered", "Max_Range_Cells", "Primary_Grid_Zone"}
    ),
    Typed = Table.TransformColumnTypes(
        ExpandedSpatial,
        {
            {"Mission_Key", type text},
            {"Rotation", type text},
            {"FY", type text},
            {"T1_Start_Date", type date},
            {"MSN_Status", type text},
            {"Flight_Status", type text},
            {"Report_Time", type datetime},
            {"Report_Date", type date},
            {"Mission_Closed", type datetime},
            {"EST_MSN_Duration", type text},
            {"OC_T_Callsign", type text},
            {"Unit_Raw", type text},
            {"Unit_Clean", type text},
            {"Force", type text},
            {"Aircraft_Raw", type text},
            {"Aircraft_Clean", type text},
            {"Launch_Keypad", type text},
            {"MSN_Keypad_Raw", type text},
            {"MSN_Altitude_Raw", type text},
            {"Alt_Min", Int64.Type},
            {"Alt_Max", Int64.Type},
            {"Altitude_Band", type text},
            {"In_Admin_Buffer", type text},
            {"Total_Flights", Int64.Type},
            {"Total_Flight_Minutes", type number},
            {"Minutes_Outlier_Flag", type text},
            {"Flight_Hours", type number},
            {"Monitoring_Net", type text},
            {"UAS_Tracker_Num", type text},
            {"SM_Rank_Name", type text},
            {"SM_Battle_Roster", type text},
            {"Emergency_Contact", type text},
            {"Notes", type text},
            {"Lost_Crashed", type text},
            {"Day_Offset", Int64.Type},
            {"Battle_Period", type text},
            {"Keypads_Covered", Int64.Type},
            {"Max_Range_Cells", type number},
            {"Primary_Grid_Zone", type text}
        }
    ),
    RemovedHelper = Table.RemoveColumns(Typed, {"T1_Start_Date", "RSOI_Days", "FOF_Days", "RD_Days"})
in
    RemovedHelper"""

    write_table_tmdl(
        "Fact_Missions",
        "Normalized UAS mission records combined across all historical and active CTC rotations in the Fiscal Year.",
        [
            {"name": "Mission_Key", "type": "string"},
            {"name": "Rotation", "type": "string"},
            {"name": "FY", "type": "string"},
            {"name": "MSN_Status", "type": "string"},
            {"name": "Flight_Status", "type": "string"},
            {"name": "Report_Time", "type": "dateTime", "format": "General Date"},
            {"name": "Report_Date", "type": "dateTime", "format": "Short Date"},
            {"name": "Mission_Closed", "type": "dateTime", "format": "General Date"},
            {"name": "EST_MSN_Duration", "type": "string"},
            {"name": "OC_T_Callsign", "type": "string"},
            {"name": "Unit_Raw", "type": "string"},
            {"name": "Unit_Clean", "type": "string"},
            {"name": "Force", "type": "string"},
            {"name": "Aircraft_Raw", "type": "string"},
            {"name": "Aircraft_Clean", "type": "string"},
            {"name": "Launch_Keypad", "type": "string"},
            {"name": "MSN_Keypad_Raw", "type": "string"},
            {"name": "MSN_Altitude_Raw", "type": "string"},
            {"name": "Alt_Min", "type": "int64"},
            {"name": "Alt_Max", "type": "int64"},
            {"name": "Altitude_Band", "type": "string"},
            {"name": "In_Admin_Buffer", "type": "string"},
            {"name": "Total_Flights", "type": "int64", "summarize": "sum", "format": "#,##0"},
            {"name": "Total_Flight_Minutes", "type": "double", "summarize": "sum", "format": "#,##0.0"},
            {"name": "Minutes_Outlier_Flag", "type": "string"},
            {"name": "Flight_Hours", "type": "double", "summarize": "sum", "format": "#,##0.00"},
            {"name": "Monitoring_Net", "type": "string"},
            {"name": "UAS_Tracker_Num", "type": "string"},
            {"name": "SM_Rank_Name", "type": "string"},
            {"name": "SM_Battle_Roster", "type": "string"},
            {"name": "Emergency_Contact", "type": "string"},
            {"name": "Notes", "type": "string"},
            {"name": "Lost_Crashed", "type": "string"},
            {"name": "Day_Offset", "type": "int64"},
            {"name": "Battle_Period", "type": "string"},
            {"name": "Keypads_Covered", "type": "int64", "summarize": "average", "format": "#,##0"},
            {"name": "Max_Range_Cells", "type": "double", "summarize": "average", "format": "0.00"},
            {"name": "Primary_Grid_Zone", "type": "string"},
        ],
        m_fact_missions,
    )

    # --- Bridge_Mission_Keypads ---
    m_bridge_kps = """let
    Base = Table.SelectColumns(
        Fact_Missions,
        {"Mission_Key", "Rotation", "Aircraft_Clean", "Force", "Launch_Keypad", "MSN_Keypad_Raw", "Total_Flights", "Flight_Hours"}
    ),
    ExpandedList = Table.AddColumn(
        Base,
        "_Pairs",
        (row) =>
            let
                L = List.Transform(fn_ExpandKeypads(row[Launch_Keypad]), each [Keypad_ID = _, Location_Role = "Launch"]),
                M = List.Transform(fn_ExpandKeypads(row[MSN_Keypad_Raw]), each [Keypad_ID = _, Location_Role = "Mission"])
            in
                List.Combine({L, M})
    ),
    ExpandedRows = Table.ExpandListColumn(ExpandedList, "_Pairs"),
    NonNullRows = Table.SelectRows(ExpandedRows, each [_Pairs] <> null),
    ExpandedRec = Table.ExpandRecordColumn(NonNullRows, "_Pairs", {"Keypad_ID", "Location_Role"}),
    JoinedCoords = Table.NestedJoin(ExpandedRec, {"Keypad_ID"}, Dim_Keypad_Coords, {"Keypad_ID"}, "_C", JoinKind.Inner),
    WithCoords = Table.ExpandTableColumn(JoinedCoords, "_C", {"Grid_Zone", "Plot_X", "Plot_Y", "Map_X", "Map_Y", "Is_On_Map"}),
    AddedJitter = Table.AddColumn(
        WithCoords,
        "_Jit",
        (row) =>
            let
                AcChars = Text.ToList(Text.Upper(if row[Aircraft_Clean] = null then "X" else row[Aircraft_Clean])),
                Hash = List.Sum(List.Transform(AcChars, each Character.ToNumber(_))),
                Angle = Number.Mod(Hash * 47, 360) * Number.PI / 180.0,
                Radius = if row[Location_Role] = "Launch" then 0.14 else 0.28,
                Jx = Number.Round(row[Plot_X] + Radius * Number.Cos(Angle), 3),
                Jy = Number.Round(row[Plot_Y] + Radius * Number.Sin(Angle), 3),
                PtKey = row[Keypad_ID] & " | " & row[Aircraft_Clean] & " (" & row[Location_Role] & ")"
            in
                [Jitter_X = Jx, Jitter_Y = Jy, Keypad_Point_Key = PtKey]
    ),
    FinalCols = Table.ExpandRecordColumn(AddedJitter, "_Jit", {"Jitter_X", "Jitter_Y", "Keypad_Point_Key"}),
    Renamed = Table.RenameColumns(FinalCols, {{"Total_Flights", "Mission_Flights"}, {"Flight_Hours", "Mission_Flight_Hours"}}),
    Selected = Table.SelectColumns(
        Renamed,
        {
            "Mission_Key", "Rotation", "Keypad_ID", "Location_Role", "Grid_Zone",
            "Aircraft_Clean", "Force", "Keypad_Point_Key",
            "Plot_X", "Plot_Y", "Jitter_X", "Jitter_Y", "Map_X", "Map_Y", "Is_On_Map",
            "Mission_Flights", "Mission_Flight_Hours"
        }
    ),
    Typed = Table.TransformColumnTypes(
        Selected,
        {
            {"Mission_Key", type text},
            {"Rotation", type text},
            {"Keypad_ID", type text},
            {"Location_Role", type text},
            {"Grid_Zone", type text},
            {"Aircraft_Clean", type text},
            {"Force", type text},
            {"Keypad_Point_Key", type text},
            {"Plot_X", type number},
            {"Plot_Y", type number},
            {"Jitter_X", type number},
            {"Jitter_Y", type number},
            {"Map_X", type number},
            {"Map_Y", type number},
            {"Is_On_Map", type text},
            {"Mission_Flights", Int64.Type},
            {"Mission_Flight_Hours", type number}
        }
    )
in
    Typed"""

    write_table_tmdl(
        "Bridge_Mission_Keypads",
        "Exploded mission-to-keypad bridge parsing both Launch and Mission keypads with surveyed Fort Polk map coordinates and deterministic jitter.",
        [
            {"name": "Mission_Key", "type": "string"},
            {"name": "Rotation", "type": "string"},
            {"name": "Keypad_ID", "type": "string"},
            {"name": "Location_Role", "type": "string"},
            {"name": "Grid_Zone", "type": "string"},
            {"name": "Aircraft_Clean", "type": "string"},
            {"name": "Force", "type": "string"},
            {"name": "Keypad_Point_Key", "type": "string"},
            {"name": "Plot_X", "type": "double", "format": "0.00"},
            {"name": "Plot_Y", "type": "double", "format": "0.00"},
            {"name": "Jitter_X", "type": "double", "format": "0.000"},
            {"name": "Jitter_Y", "type": "double", "format": "0.000"},
            {"name": "Map_X", "type": "double", "format": "0.000"},
            {"name": "Map_Y", "type": "double", "format": "0.000"},
            {"name": "Is_On_Map", "type": "string"},
            {"name": "Mission_Flights", "type": "int64"},
            {"name": "Mission_Flight_Hours", "type": "double"},
        ],
        m_bridge_kps,
    )

    # --- Refresh_Metadata ---
    m_refresh_meta = """let
    NowUtc = DateTimeZone.UtcNow(),
    NowLocal = DateTimeZone.LocalNow(),
    Result = #table(
        type table [Last_Refresh_UTC = datetimezone, Last_Refresh_Local = datetimezone, Last_Refresh_Text = text],
        {{NowUtc, NowLocal, DateTimeZone.ToText(NowLocal, "yyyy-MM-dd HH:mm") & " Local"}}
    )
in
    Result"""

    write_table_tmdl(
        "Refresh_Metadata",
        "Captures the exact timestamp of the most recent successful Power BI data refresh.",
        [
            {"name": "Last_Refresh_UTC", "type": "dateTime", "format": "General Date"},
            {"name": "Last_Refresh_Local", "type": "dateTime", "format": "General Date"},
            {"name": "Last_Refresh_Text", "type": "string"},
        ],
        m_refresh_meta,
    )

    # --- Dim_Weather_Daily (Fort Polk 31.045N, -93.192W / Near KPOE Polk AAF) ---
    # Clean staging-query separation (zero Formula.Firewall): defaults to Offline_Embedded
    # (instant zero-credential refresh with complete Mar-Sep 2026 Fort Polk weather) and switches
    # cleanly to SRC_Weather_Live_OpenMeteo when p_Weather_Source_Mode = "Live_OpenMeteo".
    m_dim_weather = """let
    Mode = Text.Upper(Text.Trim(if p_Weather_Source_Mode = null then "OFFLINE_EMBEDDED" else p_Weather_Source_Mode)),
    BaseWeather =
        if Mode = "LIVE_OPENMETEO" then
            SRC_Weather_Live_OpenMeteo
        else
            SRC_Weather_Embedded_FY26,
    AddHighWind = Table.AddColumn(BaseWeather, "Is_High_Wind_Day", each if [Wind_Max_kt] >= 15 or [Wind_Gust_kt] >= 20 then "Yes" else "No", type text),
    AddRain = Table.AddColumn(AddHighWind, "Is_Rain_Day", each if [Precip_In] >= 0.10 then "Yes" else "No", type text),
    AddHeavyRain = Table.AddColumn(AddRain, "Is_Heavy_Rain_Day", each if [Precip_In] >= 0.50 then "Yes" else "No", type text),
    AddImpacted = Table.AddColumn(AddHeavyRain, "Is_Weather_Impacted", each if [Is_High_Wind_Day] = "Yes" or [Is_Rain_Day] = "Yes" then "Yes" else "No", type text),
    AddPrecipBand = Table.AddColumn(
        AddImpacted,
        "Precip_Band",
        each if [Precip_In] >= 0.50 then "Heavy Rain (>=0.50 in)"
             else if [Precip_In] >= 0.10 then "Rain (0.10-0.49 in)"
             else "Dry (<0.10 in)",
        type text
    ),
    AddPrecipSort = Table.AddColumn(
        AddPrecipBand,
        "Precip_Band_Sort",
        each if [Precip_In] >= 0.50 then 3 else if [Precip_In] >= 0.10 then 2 else 1,
        Int64.Type
    ),
    AddWindBand = Table.AddColumn(
        AddPrecipSort,
        "Wind_Band",
        each if [Wind_Max_kt] >= 20 or [Wind_Gust_kt] >= 30 then "Severe (>=20kt / Gust >=30kt)"
             else if [Wind_Max_kt] >= 15 or [Wind_Gust_kt] >= 20 then "High Wind (15-19kt / Gust 20-29kt)"
             else "Favorable (<15kt / Gust <20kt)",
        type text
    ),
    AddWindSort = Table.AddColumn(
        AddWindBand,
        "Wind_Band_Sort",
        each if [Wind_Max_kt] >= 20 or [Wind_Gust_kt] >= 30 then 3
             else if [Wind_Max_kt] >= 15 or [Wind_Gust_kt] >= 20 then 2
             else 1,
        Int64.Type
    ),
    AddWxCat = Table.AddColumn(
        AddWindSort,
        "Weather_Category",
        each if [Precip_In] >= 0.50 then "Heavy Rain (>=0.50 in)"
             else if [Precip_In] >= 0.10 and [Is_High_Wind_Day] = "Yes" then "Rain + High Wind"
             else if [Precip_In] >= 0.10 then "Rain (0.10-0.49 in)"
             else if [Is_High_Wind_Day] = "Yes" then "High Wind Only"
             else "Clear / Favorable",
        type text
    ),
    AddWxCatSort = Table.AddColumn(
        AddWxCat,
        "Weather_Cat_Sort",
        each if [Precip_In] >= 0.50 then 5
             else if [Precip_In] >= 0.10 and [Is_High_Wind_Day] = "Yes" then 4
             else if [Precip_In] >= 0.10 then 3
             else if [Is_High_Wind_Day] = "Yes" then 2
             else 1,
        Int64.Type
    ),
    Sorted = Table.Sort(AddWxCatSort, {{"Weather_Date", Order.Ascending}})
in
    Sorted"""

    write_table_tmdl(
        "Dim_Weather_Daily",
        "Daily Fort Polk (31.045N, -93.192W / near KPOE Polk AAF) public weather table (precipitation in inches, sustained wind & gusts in knots) with automatic live Open-Meteo refresh and offline FY26 fallback.",
        [
            {"name": "Weather_Date", "type": "dateTime", "format": "Short Date"},
            {"name": "Precip_In", "type": "double", "format": "0.00"},
            {"name": "Rain_In", "type": "double", "format": "0.00"},
            {"name": "Wind_Max_kt", "type": "double", "format": "0.0"},
            {"name": "Wind_Gust_kt", "type": "double", "format": "0.0"},
            {"name": "Temp_Max_F", "type": "double", "format": "0.0"},
            {"name": "Temp_Min_F", "type": "double", "format": "0.0"},
            {"name": "WMO_Code", "type": "int64"},
            {"name": "Weather_Desc", "type": "string"},
            {"name": "Weather_Source", "type": "string"},
            {"name": "Is_High_Wind_Day", "type": "string"},
            {"name": "Is_Rain_Day", "type": "string"},
            {"name": "Is_Heavy_Rain_Day", "type": "string"},
            {"name": "Is_Weather_Impacted", "type": "string"},
            {"name": "Precip_Band", "type": "string", "sortBy": "Precip_Band_Sort"},
            {"name": "Precip_Band_Sort", "type": "int64", "hidden": True},
            {"name": "Wind_Band", "type": "string", "sortBy": "Wind_Band_Sort"},
            {"name": "Wind_Band_Sort", "type": "int64", "hidden": True},
            {"name": "Weather_Category", "type": "string", "sortBy": "Weather_Cat_Sort"},
            {"name": "Weather_Cat_Sort", "type": "int64", "hidden": True},
        ],
        m_dim_weather,
    )

    # --- _Measures ---
    measures = [
        {"name": "Total Flights", "folder": "01 Core Metrics", "format": "#,##0", "desc": "Sum of valid reported Total Flights across selected rotations.", "dax": "COALESCE(SUM(Fact_Missions[Total_Flights]), 0)"},
        {"name": "Total Flights (Series)", "folder": "01 Core Metrics", "format": "#,##0", "desc": "Blank-preserving Total Flights for daily weather and rotation charts so non-flying dates hide automatically.", "dax": "IF(COUNTROWS(Fact_Missions) > 0, SUM(Fact_Missions[Total_Flights]))"},
        {"name": "Flight Hours", "folder": "01 Core Metrics", "format": "#,##0.0", "desc": "Sum of valid reported Total Flight Minutes divided by 60.", "dax": "COALESCE(DIVIDE(SUM(Fact_Missions[Total_Flight_Minutes]), 60), 0)"},
        {"name": "Flight Hours (Series)", "folder": "01 Core Metrics", "format": "#,##0.0", "desc": "Blank-preserving Flight Hours for line charts so empty battle days automatically hide.", "dax": "IF(COUNTROWS(Fact_Missions) > 0, DIVIDE(SUM(Fact_Missions[Total_Flight_Minutes]), 60))"},
        {"name": "Mission Records", "folder": "01 Core Metrics", "format": "#,##0", "desc": "Count of mission entries in the tracker list.", "dax": "COUNTROWS(Fact_Missions)"},
        {"name": "Active Missions", "folder": "01 Core Metrics", "format": "#,##0", "desc": "Count of missions currently in Active status.", "dax": "COALESCE(CALCULATE(COUNTROWS(Fact_Missions), Fact_Missions[MSN_Status] = \"Active\"), 0)"},
        {"name": "Active Aircraft Types", "folder": "01 Core Metrics", "format": "#,##0", "desc": "Count of distinct UAS aircraft types flown under current filters.", "dax": "DISTINCTCOUNT(Fact_Missions[Aircraft_Clean])"},
        {"name": "Avg Flight Min per Sortie", "folder": "01 Core Metrics", "format": "#,##0.0", "desc": "Average flight duration in minutes per reported flight.", "dax": "DIVIDE(SUM(Fact_Missions[Total_Flight_Minutes]), SUM(Fact_Missions[Total_Flights]))"},
        {"name": "BLUEFOR Missions", "folder": "02 Force Mix", "format": "#,##0", "desc": "Missions logged by BLUEFOR rotational training units (all non-509th).", "dax": "COALESCE(CALCULATE([Mission Records], Fact_Missions[Force] = \"BLUE\"), 0)"},
        {"name": "BLUEFOR Flights", "folder": "02 Force Mix", "format": "#,##0", "desc": "Total flights executed by BLUEFOR units (all non-509th).", "dax": "COALESCE(CALCULATE([Total Flights], Fact_Missions[Force] = \"BLUE\"), 0)"},
        {"name": "BLUEFOR Flights (Series)", "folder": "02 Force Mix", "format": "#,##0", "desc": "Blank-preserving BLUEFOR flights for rotation-day line charts (hides empty days automatically).", "dax": "CALCULATE(SUM(Fact_Missions[Total_Flights]), Fact_Missions[Force] = \"BLUE\")"},
        {"name": "BLUEFOR Flight Hours", "folder": "02 Force Mix", "format": "#,##0.0", "desc": "Total flight hours executed by BLUEFOR units (all non-509th).", "dax": "COALESCE(CALCULATE([Flight Hours], Fact_Missions[Force] = \"BLUE\"), 0)"},
        {"name": "OPFOR Missions", "folder": "02 Force Mix", "format": "#,##0", "desc": "Missions logged by OPFOR (1-509th).", "dax": "COALESCE(CALCULATE([Mission Records], Fact_Missions[Force] = \"RED\"), 0)"},
        {"name": "OPFOR Flights", "folder": "02 Force Mix", "format": "#,##0", "desc": "Total flights executed by OPFOR (1-509th).", "dax": "COALESCE(CALCULATE([Total Flights], Fact_Missions[Force] = \"RED\"), 0)"},
        {"name": "OPFOR Flights (Series)", "folder": "02 Force Mix", "format": "#,##0", "desc": "Blank-preserving OPFOR flights for rotation-day line charts (hides empty days automatically).", "dax": "CALCULATE(SUM(Fact_Missions[Total_Flights]), Fact_Missions[Force] = \"RED\")"},
        {"name": "OPFOR Flight Hours", "folder": "02 Force Mix", "format": "#,##0.0", "desc": "Total flight hours executed by OPFOR (1-509th).", "dax": "COALESCE(CALCULATE([Flight Hours], Fact_Missions[Force] = \"RED\"), 0)"},
        {"name": "OPFOR Share %", "folder": "02 Force Mix", "format": "0.0%", "desc": "Percentage of total flights flown by OPFOR (RED).", "dax": "DIVIDE([OPFOR Flights], [Total Flights], 0)"},
        {"name": "Admin Buffer Missions", "folder": "03 Airspace & Altitude", "format": "#,##0", "desc": "Missions operating in or crossing the 701-1299 ft AGL Admin Buffer.", "dax": "COALESCE(CALCULATE(COUNTROWS(Fact_Missions), Fact_Missions[In_Admin_Buffer] = \"Yes\"), 0)"},
        {"name": "Admin Buffer Flights", "folder": "03 Airspace & Altitude", "format": "#,##0", "desc": "Total flights associated with missions entering or crossing the 701-1299 ft AGL Admin Buffer.", "dax": "COALESCE(CALCULATE([Total Flights], Fact_Missions[In_Admin_Buffer] = \"Yes\"), 0)"},
        {"name": "Low Alt Flights (SFC-700)", "folder": "03 Airspace & Altitude", "format": "#,##0", "desc": "Total flights operating strictly within Low Altitude (SFC-700 ft AGL).", "dax": "COALESCE(CALCULATE([Total Flights], Dim_Altitude_Band[Altitude_Band] = \"Low (SFC-700)\"), 0)"},
        {"name": "High Alt Flights (1300-2500)", "folder": "03 Airspace & Altitude", "format": "#,##0", "desc": "Total flights operating strictly within High Altitude (1300-2500 ft AGL).", "dax": "COALESCE(CALCULATE([Total Flights], Dim_Altitude_Band[Altitude_Band] = \"High (1300-2500)\"), 0)"},
        {"name": "Fort Polk Map X", "folder": "04 Keypad & Range", "format": "0.00", "desc": "Surveyed X coordinate (0-100) pixel-locked onto the 38-block Fort Polk Bing Hybrid satellite basemap.", "dax": "CALCULATE(AVERAGE(Bridge_Mission_Keypads[Map_X]), Bridge_Mission_Keypads[Is_On_Map] = \"Yes\")"},
        {"name": "Fort Polk Map Y", "folder": "04 Keypad & Range", "format": "0.00", "desc": "Surveyed Y coordinate (0-100) pixel-locked onto the 38-block Fort Polk Bing Hybrid satellite basemap.", "dax": "CALCULATE(AVERAGE(Bridge_Mission_Keypads[Map_Y]), Bridge_Mission_Keypads[Is_On_Map] = \"Yes\")"},
        {"name": "Avg Plot X", "folder": "04 Keypad & Range", "format": "0.00", "desc": "Jittered logical X coordinate across keypad zones.", "dax": "AVERAGE(Bridge_Mission_Keypads[Jitter_X])"},
        {"name": "Avg Plot Y", "folder": "04 Keypad & Range", "format": "0.00", "desc": "Jittered logical Y coordinate across keypad zones.", "dax": "AVERAGE(Bridge_Mission_Keypads[Jitter_Y])"},
        {"name": "Keypad Activity Count", "folder": "04 Keypad & Range", "format": "#,##0", "desc": "Count of mission touchpoints in each keypad cell.", "dax": "COUNTROWS(Bridge_Mission_Keypads)"},
        {"name": "Keypad Distinct Missions", "folder": "04 Keypad & Range", "format": "#,##0", "desc": "Distinct missions touching the selected keypad(s).", "dax": "DISTINCTCOUNT(Bridge_Mission_Keypads[Mission_Key])"},
        {"name": "Launch Keypad Missions", "folder": "04 Keypad & Range", "format": "#,##0", "desc": "Count of missions launching from each keypad.", "dax": "COALESCE(CALCULATE(DISTINCTCOUNT(Bridge_Mission_Keypads[Mission_Key]), Bridge_Mission_Keypads[Location_Role] = \"Launch\"), 0)"},
        {"name": "Active Keypads", "folder": "04 Keypad & Range", "format": "#,##0", "desc": "Count of distinct keypads with logged UAS activity under current filters.", "dax": "DISTINCTCOUNT(Bridge_Mission_Keypads[Keypad_ID])"},
        {"name": "Keypad Sorties", "folder": "04 Keypad & Range", "format": "#,##0", "desc": "De-duplicated sum of flights for missions operating in the selected keypad(s).", "dax": "SUMX(\n    SUMMARIZE(\n        Bridge_Mission_Keypads,\n        Bridge_Mission_Keypads[Mission_Key],\n        \"_F\", MAX(Bridge_Mission_Keypads[Mission_Flights])\n    ),\n    [_F]\n)"},
        {"name": "Keypad Distinct Systems", "folder": "04 Keypad & Range", "format": "#,##0", "desc": "Number of distinct UAS platform types congregating in a keypad.", "dax": "DISTINCTCOUNT(Bridge_Mission_Keypads[Aircraft_Clean])"},
        {"name": "Keypad Force Overlap", "folder": "04 Keypad & Range", "desc": "Flags keypads where both RED and BLUE UAS are active in the current filter context.", "dax": "VAR _Cnt = DISTINCTCOUNT(Bridge_Mission_Keypads[Force])\nRETURN\n    IF(_Cnt > 1, \"RED + BLUE\", MAX(Bridge_Mission_Keypads[Force]))"},
        {"name": "RED/BLUE Overlap Keypads", "folder": "04 Keypad & Range", "format": "#,##0", "desc": "Count of keypads where both BLUEFOR and OPFOR operated under current filters.", "dax": "COUNTROWS(\n    FILTER(\n        VALUES(Dim_Keypad_Coords[Keypad_ID]),\n        CALCULATE(DISTINCTCOUNT(Bridge_Mission_Keypads[Force])) > 1\n    )\n)"},
        {"name": "Avg Keypads per Mission", "folder": "04 Keypad & Range", "format": "0.0", "desc": "Average number of unique keypad cells covered per mission (measures system footprint/spread).", "dax": "AVERAGE(Fact_Missions[Keypads_Covered])"},
        {"name": "Avg Max Range (Cells)", "folder": "04 Keypad & Range", "format": "0.00", "desc": "Average Euclidean distance in keypad cells from Launch Keypad to farthest Mission Keypad.", "dax": "AVERAGE(Fact_Missions[Max_Range_Cells])"},
        {"name": "Peak Range Observed (Cells)", "folder": "04 Keypad & Range", "format": "0.00", "desc": "Maximum Launch-to-Mission distance in keypad cells observed under current filters.", "dax": "MAX(Fact_Missions[Max_Range_Cells])"},
        {"name": "Congested Keypads (3+ Systems)", "folder": "04 Keypad & Range", "format": "#,##0", "desc": "Count of keypads where 3 or more distinct aircraft types are congregating.", "dax": "COUNTROWS(\n    FILTER(\n        VALUES(Dim_Keypad_Coords[Keypad_ID]),\n        [Keypad Distinct Systems] >= 3\n    )\n)"},
        {"name": "Rotations Loaded", "folder": "05 Metadata", "format": "#,##0", "desc": "Total number of CTC rotations currently loaded in Dim_Rotations.", "dax": "COUNTROWS(Dim_Rotations)"},
        {"name": "Date Range Display", "folder": "05 Metadata", "desc": "Formatted logged date span across current filter context.", "dax": "VAR _MinD = MIN(Fact_Missions[Report_Date])\nVAR _MaxD = MAX(Fact_Missions[Report_Date])\nRETURN\n    IF(ISBLANK(_MinD), \"NO DATA\", FORMAT(_MinD, \"M/d/yy\") & \" - \" & FORMAT(_MaxD, \"M/d/yy\"))"},
        {"name": "Last Refresh Display", "folder": "05 Metadata", "desc": "Formatted timestamp of the last successful data refresh.", "dax": "MAX(Refresh_Metadata[Last_Refresh_Text])"},
        {"name": "Selected Rotations Label", "folder": "05 Metadata", "desc": "Displays which rotation(s) are currently selected.", "dax": "VAR _Cnt = DISTINCTCOUNT(Dim_Rotations[Rotation])\nRETURN\n    IF(\n        _Cnt = 1,\n        SELECTEDVALUE(Dim_Rotations[Rotation_Label]),\n        _Cnt & \" Rotations Selected\"\n    )"},
        {"name": "Active Flight Days", "folder": "06 Weather & Impact", "format": "#,##0", "desc": "Count of distinct dates with at least one logged UAS mission.", "dax": "DISTINCTCOUNT(Fact_Missions[Report_Date])"},
        {"name": "Avg Flights per Flight Day", "folder": "06 Weather & Impact", "format": "0.0", "desc": "Average daily flights across active flight dates under current filters.", "dax": "DIVIDE([Total Flights], [Active Flight Days])"},
        {"name": "Avg Flight Hours per Day", "folder": "06 Weather & Impact", "format": "0.0", "desc": "Average daily flight hours across active flight dates under current filters.", "dax": "DIVIDE([Flight Hours], [Active Flight Days])"},
        {"name": "Clear Day Flights", "folder": "06 Weather & Impact", "format": "#,##0", "desc": "Total flights executed on Clear / Favorable weather days (Precip < 0.10 in, Wind < 15 kt, Gust < 20 kt).", "dax": "COALESCE(CALCULATE([Total Flights], Dim_Weather_Daily[Is_Weather_Impacted] = \"No\"), 0)"},
        {"name": "High Wind Flights", "folder": "06 Weather & Impact", "format": "#,##0", "desc": "Total flights executed on High Wind days (Sustained >= 15 kt or Gust >= 20 kt).", "dax": "COALESCE(CALCULATE([Total Flights], Dim_Weather_Daily[Is_High_Wind_Day] = \"Yes\"), 0)"},
        {"name": "Rain Day Flights", "folder": "06 Weather & Impact", "format": "#,##0", "desc": "Total flights executed on Rain days (Daily Precip >= 0.10 in).", "dax": "COALESCE(CALCULATE([Total Flights], Dim_Weather_Daily[Is_Rain_Day] = \"Yes\"), 0)"},
        {"name": "Weather-Impacted Flights", "folder": "06 Weather & Impact", "format": "#,##0", "desc": "Total flights executed on High Wind or Rain days.", "dax": "COALESCE(CALCULATE([Total Flights], Dim_Weather_Daily[Is_Weather_Impacted] = \"Yes\"), 0)"},
        {"name": "Weather-Impacted Flight Share %", "folder": "06 Weather & Impact", "format": "0.0%", "desc": "Percentage of total flights flown during weather-impacted days (High Wind or Rain).", "dax": "DIVIDE([Weather-Impacted Flights], [Total Flights], 0)"},
        {"name": "Avg Flights (Clear Days)", "folder": "06 Weather & Impact", "format": "0.0", "desc": "Average daily flights on Clear / Favorable days.", "dax": "CALCULATE(\n    DIVIDE(SUM(Fact_Missions[Total_Flights]), DISTINCTCOUNT(Fact_Missions[Report_Date])),\n    Dim_Weather_Daily[Is_Weather_Impacted] = \"No\"\n)"},
        {"name": "Avg Flights (Wx-Impacted)", "folder": "06 Weather & Impact", "format": "0.0", "desc": "Average daily flights on Weather-Impacted days (High Wind >=15kt/Gust >=20kt or Rain >=0.10in).", "dax": "CALCULATE(\n    DIVIDE(SUM(Fact_Missions[Total_Flights]), DISTINCTCOUNT(Fact_Missions[Report_Date])),\n    Dim_Weather_Daily[Is_Weather_Impacted] = \"Yes\"\n)"},
        {"name": "Weather Sortie Impact %", "folder": "06 Weather & Impact", "format": "+0.0%;-0.0%;0.0%", "desc": "Percentage change in average daily flights on Weather-Impacted days relative to Clear / Favorable days.", "dax": "VAR _Clr = [Avg Flights (Clear Days)]\nVAR _Wx = [Avg Flights (Wx-Impacted)]\nRETURN\n    IF(NOT ISBLANK(_Clr) && NOT ISBLANK(_Wx) && _Clr > 0, DIVIDE(_Wx - _Clr, _Clr))"},
        {"name": "Daily Precip (Active Days, in)", "folder": "06 Weather & Impact", "format": "0.00", "desc": "Fort Polk daily precipitation (inches) on active flight dates; blank on non-flying dates for clean daily charts.", "dax": "IF(\n    COUNTROWS(Fact_Missions) > 0,\n    CALCULATE(\n        MAX(Dim_Weather_Daily[Precip_In]),\n        TREATAS(VALUES(Fact_Missions[Report_Date]), Dim_Weather_Daily[Weather_Date])\n    )\n)"},
        {"name": "Max Sustained Wind (Active Days, kt)", "folder": "06 Weather & Impact", "format": "0.0", "desc": "Fort Polk daily max sustained 10m wind (knots) on active flight dates.", "dax": "IF(\n    COUNTROWS(Fact_Missions) > 0,\n    CALCULATE(\n        MAX(Dim_Weather_Daily[Wind_Max_kt]),\n        TREATAS(VALUES(Fact_Missions[Report_Date]), Dim_Weather_Daily[Weather_Date])\n    )\n)"},
        {"name": "Peak Wind Gust Flown (kt)", "folder": "06 Weather & Impact", "format": "0.0", "desc": "Maximum Fort Polk daily wind gust (knots) observed on dates flown under current filters.", "dax": "IF(\n    COUNTROWS(Fact_Missions) > 0,\n    CALCULATE(\n        MAX(Dim_Weather_Daily[Wind_Gust_kt]),\n        TREATAS(VALUES(Fact_Missions[Report_Date]), Dim_Weather_Daily[Weather_Date])\n    )\n)"},
        {"name": "Peak Precip Flown (in)", "folder": "06 Weather & Impact", "format": "0.00", "desc": "Maximum Fort Polk daily precipitation (inches) observed on dates flown under current filters.", "dax": "IF(\n    COUNTROWS(Fact_Missions) > 0,\n    CALCULATE(\n        MAX(Dim_Weather_Daily[Precip_In]),\n        TREATAS(VALUES(Fact_Missions[Report_Date]), Dim_Weather_Daily[Weather_Date])\n    )\n)"},
        {"name": "Weather Source Status", "folder": "06 Weather & Impact", "desc": "Displays whether Fort Polk weather is pulling live Open-Meteo data or the embedded FY26 offline baseline.", "dax": "MAX(Dim_Weather_Daily[Weather_Source])"},
    ]

    write_table_tmdl(
        "_Measures",
        "Centralized DAX measures for BLUEFOR/OPFOR sorties, flight hours, altitude bands, 38-block keypad saturation, system range, and Fort Polk weather impact.",
        [{"name": "_Dummy", "type": "int64", "hidden": True}],
        "let\n    Source = #table(type table [_Dummy = Int64.Type], {{1}})\nin\n    Source",
        measures=measures,
    )


# =============================================================================
# 3. REPORT LAYER (PBIR — 5 PAGES + EMBEDDED FULLERTON MAP + CY25SU11 THEME)
# =============================================================================
def col_ref(entity: str, prop: str) -> dict:
    return {"Column": {"Expression": {"SourceRef": {"Entity": entity}}, "Property": prop}}


def meas_ref(entity: str, prop: str) -> dict:
    return {"Measure": {"Expression": {"SourceRef": {"Entity": entity}}, "Property": prop}}


def proj_col(entity: str, prop: str, active: bool = False, display_name: str = None) -> dict:
    p = {"field": col_ref(entity, prop), "queryRef": f"{entity}.{prop}", "nativeQueryRef": prop}
    if active:
        p["active"] = True
    if display_name:
        p["displayName"] = display_name
    return p


def proj_meas(entity: str, prop: str, display_name: str = None) -> dict:
    p = {"field": meas_ref(entity, prop), "queryRef": f"{entity}.{prop}", "nativeQueryRef": prop}
    if display_name:
        p["displayName"] = display_name
    return p


def lit(val: str) -> dict:
    return {"expr": {"Literal": {"Value": val}}}


def solid_color(hex_color: str) -> dict:
    return {"solid": {"color": lit(f"'{hex_color}'")}}


# Tactical Dark Ops Palette (calibrated to user's reference HTML dashboard)
C_BG = "#161B20"
C_TOPBAR = "#1A2027"
C_PANEL = "#1D242B"
C_PANEL2 = "#232B33"
C_BORDER = "#323C46"
C_BORDER_SOFT = "#2A323B"
C_TEXT = "#E8E5DC"
C_TEXT_DIM = "#8D98A3"
C_TEXT_FAINT = "#5E6A75"
C_AMBER = "#D9A440"
C_BLUE = "#5B8DB8"
C_GREEN = "#7FA65C"
C_RED = "#B5564A"
C_OPFOR_BG = "#221A1A"
C_OPFOR_CARD = "#2A1F1F"
C_OPFOR_BORDER = "#4A2E2C"


def base_vco(
    title: str = None,
    subtitle: str = None,
    show_border: bool = True,
    bg_color: str = C_PANEL,
    border_color: str = C_BORDER,
    title_color: str = C_TEXT,
    subtitle_color: str = C_TEXT_DIM,
) -> dict:
    vco = {
        "background": [{"properties": {"show": lit("true"), "color": solid_color(bg_color)}}],
        "border": [{"properties": {"show": lit("true" if show_border else "false"), "color": solid_color(border_color), "radius": lit("4D")}}],
        "dropShadow": [{"properties": {"show": lit("false")}}],
    }
    if title:
        vco["title"] = [{"properties": {"show": lit("true"), "text": lit(f"'{title}'"), "fontSize": lit("10.5D"), "bold": lit("true"), "fontColor": solid_color(title_color)}}]
    else:
        vco["title"] = [{"properties": {"show": lit("false")}}]
    if subtitle:
        vco["subTitle"] = [{"properties": {"show": lit("true"), "text": lit(f"'{subtitle}'"), "fontSize": lit("8.5D"), "fontColor": solid_color(subtitle_color)}}]
    return vco


def opfor_vco(title: str = None, subtitle: str = None) -> dict:
    return base_vco(
        title=title,
        subtitle=subtitle,
        show_border=True,
        bg_color=C_OPFOR_BG,
        border_color=C_RED,
        title_color=C_RED,
        subtitle_color="#A88985",
    )


def dark_axis(show_title: bool = False, font_size: str = "8.5D") -> dict:
    return {
        "show": lit("true"),
        "showAxisTitle": lit("true" if show_title else "false"),
        "fontSize": lit(font_size),
        "labelColor": solid_color(C_TEXT_DIM),
        "titleColor": solid_color(C_TEXT_DIM),
        "gridlineColor": solid_color(C_BORDER_SOFT),
    }


def dark_table_objects(header_bg: str = C_PANEL2, header_fg: str = C_AMBER) -> dict:
    return {
        "columnHeaders": [{"properties": {"fontColor": solid_color(header_fg), "backColor": solid_color(header_bg), "fontSize": lit("9D")}}],
        "values": [
            {
                "properties": {
                    "fontSize": lit("8.5D"),
                    "fontColorPrimary": solid_color(C_TEXT),
                    "backColorPrimary": solid_color(C_PANEL),
                    "fontColorSecondary": solid_color(C_TEXT),
                    "backColorSecondary": solid_color(C_PANEL2),
                }
            }
        ],
        "total": [{"properties": {"fontColor": solid_color(C_AMBER), "backColor": solid_color(C_TOPBAR)}}],
        "grid": [{"properties": {"outlineColor": solid_color(C_BORDER), "gridHorizontalColor": solid_color(C_BORDER_SOFT)}}],
    }


def make_visual(name: str, vtype: str, pos: tuple, query_state: dict = None, objects: dict = None, vco: dict = None, sort_def: dict = None) -> dict:
    x, y, w, h, z = pos
    viz = {"visualType": vtype, "drillFilterOtherVisuals": True}
    if query_state is not None:
        q = {"queryState": query_state}
        if sort_def:
            q["sortDefinition"] = sort_def
        viz["query"] = q
    if objects:
        viz["objects"] = objects
    if vco:
        viz["visualContainerObjects"] = vco
    return {
        "$schema": SCHEMA_VIZ,
        "name": name,
        "position": {"x": x, "y": y, "z": z, "width": w, "height": h, "tabOrder": z},
        "visual": viz,
    }


def make_header_banner(name: str, title: str, subtitle: str, width: int = 1256, z: int = 100) -> dict:
    return {
        "$schema": SCHEMA_VIZ,
        "name": name,
        "position": {"x": 12, "y": 8, "z": z, "width": width, "height": 42, "tabOrder": z},
        "visual": {
            "visualType": "textbox",
            "objects": {
                "general": [
                    {
                        "properties": {
                            "paragraphs": [
                                {
                                    "textRuns": [
                                        {"value": title, "textStyle": {"fontWeight": "bold", "fontSize": "14pt", "color": C_TEXT}},
                                        {"value": f"   ·   {subtitle}", "textStyle": {"fontSize": "9pt", "color": C_TEXT_DIM}},
                                    ]
                                }
                            ]
                        }
                    }
                ]
            },
            "visualContainerObjects": {
                "background": [{"properties": {"show": lit("true"), "color": solid_color(C_TOPBAR)}}],
                "border": [{"properties": {"show": lit("true"), "color": solid_color(C_BORDER), "radius": lit("4D")}}],
                "dropShadow": [{"properties": {"show": lit("false")}}],
                "title": [{"properties": {"show": lit("false")}}],
            },
        },
    }


def make_card(
    name: str,
    pos: tuple,
    measure_name: str,
    label_override: str = None,
    value_color: str = C_TEXT,
    bg_color: str = C_PANEL,
    border_color: str = C_BORDER,
    font_size: str = "18D",
    show_category_label: bool = True,
) -> dict:
    return make_visual(
        name=name,
        vtype="card",
        pos=pos,
        query_state={"Values": {"projections": [proj_meas("_Measures", measure_name, display_name=label_override)]}},
        objects={
            "labels": [{"properties": {"color": solid_color(value_color), "fontSize": lit(font_size), "bold": lit("true"), "labelDisplayUnits": lit("1D")}}],
            "categoryLabels": [{"properties": {"show": lit("true" if show_category_label else "false"), "color": solid_color(C_TEXT_DIM), "fontSize": lit("8.5D")}}],
        },
        vco=base_vco(title=None, show_border=True, bg_color=bg_color, border_color=border_color),
    )


def make_action_button(
    name: str,
    pos: tuple,
    label: str,
    target_page_id: str,
    tooltip: str,
    fill_color: str = C_AMBER,
    text_color: str = C_BG,
    border_color: str = C_AMBER,
) -> dict:
    x, y, w, h, z = pos
    return {
        "$schema": SCHEMA_VIZ,
        "name": name,
        "position": {"x": x, "y": y, "z": z, "width": w, "height": h, "tabOrder": z},
        "howCreated": "InsertVisualButton",
        "visual": {
            "visualType": "actionButton",
            "objects": {
                "icon": [
                    {"properties": {"shapeType": lit("'blank'")}, "selector": {"id": "default"}},
                ],
                "text": [
                    {"properties": {"show": lit("true")}},
                    {
                        "properties": {
                            "text": lit(f"'{label}'"),
                            "fontColor": solid_color(text_color),
                            "fontSize": lit("10D"),
                            "bold": lit("true"),
                            "horizontalAlignment": lit("'center'"),
                            "verticalAlignment": lit("'middle'"),
                        },
                        "selector": {"id": "default"},
                    },
                ],
                "fill": [
                    {"properties": {"show": lit("true")}},
                    {
                        "properties": {
                            "fillColor": solid_color(fill_color),
                            "transparency": lit("0D"),
                        },
                        "selector": {"id": "default"},
                    },
                ],
                "outline": [
                    {"properties": {"show": lit("true")}},
                    {
                        "properties": {
                            "lineColor": solid_color(border_color),
                            "weight": lit("1D"),
                            "roundEdge": lit("4D"),
                        },
                        "selector": {"id": "default"},
                    },
                ],
            },
            "visualContainerObjects": {
                "background": [{"properties": {"show": lit("false")}}],
                "border": [{"properties": {"show": lit("false")}}],
                "dropShadow": [{"properties": {"show": lit("false")}}],
                "title": [{"properties": {"show": lit("false")}}],
                "visualLink": [
                    {
                        "properties": {
                            "show": lit("true"),
                            "type": lit("'PageNavigation'"),
                            "navigationSection": lit(f"'{target_page_id}'"),
                            "tooltip": lit(f"'{tooltip}'"),
                        }
                    }
                ],
            },
            "drillFilterOtherVisuals": True,
        },
    }


def make_gif_clip_button(
    name: str,
    pos: tuple,
    gif_filename: str,
    target_page_id: str,
    tooltip: str,
    border_color: str = C_BORDER,
) -> dict:
    """Native Power BI actionButton with an animated GIF registered as its Fill Image.
    Auto-plays offline in Power BI Desktop & Gov Service with zero custom visuals,
    and navigates directly to the target page on Ctrl+Click (Desktop) / Click (Service).
    """
    x, y, w, h, z = pos
    return {
        "$schema": SCHEMA_VIZ,
        "name": name,
        "position": {"x": x, "y": y, "z": z, "width": w, "height": h, "tabOrder": z},
        "howCreated": "InsertVisualButton",
        "visual": {
            "visualType": "actionButton",
            "objects": {
                "icon": [
                    {"properties": {"show": lit("false")}},
                    {"properties": {"shapeType": lit("'blank'")}, "selector": {"id": "default"}},
                ],
                "text": [
                    {"properties": {"show": lit("false")}},
                ],
                "fill": [
                    {"properties": {"show": lit("true")}},
                    {
                        "properties": {
                            "fillColor": solid_color(C_BG),
                            "transparency": lit("0D"),
                            "image": {
                                "image": {
                                    "name": lit(f"'{gif_filename}'"),
                                    "url": {
                                        "expr": {
                                            "ResourcePackageItem": {
                                                "PackageName": "RegisteredResources",
                                                "PackageType": 1,
                                                "ItemName": gif_filename,
                                            }
                                        }
                                    },
                                    "scaling": lit("'Fit'"),
                                }
                            },
                        },
                        "selector": {"id": "default"},
                    },
                ],
                "outline": [
                    {"properties": {"show": lit("true")}},
                    {
                        "properties": {
                            "lineColor": solid_color(border_color),
                            "weight": lit("1D"),
                            "roundEdge": lit("4D"),
                        },
                        "selector": {"id": "default"},
                    },
                ],
            },
            "visualContainerObjects": {
                "background": [{"properties": {"show": lit("false")}}],
                "border": [{"properties": {"show": lit("false")}}],
                "dropShadow": [{"properties": {"show": lit("false")}}],
                "title": [{"properties": {"show": lit("false")}}],
                "visualLink": [
                    {
                        "properties": {
                            "show": lit("true"),
                            "type": lit("'PageNavigation'"),
                            "navigationSection": lit(f"'{target_page_id}'"),
                            "tooltip": lit(f"'{tooltip}'"),
                        }
                    }
                ],
            },
            "drillFilterOtherVisuals": True,
        },
    }


def make_textbox(name: str, pos: tuple, paragraphs: list, vco: dict = None) -> dict:
    x, y, w, h, z = pos
    return {
        "$schema": SCHEMA_VIZ,
        "name": name,
        "position": {"x": x, "y": y, "z": z, "width": w, "height": h, "tabOrder": z},
        "visual": {
            "visualType": "textbox",
            "objects": {"general": [{"properties": {"paragraphs": paragraphs}}]},
            "visualContainerObjects": vco if vco is not None else base_vco(title=None, show_border=True, bg_color=C_PANEL, border_color=C_BORDER),
        },
    }


def make_slicer(name: str, pos: tuple, entity: str, prop: str, header_text: str, mode: str = "Dropdown") -> dict:
    return make_visual(
        name=name,
        vtype="slicer",
        pos=pos,
        query_state={"Values": {"projections": [proj_col(entity, prop, active=True)]}},
        objects={
            "data": [{"properties": {"mode": lit(f"'{mode}'")}}],
            "header": [{"properties": {"show": lit("true"), "text": lit(f"'{header_text}'"), "textSize": lit("8.5D"), "fontColor": solid_color(C_AMBER)}}],
            "items": [{"properties": {"textSize": lit("8.5D"), "fontColor": solid_color(C_TEXT), "background": solid_color(C_PANEL2)}}],
        },
        vco=base_vco(title=None, show_border=True, bg_color=C_PANEL, border_color=C_BORDER),
    )


HOWTO_GIF_FILES = [
    "demo_add_rotation.gif",
    "demo_filter_cross.gif",
    "demo_keypad_weather.gif",
    "demo_publish_teams.gif",
]


def build_resources():
    os.makedirs(RPT_BASE_THEMES, exist_ok=True)
    os.makedirs(RPT_REG_RES, exist_ok=True)

    # Extract exact CY25SU11.json base theme from user's Gov PBIX
    with zipfile.ZipFile(ORIG_PBIX, "r") as z:
        with open(os.path.join(RPT_BASE_THEMES, "CY25SU11.json"), "wb") as f:
            f.write(z.read("Report/StaticResources/SharedResources/BaseThemes/CY25SU11.json"))

    # Copy pre-rendered offline 38-block / 312-cell Fort Polk Bing Hybrid dark tactical basemap
    script_dir = os.path.dirname(os.path.abspath(__file__))
    basemap_src = os.path.join(script_dir, "FortPolk_All38_Keypads_Dark.jpg")
    shutil.copy2(basemap_src, os.path.join(RPT_REG_RES, "FortPolk_All38_Keypads_Dark.jpg"))

    # Copy offline looping animated walkthrough GIFs for Tab 8 (Instructions & How-To)
    gifs_dir = os.path.join(script_dir, "howto_gifs")
    for gf in HOWTO_GIF_FILES:
        shutil.copy2(os.path.join(gifs_dir, gf), os.path.join(RPT_REG_RES, gf))

    custom_theme = {
        "name": "UAS_Ops_Theme",
        "dataColors": [
            "#5B8DB8", "#7FA65C", "#B5564A", "#D9A440", "#8D74B8",
            "#38BDF8", "#E07A5F", "#4ECDC4", "#94A3B8", "#F472B6",
        ],
        "foreground": C_TEXT,
        "foregroundNeutralSecondary": C_TEXT_DIM,
        "foregroundNeutralTertiary": C_TEXT_FAINT,
        "background": C_PANEL,
        "backgroundLight": C_PANEL2,
        "backgroundNeutral": C_BORDER,
        "tableAccent": C_AMBER,
        "good": C_GREEN,
        "neutral": C_AMBER,
        "bad": C_RED,
        "maximum": C_RED,
        "center": C_AMBER,
        "minimum": C_PANEL2,
        "null": C_TEXT_FAINT,
        "textClasses": {
            "label": {"color": C_TEXT_DIM, "fontSize": 9, "fontFace": "Segoe UI"},
            "callout": {"color": C_TEXT, "fontSize": 20, "fontFace": "Segoe UI", "fontWeight": "bold"},
            "title": {"color": C_TEXT, "fontSize": 11, "fontFace": "Segoe UI", "fontWeight": "bold"},
            "header": {"color": C_AMBER, "fontSize": 10, "fontFace": "Segoe UI", "fontWeight": "semibold"},
            "largeTitle": {"color": C_TEXT, "fontSize": 15, "fontFace": "Segoe UI", "fontWeight": "bold"},
        },
        "visualStyles": {
            "*": {
                "*": {
                    "fontFamily": [{"value": "Segoe UI"}],
                    "background": [{"color": {"solid": {"color": C_PANEL}}, "transparency": 0}],
                }
            }
        },
    }
    write_json(os.path.join(RPT_REG_RES, "UAS_Ops_Theme.json"), custom_theme)


def build_report():
    build_resources()

    write_json(os.path.join(RPT_DEF, "version.json"), {"$schema": SCHEMA_VERSION, "version": "2.0.0"})

    write_json(
        os.path.join(RPT_DEF, "report.json"),
        {
            "$schema": SCHEMA_REPORT,
            "themeCollection": {
                "baseTheme": {
                    "name": "CY25SU11",
                    "reportVersionAtImport": "5.69",
                    "type": "SharedResources",
                },
                "customTheme": {
                    "name": "UAS_Ops_Theme",
                    "reportVersionAtImport": "5.69",
                    "type": "RegisteredResources",
                },
            },
            "resourcePackages": [
                {
                    "name": "SharedResources",
                    "type": "SharedResources",
                    "items": [{"name": "CY25SU11", "path": "BaseThemes/CY25SU11.json", "type": "BaseTheme"}],
                },
                {
                    "name": "RegisteredResources",
                    "type": "RegisteredResources",
                    "items": [
                        {"name": "UAS_Ops_Theme", "path": "UAS_Ops_Theme.json", "type": "CustomTheme"},
                        {"name": "FortPolk_All38_Keypads_Dark.jpg", "path": "FortPolk_All38_Keypads_Dark.jpg", "type": "Image"},
                        *[{"name": gf, "path": gf, "type": "Image"} for gf in HOWTO_GIF_FILES],
                    ],
                },
            ],
            "settings": {
                "useStylableVisualContainerHeader": True,
                "useEnhancedTooltips": True,
                "defaultDrillFilterOtherVisuals": True,
                "exportDataMode": "AllowSummarized",
                "allowChangeFilterTypes": True,
                "useDefaultAggregateDisplayName": True,
            },
            "annotations": [{"name": "PBI_ProTooling", "value": "[\"DevMode\"]"}],
        },
    )

    pages_spec = [
        ("p1_overview", "1. UAS Flight Operations"),
        ("p2_keypad_map", "2. Keypad Saturation Map"),
        ("p3_system_range", "3. System Range & Altitude"),
        ("p4_fy_trends", "4. FY Rotation Trends"),
        ("p5_mission_log", "5. Mission Log (CUI)"),
        ("p6_add_rotation", "6. + Add Rotation"),
        ("p7_weather_impact", "7. Weather & UAS Impact"),
        ("p8_instructions", "8. Instructions & How-To"),
    ]
    write_json(
        os.path.join(RPT_PAGES, "pages.json"),
        {"$schema": SCHEMA_PAGES, "pageOrder": [p[0] for p in pages_spec], "activePageName": "p1_overview"},
    )

    def write_page(page_id: str, display_name: str, visuals: list):
        pdir = os.path.join(RPT_PAGES, page_id)
        write_json(
            os.path.join(pdir, "page.json"),
            {
                "$schema": SCHEMA_PAGE,
                "name": page_id,
                "displayName": display_name,
                "displayOption": "FitToPage",
                "width": 1280,
                "height": 720,
                "objects": {"background": [{"properties": {"color": solid_color(C_BG), "transparency": lit("0D")}}]},
            },
        )
        for v in visuals:
            write_json(os.path.join(pdir, "visuals", v["name"], "visual.json"), v)

    # --- PAGE 1: UAS FLIGHT OPERATIONS (Tactical Dark Ops Layout + Add Rotation Button) ---
    p1_visuals = [
        make_header_banner(
            "p1_banner",
            "UAS FLIGHT OPERATIONS",
            "R-1..R-10 RSOI  ·  T-1..T-15 FOF  ·  RD-1..RD-8 Redeploy  |  OPFOR (1-509th) Separated from BLUEFOR",
            width=920,
        ),
        make_card(
            "p1_chip_dates",
            (940, 8, 170, 42, 110),
            "Date Range Display",
            "LOGGED RANGE",
            C_AMBER,
            C_TOPBAR,
            C_BORDER,
            font_size="11D",
            show_category_label=False,
        ),
        make_action_button(
            "p1_btn_add_rot",
            (1118, 8, 150, 42, 120),
            "+ ADD ROTATION",
            "p6_add_rotation",
            "Open the Add Rotation Data Source panel (Ctrl+Click in Desktop, Click in Service)",
            fill_color=C_AMBER,
            text_color=C_BG,
            border_color=C_AMBER,
        ),
        # Left Tactical Sidebar (matches HTML .sidebar)
        make_slicer("p1_sl_rot", (12, 58, 204, 146, 200), "Dim_Rotations", "Rotation_Label", "ROTATION / MBCT", "Basic"),
        make_slicer("p1_sl_ac", (12, 212, 204, 214, 210), "Fact_Missions", "Aircraft_Clean", "AIRCRAFT TYPE", "Basic"),
        make_slicer("p1_sl_unit", (12, 434, 204, 66, 220), "Fact_Missions", "Unit_Clean", "CO - BN (UNIT)", "Dropdown"),
        make_slicer("p1_sl_alt", (12, 508, 204, 66, 230), "Dim_Altitude_Band", "Altitude_Band", "ALTITUDE BAND", "Dropdown"),
        make_slicer("p1_sl_fy", (12, 582, 204, 62, 240), "Dim_Rotations", "FY", "FISCAL YEAR", "Dropdown"),
        make_card("p1_kpi_refresh", (12, 652, 204, 58, 250), "Last Refresh Display", "LAST REFRESH", C_TEXT_DIM, C_PANEL, C_BORDER, font_size="10D"),
        # OPFOR (1-509th) Dedicated Crimson Band (top of main area)
        make_card("p1_opfor_msn", (226, 58, 254, 62, 300), "OPFOR Missions", "OPFOR (1-509TH) MISSIONS", C_TEXT, C_OPFOR_CARD, C_RED, font_size="17D"),
        make_card("p1_opfor_flt", (488, 58, 254, 62, 310), "OPFOR Flights", "OPFOR (1-509TH) FLIGHTS", C_RED, C_OPFOR_CARD, C_RED, font_size="17D"),
        make_card("p1_opfor_hrs", (750, 58, 254, 62, 320), "OPFOR Flight Hours", "OPFOR (1-509TH) FLT HRS", C_TEXT, C_OPFOR_CARD, C_RED, font_size="17D"),
        make_card("p1_opfor_share", (1012, 58, 256, 62, 330), "OPFOR Share %", "OPFOR SHARE OF FLIGHTS", C_RED, C_OPFOR_CARD, C_RED, font_size="17D"),
        # BLUEFOR Rotational Training Unit KPI Row
        make_card("p1_blue_msn", (226, 128, 254, 64, 340), "BLUEFOR Missions", "BLUEFOR MISSIONS LOGGED", C_TEXT, C_PANEL, C_BORDER, font_size="18D"),
        make_card("p1_blue_flt", (488, 128, 254, 64, 350), "BLUEFOR Flights", "BLUEFOR TOTAL FLIGHTS", C_AMBER, C_PANEL, C_BORDER, font_size="18D"),
        make_card("p1_blue_hrs", (750, 128, 254, 64, 360), "BLUEFOR Flight Hours", "BLUEFOR FLIGHT HOURS", C_TEXT, C_PANEL, C_BORDER, font_size="18D"),
        make_card("p1_kpi_actypes", (1012, 128, 256, 64, 370), "Active Aircraft Types", "AIRCRAFT TYPES IN VIEW", C_BLUE, C_PANEL, C_BORDER, font_size="18D"),
        # BLUEFOR Activity by Rotation Day (multi-rotation line chart — blank-preserving Series measure hides empty days)
        make_visual(
            name="p1_line_blue_tempo",
            vtype="lineChart",
            pos=(226, 200, 1042, 162, 400),
            query_state={
                "Category": {"projections": [proj_col("Dim_Battle_Period", "Battle_Period", active=True)]},
                "Series": {"projections": [proj_col("Dim_Rotations", "Rotation_Label")]},
                "Y": {"projections": [proj_meas("_Measures", "BLUEFOR Flights (Series)")]},
            },
            objects={
                "legend": [{"properties": {"show": lit("true"), "position": lit("'Top'"), "labelColor": solid_color(C_TEXT_DIM), "fontSize": lit("8.5D")}}],
                "lineStyles": [{"properties": {"strokeWidth": lit("2D"), "showMarker": lit("true"), "markerSize": lit("3D")}}],
                "categoryAxis": [{"properties": dark_axis(show_title=False, font_size="8.5D")}],
                "valueAxis": [{"properties": dark_axis(show_title=False, font_size="8.5D")}],
            },
            vco=base_vco("BLUEFOR — FLIGHT ACTIVITY BY ROTATION DAY (FLIGHTS)", "R-1..R-10 = RSOI  |  T-1..T-15 = Force on Force  |  RD-1..RD-8 = Redeploy"),
        ),
        # OPFOR (1-509th) Activity by Rotation Day (crimson-bordered matching scale)
        make_visual(
            name="p1_line_opfor_tempo",
            vtype="lineChart",
            pos=(226, 370, 1042, 146, 410),
            query_state={
                "Category": {"projections": [proj_col("Dim_Battle_Period", "Battle_Period", active=True)]},
                "Series": {"projections": [proj_col("Dim_Rotations", "Rotation_Label")]},
                "Y": {"projections": [proj_meas("_Measures", "OPFOR Flights (Series)")]},
            },
            objects={
                "legend": [{"properties": {"show": lit("true"), "position": lit("'Top'"), "labelColor": solid_color(C_TEXT_DIM), "fontSize": lit("8.5D")}}],
                "lineStyles": [{"properties": {"strokeWidth": lit("2D"), "showMarker": lit("true"), "markerSize": lit("3D")}}],
                "categoryAxis": [{"properties": dark_axis(show_title=False, font_size="8.5D")}],
                "valueAxis": [{"properties": dark_axis(show_title=False, font_size="8.5D")}],
            },
            vco=opfor_vco("OPFOR — 1-509TH ACTIVITY BY ROTATION DAY (FLIGHTS)", "Same rotation-day scale as BLUEFOR above for direct tempo spike comparison"),
        ),
        # Bottom Left: Total Flights by Aircraft Type (horizontal bar)
        make_visual(
            name="p1_bar_aircraft",
            vtype="barChart",
            pos=(226, 524, 574, 186, 500),
            query_state={
                "Category": {"projections": [proj_col("Fact_Missions", "Aircraft_Clean", active=True)]},
                "Y": {"projections": [proj_meas("_Measures", "Total Flights")]},
            },
            sort_def={"sort": [{"field": meas_ref("_Measures", "Total Flights"), "direction": "Descending"}]},
            objects={
                "dataPoint": [{"properties": {"fill": solid_color(C_AMBER)}}],
                "labels": [{"properties": {"show": lit("true"), "fontSize": lit("8D"), "color": solid_color(C_TEXT)}}],
                "categoryAxis": [{"properties": dark_axis(show_title=False, font_size="8.5D")}],
                "valueAxis": [{"properties": dark_axis(show_title=False, font_size="8D")}],
            },
            vco=base_vco("TOTAL FLIGHTS BY AIRCRAFT TYPE", "Click any platform to cross-filter rotation tempo & launch keypads"),
        ),
        # Bottom Right: Top Launch Keypads (vertical column)
        make_visual(
            name="p1_col_launch_kp",
            vtype="clusteredColumnChart",
            pos=(808, 524, 460, 186, 510),
            query_state={
                "Category": {"projections": [proj_col("Dim_Keypad_Coords", "Keypad_ID", active=True)]},
                "Y": {"projections": [proj_meas("_Measures", "Launch Keypad Missions")]},
            },
            sort_def={"sort": [{"field": meas_ref("_Measures", "Launch Keypad Missions"), "direction": "Descending"}]},
            objects={
                "dataPoint": [{"properties": {"fill": solid_color(C_BLUE)}}],
                "labels": [{"properties": {"show": lit("true"), "fontSize": lit("8D"), "color": solid_color(C_TEXT)}}],
                "categoryAxis": [{"properties": dark_axis(show_title=False, font_size="8.5D")}],
                "valueAxis": [{"properties": dark_axis(show_title=False, font_size="8D")}],
            },
            vco=base_vco("TOP LAUNCH KEYPADS", "Missions launched per keypad cell across selected rotations"),
        ),
    ]
    write_page("p1_overview", "1. UAS Flight Operations", p1_visuals)

    # --- PAGE 2: KEYPAD SATURATION MAP (38-BLOCK / 312-CELL OFFLINE FORT POLK BING HYBRID MAP) ---
    p2_visuals = [
        make_header_banner(
            "p2_banner",
            "KEYPAD SATURATION MAP — FORT POLK (38 BLOCKS / 312 CELLS)",
            "Offline Bing Hybrid Satellite + Surveyed Keypad Grid  |  Main Box (A-R) & A-Series (AA-AT)  |  Size = Sorties, Color = Rotation / MBCT",
        ),
        make_slicer("p2_sl_rot", (12, 56, 198, 54, 200), "Dim_Rotations", "Rotation_Label", "ROTATION / MBCT", "Dropdown"),
        make_slicer("p2_sl_force", (218, 56, 146, 54, 210), "Fact_Missions", "Force", "FORCE (BLUE/RED)", "Dropdown"),
        make_slicer("p2_sl_role", (372, 56, 152, 54, 220), "Bridge_Mission_Keypads", "Location_Role", "LAUNCH / MISSION", "Dropdown"),
        make_slicer("p2_sl_zone", (532, 56, 178, 54, 230), "Dim_Keypad_Coords", "Grid_Zone", "GRID ZONE", "Dropdown"),
        make_slicer("p2_sl_bp", (718, 56, 154, 54, 240), "Dim_Battle_Period", "Battle_Period", "ROTATION DAY", "Dropdown"),
        make_slicer("p2_sl_ac", (880, 56, 184, 54, 250), "Fact_Missions", "Aircraft_Clean", "AIRCRAFT TYPE", "Dropdown"),
        make_slicer("p2_sl_alt", (1072, 56, 196, 54, 260), "Dim_Altitude_Band", "Altitude_Band", "ALTITUDE BAND", "Dropdown"),
        # Full 38-Block / 312-Cell Pixel-Locked Fort Polk Satellite Scatter Plotter
        make_visual(
            name="p2_scatter_plotter",
            vtype="scatterChart",
            pos=(12, 118, 804, 592, 300),
            query_state={
                "Category": {"projections": [proj_col("Dim_Keypad_Coords", "Keypad_ID", active=True)]},
                "Series": {"projections": [proj_col("Dim_Rotations", "Rotation_Label")]},
                "X": {"projections": [proj_meas("_Measures", "Fort Polk Map X")]},
                "Y": {"projections": [proj_meas("_Measures", "Fort Polk Map Y")]},
                "Size": {"projections": [proj_meas("_Measures", "Keypad Sorties")]},
                "Tooltips": {
                    "projections": [
                        proj_col("Dim_Keypad_Coords", "Block_ID", display_name="Block"),
                        proj_col("Dim_Keypad_Coords", "Grid_Zone", display_name="Zone"),
                        proj_meas("_Measures", "Keypad Distinct Missions"),
                        proj_meas("_Measures", "Keypad Distinct Systems"),
                        proj_meas("_Measures", "Keypad Force Overlap"),
                    ]
                },
            },
            objects={
                "legend": [{"properties": {"show": lit("true"), "position": lit("'Bottom'"), "fontSize": lit("8.5D"), "labelColor": solid_color(C_TEXT)}}],
                "categoryAxis": [{"properties": {"show": lit("false"), "showAxisTitle": lit("false"), "start": lit("0D"), "end": lit("100D")}}],
                "valueAxis": [{"properties": {"show": lit("false"), "showAxisTitle": lit("false"), "start": lit("0D"), "end": lit("100D")}}],
                "plotArea": [
                    {
                        "properties": {
                            "transparency": lit("0D"),
                            "image": {
                                "image": {
                                    "name": lit("'FortPolk_All38_Keypads_Dark.jpg'"),
                                    "url": {
                                        "expr": {
                                            "ResourcePackageItem": {
                                                "PackageName": "RegisteredResources",
                                                "PackageType": 1,
                                                "ItemName": "FortPolk_All38_Keypads_Dark.jpg",
                                            }
                                        }
                                    },
                                    "scaling": lit("'Fill'"),
                                }
                            },
                        }
                    }
                ],
                "markers": [{"properties": {"transparency": lit("30D")}}],
                "categoryLabels": [{"properties": {"show": lit("false")}}],
            },
            vco=base_vco(
                "FORT POLK KEYPAD SATURATION MAP (A-R & AA-AT)",
                "Surveyed 312-cell coordinates over offline Bing Hybrid imagery — zero internet required in Gov CUI",
            ),
        ),
        # Right Top KPIs
        make_card("p2_kpi_active_kp", (824, 118, 218, 66, 310), "Active Keypads", "ACTIVE KEYPADS", C_AMBER, C_PANEL, C_BORDER, font_size="18D"),
        make_card("p2_kpi_overlap_kp", (1050, 118, 218, 66, 320), "RED/BLUE Overlap Keypads", "RED + BLUE OVERLAP", C_RED, C_OPFOR_CARD, C_RED, font_size="18D"),
        # Right Middle: Top Congested Keypads & Overlap Table
        make_visual(
            name="p2_tbl_hotspots",
            vtype="tableEx",
            pos=(824, 192, 444, 294, 330),
            query_state={
                "Values": {
                    "projections": [
                        proj_col("Dim_Keypad_Coords", "Keypad_ID", display_name="Keypad"),
                        proj_col("Dim_Keypad_Coords", "Block_ID", display_name="Blk"),
                        proj_meas("_Measures", "Keypad Distinct Missions", display_name="Msn"),
                        proj_meas("_Measures", "Keypad Sorties", display_name="Sorties"),
                        proj_meas("_Measures", "Keypad Distinct Systems", display_name="Sys"),
                        proj_meas("_Measures", "Keypad Force Overlap", display_name="Force"),
                    ]
                }
            },
            sort_def={"sort": [{"field": meas_ref("_Measures", "Keypad Sorties"), "direction": "Descending"}]},
            objects=dark_table_objects(header_bg=C_PANEL2, header_fg=C_AMBER),
            vco=base_vco("TOP CONGESTED KEYPADS & FORCE OVERLAP", "Click any keypad row to highlight on the satellite map"),
        ),
        # Right Bottom: Activity by Keypad Block (BLUE vs RED)
        make_visual(
            name="p2_bar_blocks",
            vtype="barChart",
            pos=(824, 494, 444, 216, 340),
            query_state={
                "Category": {"projections": [proj_col("Dim_Keypad_Coords", "Block_ID", active=True)]},
                "Series": {"projections": [proj_col("Bridge_Mission_Keypads", "Force")]},
                "Y": {"projections": [proj_meas("_Measures", "Keypad Activity Count")]},
            },
            sort_def={"sort": [{"field": meas_ref("_Measures", "Keypad Activity Count"), "direction": "Descending"}]},
            objects={
                "legend": [{"properties": {"show": lit("true"), "position": lit("'Top'"), "labelColor": solid_color(C_TEXT_DIM), "fontSize": lit("8D")}}],
                "labels": [{"properties": {"show": lit("true"), "fontSize": lit("8D"), "color": solid_color(C_TEXT)}}],
                "categoryAxis": [{"properties": dark_axis(show_title=False, font_size="8.5D")}],
                "valueAxis": [{"properties": dark_axis(show_title=False, font_size="8D")}],
            },
            vco=base_vco("ACTIVITY HITS BY KEYPAD BLOCK (BLUE vs RED)", "Top blocks by combined Launch + Mission keypad touchpoints"),
        ),
    ]
    write_page("p2_keypad_map", "2. Keypad Saturation Map", p2_visuals)

    # --- PAGE 3: SYSTEM RANGE & ALTITUDE ---
    p3_visuals = [
        make_header_banner(
            "p3_banner",
            "SYSTEM RANGE, FOOTPRINT & AIRSPACE ALTITUDE BANDS",
            "Separates local congregators from wide-area ranging systems  |  Low: SFC-700  ·  Admin Buffer: 701-1299  ·  High: 1300-2500 ft AGL",
        ),
        make_slicer("p3_sl_rot", (12, 56, 180, 58, 200), "Dim_Rotations", "Rotation_Label", "ROTATION / MBCT", "Dropdown"),
        make_slicer("p3_sl_force", (200, 56, 136, 58, 210), "Fact_Missions", "Force", "FORCE", "Dropdown"),
        make_slicer("p3_sl_bp", (344, 56, 146, 58, 220), "Dim_Battle_Period", "Battle_Period", "ROTATION DAY", "Dropdown"),
        make_card("p3_kpi_kps", (498, 56, 186, 58, 300), "Avg Keypads per Mission", "AVG KEYPADS / MSN", C_BLUE, C_PANEL, C_BORDER, font_size="17D"),
        make_card("p3_kpi_rng", (692, 56, 186, 58, 310), "Avg Max Range (Cells)", "AVG RANGE (CELLS)", C_GREEN, C_PANEL, C_BORDER, font_size="17D"),
        make_card("p3_kpi_cong", (886, 56, 186, 58, 320), "Congested Keypads (3+ Systems)", "3+ SYSTEM KEYPADS", C_AMBER, C_PANEL, C_BORDER, font_size="17D"),
        make_card("p3_kpi_buf", (1080, 56, 188, 58, 330), "Admin Buffer Missions", "ADMIN BUFFER (701-1299)", C_AMBER, C_PANEL, C_AMBER, font_size="17D"),
        make_visual(
            name="p3_scatter_range",
            vtype="scatterChart",
            pos=(12, 122, 620, 588, 400),
            query_state={
                "Category": {"projections": [proj_col("Fact_Missions", "Aircraft_Clean", active=True)]},
                "Series": {"projections": [proj_col("Fact_Missions", "Force")]},
                "X": {"projections": [proj_meas("_Measures", "Avg Max Range (Cells)")]},
                "Y": {"projections": [proj_meas("_Measures", "Avg Keypads per Mission")]},
                "Size": {"projections": [proj_meas("_Measures", "Total Flights")]},
                "Tooltips": {"projections": [proj_meas("_Measures", "Flight Hours"), proj_meas("_Measures", "Peak Range Observed (Cells)"), proj_meas("_Measures", "Admin Buffer Missions")]},
            },
            objects={
                "legend": [{"properties": {"show": lit("true"), "position": lit("'Top'"), "labelColor": solid_color(C_TEXT_DIM)}}],
                "categoryLabels": [{"properties": {"show": lit("true"), "fontSize": lit("8.5D"), "color": solid_color(C_TEXT)}}],
                "categoryAxis": [{"properties": dark_axis(show_title=True, font_size="8.5D")}],
                "valueAxis": [{"properties": dark_axis(show_title=True, font_size="8.5D")}],
            },
            vco=base_vco("SYSTEM RANGING VS. FOOTPRINT PROFILE", "Bottom-Left = Local Congregators  |  Top-Right = Wide-Area Ranging Systems"),
        ),
        make_visual(
            name="p3_bar_altitude",
            vtype="clusteredBarChart",
            pos=(640, 122, 628, 258, 410),
            query_state={
                "Category": {"projections": [proj_col("Dim_Altitude_Band", "Altitude_Band", active=True)]},
                "Series": {"projections": [proj_col("Fact_Missions", "Force")]},
                "Y": {"projections": [proj_meas("_Measures", "Total Flights")]},
            },
            objects={
                "legend": [{"properties": {"show": lit("true"), "position": lit("'Top'"), "labelColor": solid_color(C_TEXT_DIM)}}],
                "labels": [{"properties": {"show": lit("true"), "fontSize": lit("8.5D"), "color": solid_color(C_TEXT)}}],
                "categoryAxis": [{"properties": dark_axis(show_title=False, font_size="8.5D")}],
                "valueAxis": [{"properties": dark_axis(show_title=False, font_size="8.5D")}],
            },
            vco=base_vco("FLIGHTS BY AIRSPACE ALTITUDE BAND", "Low: SFC-700  |  Admin Buffer: 701-1299  |  High: 1300-2500  |  Above 2500"),
        ),
        make_visual(
            name="p3_tbl_altitude",
            vtype="tableEx",
            pos=(640, 388, 628, 322, 420),
            query_state={
                "Values": {
                    "projections": [
                        proj_col("Fact_Missions", "Rotation", display_name="Rot"),
                        proj_col("Dim_Battle_Period", "Battle_Period", display_name="Day"),
                        proj_col("Fact_Missions", "Aircraft_Clean", display_name="System"),
                        proj_col("Fact_Missions", "Unit_Clean", display_name="Unit"),
                        proj_col("Fact_Missions", "Launch_Keypad", display_name="Launch"),
                        proj_col("Fact_Missions", "MSN_Altitude_Raw", display_name="Reported Alt"),
                        proj_col("Fact_Missions", "In_Admin_Buffer", display_name="Buffer"),
                        proj_meas("_Measures", "Total Flights", display_name="Flts"),
                    ]
                }
            },
            sort_def={"sort": [{"field": col_ref("Fact_Missions", "In_Admin_Buffer"), "direction": "Descending"}]},
            objects=dark_table_objects(header_bg=C_PANEL2, header_fg=C_AMBER),
            vco=base_vco("AIRSPACE ALTITUDE BAND AUDIT", "Sorted with Admin Buffer (701-1299 ft) missions at top  |  Click any row to cross-filter"),
        ),
    ]
    write_page("p3_system_range", "3. System Range & Altitude", p3_visuals)

    # --- PAGE 4: FY ROTATION TRENDS ---
    p4_visuals = [
        make_header_banner(
            "p4_banner",
            "FISCAL YEAR MULTI-ROTATION TRENDS & COMPARISON",
            "Grows automatically as each monthly rotation is added  |  Compare Flights, Flight Hours, and BLUEFOR vs. OPFOR across the FY",
        ),
        make_slicer("p4_sl_fy", (12, 56, 132, 58, 200), "Dim_Rotations", "FY", "FISCAL YEAR", "Dropdown"),
        make_slicer("p4_sl_force", (152, 56, 140, 58, 210), "Fact_Missions", "Force", "FORCE", "Dropdown"),
        make_slicer("p4_sl_ac", (300, 56, 196, 58, 220), "Fact_Missions", "Aircraft_Clean", "AIRCRAFT TYPE", "Dropdown"),
        make_slicer("p4_sl_alt", (504, 56, 204, 58, 230), "Dim_Altitude_Band", "Altitude_Band", "ALTITUDE BAND", "Dropdown"),
        make_card("p4_kpi_tot", (716, 56, 176, 58, 300), "Total Flights", "FY TOTAL FLIGHTS", C_AMBER, C_PANEL, C_BORDER, font_size="17D"),
        make_card("p4_kpi_hrs", (900, 56, 176, 58, 310), "Flight Hours", "FY FLIGHT HOURS", C_GREEN, C_PANEL, C_BORDER, font_size="17D"),
        make_card("p4_kpi_redpct", (1084, 56, 184, 58, 320), "OPFOR Share %", "OPFOR SHARE %", C_RED, C_OPFOR_CARD, C_RED, font_size="17D"),
        make_visual(
            name="p4_combo_by_rot",
            vtype="lineClusteredColumnComboChart",
            pos=(12, 122, 620, 276, 400),
            query_state={
                "Category": {"projections": [proj_col("Dim_Rotations", "Rotation_Label", active=True)]},
                "Y": {"projections": [proj_meas("_Measures", "Flight Hours")]},
                "Y2": {"projections": [proj_meas("_Measures", "Total Flights")]},
            },
            objects={
                "legend": [{"properties": {"show": lit("true"), "position": lit("'Top'"), "labelColor": solid_color(C_TEXT_DIM)}}],
                "labels": [{"properties": {"show": lit("true"), "fontSize": lit("8.5D"), "color": solid_color(C_TEXT)}}],
                "categoryAxis": [{"properties": dark_axis(show_title=False, font_size="8.5D")}],
                "valueAxis": [{"properties": {**dark_axis(show_title=False, font_size="8.5D"), "secShow": lit("true")}}],
            },
            vco=base_vco("FLIGHT HOURS & TOTAL FLIGHTS BY ROTATION / MBCT", "Full-FY cumulative growth as rotations are added"),
        ),
        make_visual(
            name="p4_col_force_rot",
            vtype="columnChart",
            pos=(640, 122, 628, 276, 410),
            query_state={
                "Category": {"projections": [proj_col("Dim_Rotations", "Rotation_Label", active=True)]},
                "Series": {"projections": [proj_col("Fact_Missions", "Force")]},
                "Y": {"projections": [proj_meas("_Measures", "Total Flights")]},
            },
            objects={
                "legend": [{"properties": {"show": lit("true"), "position": lit("'Top'"), "labelColor": solid_color(C_TEXT_DIM)}}],
                "labels": [{"properties": {"show": lit("true"), "fontSize": lit("8.5D"), "color": solid_color(C_TEXT)}}],
                "categoryAxis": [{"properties": dark_axis(show_title=False, font_size="8.5D")}],
                "valueAxis": [{"properties": dark_axis(show_title=False, font_size="8.5D")}],
            },
            vco=base_vco("BLUEFOR VS. OPFOR SORTIES BY ROTATION", "Compare force sortie balance across rotations"),
        ),
        make_visual(
            name="p4_line_overlay",
            vtype="lineChart",
            pos=(12, 406, 1256, 304, 420),
            query_state={
                "Category": {"projections": [proj_col("Dim_Battle_Period", "Battle_Period", active=True)]},
                "Series": {"projections": [proj_col("Dim_Rotations", "Rotation_Label")]},
                "Y": {"projections": [proj_meas("_Measures", "Flight Hours (Series)")]},
            },
            objects={
                "legend": [{"properties": {"show": lit("true"), "position": lit("'Top'"), "labelColor": solid_color(C_TEXT_DIM)}}],
                "lineStyles": [{"properties": {"strokeWidth": lit("2D"), "showMarker": lit("true"), "markerSize": lit("3D")}}],
                "categoryAxis": [{"properties": dark_axis(show_title=False, font_size="8.5D")}],
                "valueAxis": [{"properties": dark_axis(show_title=True, font_size="8.5D")}],
            },
            vco=base_vco("FLIGHT HOURS TEMPO OVERLAY BY ROTATION DAY (R-1 THROUGH RD-8)", "Directly compare cumulative flight hour surges across rotations"),
        ),
    ]
    write_page("p4_fy_trends", "4. FY Rotation Trends", p4_visuals)

    # --- PAGE 5: MISSION LOG (CUI) ---
    p5_visuals = [
        make_header_banner(
            "p5_banner",
            "MISSION LOG & RESTRICTED PERSONNEL VIEW (CUI)",
            "Authoritative records originate in Teams Lists — make corrections in the List, not Power BI  |  Hide page for non-PII sharing",
        ),
        make_slicer("p5_sl_rot", (12, 56, 180, 58, 200), "Dim_Rotations", "Rotation_Label", "ROTATION / MBCT", "Dropdown"),
        make_slicer("p5_sl_force", (200, 56, 130, 58, 210), "Fact_Missions", "Force", "FORCE", "Dropdown"),
        make_slicer("p5_sl_unit", (338, 56, 174, 58, 220), "Fact_Missions", "Unit_Clean", "CO - BN (UNIT)", "Dropdown"),
        make_slicer("p5_sl_ac", (520, 56, 184, 58, 230), "Fact_Missions", "Aircraft_Clean", "AIRCRAFT TYPE", "Dropdown"),
        make_slicer("p5_sl_buf", (712, 56, 178, 58, 240), "Fact_Missions", "In_Admin_Buffer", "ADMIN BUFFER", "Dropdown"),
        make_slicer("p5_sl_stat", (898, 56, 134, 58, 250), "Fact_Missions", "MSN_Status", "STATUS", "Dropdown"),
        make_card("p5_kpi_recs", (1040, 56, 110, 58, 300), "Mission Records", "RECORDS", C_AMBER, C_PANEL, C_BORDER, font_size="16D"),
        make_card("p5_kpi_act", (1158, 56, 110, 58, 310), "Active Missions", "ACTIVE", C_GREEN, C_PANEL, C_BORDER, font_size="16D"),
        make_visual(
            name="p5_tbl_log",
            vtype="tableEx",
            pos=(12, 122, 1256, 588, 400),
            query_state={
                "Values": {
                    "projections": [
                        proj_col("Fact_Missions", "Report_Date", display_name="Date"),
                        proj_col("Dim_Rotations", "Rotation_Label", display_name="Rot / MBCT"),
                        proj_col("Dim_Battle_Period", "Battle_Period", display_name="Day"),
                        proj_col("Fact_Missions", "Force", display_name="Force"),
                        proj_col("Fact_Missions", "Aircraft_Clean", display_name="Aircraft"),
                        proj_col("Fact_Missions", "Unit_Clean", display_name="CO - BN"),
                        proj_col("Fact_Missions", "OC_T_Callsign", display_name="Callsign"),
                        proj_col("Fact_Missions", "Launch_Keypad", display_name="Launch KP"),
                        proj_col("Fact_Missions", "MSN_Keypad_Raw", display_name="MSN Keypads"),
                        proj_col("Fact_Missions", "Altitude_Band", display_name="Altitude Band"),
                        proj_col("Fact_Missions", "Total_Flights", display_name="Flts"),
                        proj_col("Fact_Missions", "Flight_Hours", display_name="Hrs"),
                        proj_col("Fact_Missions", "MSN_Status", display_name="Status"),
                        proj_col("Fact_Missions", "SM_Rank_Name", display_name="SM Rank, Name"),
                    ]
                }
            },
            sort_def={"sort": [{"field": col_ref("Fact_Missions", "Report_Date"), "direction": "Descending"}]},
            objects=dark_table_objects(header_bg=C_PANEL2, header_fg=C_AMBER),
            vco=base_vco("MISSION LOG (SORTED NEWEST FIRST)", "Click any column header to sort  |  Hide or delete this page for non-PII leadership distribution"),
        ),
    ]
    write_page("p5_mission_log", "5. Mission Log (CUI)", p5_visuals)

    # --- PAGE 6: + ADD ROTATION (ZERO-CODE PARAMETER DATA SOURCE CONTROL PANEL) ---
    p6_guide_paragraphs = [
        {"textRuns": [{"value": "CONNECT A NEW ROTATION LIST (ZERO CODE — 3 STEPS)", "textStyle": {"fontWeight": "bold", "fontSize": "11.5pt", "color": C_AMBER}}]},
        {"textRuns": [{"value": " ", "textStyle": {"fontSize": "5pt", "color": C_TEXT}}]},
        {"textRuns": [
            {"value": "STEP 1 — Open the Parameter Form", "textStyle": {"fontWeight": "bold", "fontSize": "10pt", "color": C_TEXT}},
        ]},
        {"textRuns": [
            {"value": "In Power BI Desktop, click ", "textStyle": {"fontSize": "9.5pt", "color": C_TEXT_DIM}},
            {"value": "Home  ->  Transform data (drop-down arrow)  ->  Edit parameters", "textStyle": {"fontWeight": "bold", "fontSize": "9.5pt", "color": C_AMBER}},
            {"value": ".", "textStyle": {"fontSize": "9.5pt", "color": C_TEXT_DIM}},
        ]},
        {"textRuns": [{"value": " ", "textStyle": {"fontSize": "5pt", "color": C_TEXT}}]},
        {"textRuns": [
            {"value": "STEP 2 — Fill in the New Rotation Fields", "textStyle": {"fontWeight": "bold", "fontSize": "10pt", "color": C_TEXT}},
        ]},
        {"textRuns": [
            {"value": "• p_Enable_New_Rotation: ", "textStyle": {"fontWeight": "bold", "fontSize": "9pt", "color": C_BLUE}},
            {"value": "Change from \"No\" to \"Yes\"", "textStyle": {"fontSize": "9pt", "color": C_TEXT}},
        ]},
        {"textRuns": [
            {"value": "• p_New_Source_Type: ", "textStyle": {"fontWeight": "bold", "fontSize": "9pt", "color": C_BLUE}},
            {"value": "\"SharePoint\" (live Teams List) or \"CSV\" (exported file)", "textStyle": {"fontSize": "9pt", "color": C_TEXT}},
        ]},
        {"textRuns": [
            {"value": "• p_New_Rotation_Code: ", "textStyle": {"fontWeight": "bold", "fontSize": "9pt", "color": C_BLUE}},
            {"value": "e.g. 26-11   |   ", "textStyle": {"fontSize": "9pt", "color": C_TEXT}},
            {"value": "p_New_MBCT_Unit: ", "textStyle": {"fontWeight": "bold", "fontSize": "9pt", "color": C_BLUE}},
            {"value": "e.g. 1-101 ABN", "textStyle": {"fontSize": "9pt", "color": C_TEXT}},
        ]},
        {"textRuns": [
            {"value": "• p_New_T1_Start_Date: ", "textStyle": {"fontWeight": "bold", "fontSize": "9pt", "color": C_BLUE}},
            {"value": "YYYY-MM-DD (auto-aligns R-1..R-10, T-1..T-15, RD-1..RD-8)", "textStyle": {"fontSize": "9pt", "color": C_TEXT}},
        ]},
        {"textRuns": [
            {"value": "• p_New_RSOI_Days / p_New_FOF_Days: ", "textStyle": {"fontWeight": "bold", "fontSize": "9pt", "color": C_BLUE}},
            {"value": "Defaults 10 and 14 (adjust per rotation calendar)", "textStyle": {"fontSize": "9pt", "color": C_TEXT}},
        ]},
        {"textRuns": [
            {"value": "• p_New_SharePoint_Site_URL: ", "textStyle": {"fontWeight": "bold", "fontSize": "9pt", "color": C_BLUE}},
            {"value": "Teams SharePoint site URL (or full CSV path if CSV)", "textStyle": {"fontSize": "9pt", "color": C_TEXT}},
        ]},
        {"textRuns": [
            {"value": "• p_New_SharePoint_List_Name: ", "textStyle": {"fontWeight": "bold", "fontSize": "9pt", "color": C_BLUE}},
            {"value": "Exact Teams List display name (blank if CSV)", "textStyle": {"fontSize": "9pt", "color": C_TEXT}},
        ]},
        {"textRuns": [{"value": " ", "textStyle": {"fontSize": "5pt", "color": C_TEXT}}]},
        {"textRuns": [
            {"value": "STEP 3 — Apply & Refresh", "textStyle": {"fontWeight": "bold", "fontSize": "10pt", "color": C_TEXT}},
        ]},
        {"textRuns": [
            {"value": "Click ", "textStyle": {"fontSize": "9.5pt", "color": C_TEXT_DIM}},
            {"value": "OK  ->  Apply changes", "textStyle": {"fontWeight": "bold", "fontSize": "9.5pt", "color": C_GREEN}},
            {"value": ". Sign in with your Organizational Account if prompted for SharePoint. The new rotation appears automatically in the Registry table on the right and across all 5 operational pages.", "textStyle": {"fontSize": "9.5pt", "color": C_TEXT_DIM}},
        ]},
        {"textRuns": [{"value": " ", "textStyle": {"fontSize": "6pt", "color": C_TEXT}}]},
        {"textRuns": [{"value": "NEXT MONTH ROLLOVER (KEEPING PRIOR ROTATIONS)", "textStyle": {"fontWeight": "bold", "fontSize": "10.5pt", "color": C_AMBER}}]},
        {"textRuns": [
            {"value": "When the active rotation ends and you start a new month:", "textStyle": {"fontSize": "9pt", "color": C_TEXT_DIM}},
        ]},
        {"textRuns": [
            {"value": "1. Export the finished Teams List to CSV or duplicate ", "textStyle": {"fontSize": "9pt", "color": C_TEXT}},
            {"value": "SRC_SharePoint_TEMPLATE", "textStyle": {"fontWeight": "bold", "fontSize": "9pt", "color": C_BLUE}},
            {"value": " in Transform data and freeze it (disable Include in Report Refresh).", "textStyle": {"fontSize": "9pt", "color": C_TEXT}},
        ]},
        {"textRuns": [
            {"value": "2. Append its query name to ", "textStyle": {"fontSize": "9pt", "color": C_TEXT}},
            {"value": "Fact_Missions", "textStyle": {"fontWeight": "bold", "fontSize": "9pt", "color": C_BLUE}},
            {"value": " and add its 1-line row to ", "textStyle": {"fontSize": "9pt", "color": C_TEXT}},
            {"value": "Dim_Rotations", "textStyle": {"fontWeight": "bold", "fontSize": "9pt", "color": C_BLUE}},
            {"value": ".", "textStyle": {"fontSize": "9pt", "color": C_TEXT}},
        ]},
        {"textRuns": [
            {"value": "3. Point the Edit Parameters form above to the brand-new monthly Teams List — Power BI Service Scheduled Refresh stays enabled automatically!", "textStyle": {"fontSize": "9pt", "color": C_GREEN}},
        ]},
    ]

    p6_visuals = [
        make_header_banner(
            "p6_banner",
            "ADD NEW ROTATION DATA SOURCE — PARAMETER CONTROL PANEL",
            "Zero-code SharePoint / CSV onboarding  |  Preserves Gov Power BI Service Scheduled Refresh  |  Auto-aligns R / T / RD battle days",
            width=1098,
        ),
        make_action_button(
            "p6_btn_back",
            (1118, 8, 150, 42, 120),
            "<- BACK TO OPS",
            "p1_overview",
            "Return to Page 1: UAS Flight Operations",
            fill_color=C_PANEL2,
            text_color=C_AMBER,
            border_color=C_AMBER,
        ),
        make_textbox(
            "p6_txt_guide",
            (12, 58, 540, 652, 200),
            p6_guide_paragraphs,
            vco=base_vco("MONTHLY ROTATION ONBOARDING GUIDE", "No M code required for the active rotation — use Edit Parameters", bg_color=C_PANEL, border_color=C_AMBER),
        ),
        make_card("p6_kpi_rots", (560, 58, 171, 64, 300), "Rotations Loaded", "ROTATIONS LOADED", C_AMBER, C_PANEL, C_BORDER, font_size="18D"),
        make_card("p6_kpi_msns", (739, 58, 171, 64, 310), "Mission Records", "TOTAL MISSIONS", C_TEXT, C_PANEL, C_BORDER, font_size="18D"),
        make_card("p6_kpi_flts", (918, 58, 171, 64, 320), "Total Flights", "TOTAL FLIGHTS", C_BLUE, C_PANEL, C_BORDER, font_size="18D"),
        make_card("p6_kpi_ref", (1097, 58, 171, 64, 330), "Last Refresh Display", "LAST REFRESH", C_GREEN, C_PANEL, C_BORDER, font_size="10D"),
        make_visual(
            name="p6_tbl_registry",
            vtype="tableEx",
            pos=(560, 130, 708, 580, 400),
            query_state={
                "Values": {
                    "projections": [
                        proj_col("Dim_Rotations", "Rotation", display_name="Rot"),
                        proj_col("Dim_Rotations", "MBCT_Unit", display_name="MBCT"),
                        proj_col("Dim_Rotations", "T1_Start_Date", display_name="T-1 Date"),
                        proj_col("Dim_Rotations", "RSOI_Days", display_name="RSOI"),
                        proj_col("Dim_Rotations", "FOF_Days", display_name="FOF"),
                        proj_col("Dim_Rotations", "Rotation_Status", display_name="Source Status"),
                        proj_meas("_Measures", "Mission Records", display_name="Missions"),
                        proj_meas("_Measures", "Total Flights", display_name="Flights"),
                        proj_meas("_Measures", "Flight Hours", display_name="Flt Hrs"),
                    ]
                }
            },
            sort_def={"sort": [{"field": col_ref("Dim_Rotations", "Rotation"), "direction": "Ascending"}]},
            objects=dark_table_objects(header_bg=C_PANEL2, header_fg=C_AMBER),
            vco=base_vco("LOADED ROTATIONS REGISTRY", "Live verification table — newly connected rotations appear here immediately after Refresh"),
        ),
    ]
    write_page("p6_add_rotation", "6. + Add Rotation", p6_visuals)

    # --- PAGE 7: WEATHER & UAS IMPACT (FORT POLK DAILY PRECIP & WIND CORRELATION) ---
    p7_visuals = [
        make_header_banner(
            "p7_banner",
            "FORT POLK WEATHER & UAS EMPLOYMENT CORRELATION",
            "Public Open-Meteo Archive (31.045N, -93.192W / Near KPOE) + Offline FY26 Fallback  |  High Wind >=15kt / Gust >=20kt  ·  Rain >=0.10in",
            width=1028,
        ),
        make_card(
            "p7_chip_wx_src",
            (1048, 8, 220, 42, 110),
            "Weather Source Status",
            "WEATHER SOURCE",
            C_GREEN,
            C_TOPBAR,
            C_BORDER,
            font_size="9.5D",
            show_category_label=False,
        ),
        make_slicer("p7_sl_rot", (12, 56, 176, 58, 200), "Dim_Rotations", "Rotation_Label", "ROTATION / MBCT", "Dropdown"),
        make_slicer("p7_sl_wx", (196, 56, 170, 58, 210), "Dim_Weather_Daily", "Weather_Category", "WEATHER CONDITION", "Dropdown"),
        make_slicer("p7_sl_force", (374, 56, 126, 58, 220), "Fact_Missions", "Force", "FORCE", "Dropdown"),
        make_slicer("p7_sl_ac", (508, 56, 168, 58, 230), "Fact_Missions", "Aircraft_Clean", "AIRCRAFT TYPE", "Dropdown"),
        make_card("p7_kpi_clear_avg", (684, 56, 140, 58, 300), "Avg Flights (Clear Days)", "CLEAR DAY AVG", C_GREEN, C_PANEL, C_BORDER, font_size="16D"),
        make_card("p7_kpi_wx_avg", (832, 56, 140, 58, 310), "Avg Flights (Wx-Impacted)", "WX-IMPACTED AVG", C_AMBER, C_PANEL, C_BORDER, font_size="16D"),
        make_card("p7_kpi_delta", (980, 56, 140, 58, 320), "Weather Sortie Impact %", "WX SORTIE DELTA", C_RED, C_OPFOR_CARD, C_RED, font_size="16D"),
        make_card("p7_kpi_peak_gust", (1128, 56, 140, 58, 330), "Peak Wind Gust Flown (kt)", "PEAK GUST (KT)", C_BLUE, C_PANEL, C_BORDER, font_size="16D"),
        # Middle Left: Daily Flights (Columns) vs. Daily Precipitation (Line) across active dates
        make_visual(
            name="p7_combo_wx_tempo",
            vtype="lineClusteredColumnComboChart",
            pos=(12, 122, 620, 288, 400),
            query_state={
                "Category": {"projections": [proj_col("Dim_Weather_Daily", "Weather_Date", active=True)]},
                "Y": {"projections": [proj_meas("_Measures", "Total Flights (Series)", display_name="Daily Flights")]},
                "Y2": {"projections": [proj_meas("_Measures", "Daily Precip (Active Days, in)", display_name="Daily Precip (in)")]},
                "Tooltips": {
                    "projections": [
                        proj_meas("_Measures", "Peak Wind Gust Flown (kt)", display_name="Peak Gust (kt)"),
                        proj_meas("_Measures", "Max Sustained Wind (Active Days, kt)", display_name="Max Wind (kt)"),
                        proj_meas("_Measures", "Flight Hours", display_name="Flight Hours"),
                    ]
                },
            },
            objects={
                "legend": [{"properties": {"show": lit("true"), "position": lit("'Top'"), "labelColor": solid_color(C_TEXT_DIM), "fontSize": lit("8.5D")}}],
                "labels": [{"properties": {"show": lit("false")}}],
                "categoryAxis": [{"properties": dark_axis(show_title=False, font_size="8D")}],
                "valueAxis": [{"properties": {**dark_axis(show_title=False, font_size="8D"), "secShow": lit("true")}}],
            },
            vco=base_vco("DAILY FLIGHTS VS. PRECIPITATION (IN) BY DATE", "Bars = Daily Flights  |  Line = Fort Polk Daily Precip (in)  |  Select a Rotation to zoom in"),
        ),
        # Middle Right: Daily Flights vs. Peak Wind Gusts (kt) Scatter Plot
        make_visual(
            name="p7_scatter_wind",
            vtype="scatterChart",
            pos=(640, 122, 628, 288, 410),
            query_state={
                "Category": {"projections": [proj_col("Dim_Weather_Daily", "Weather_Date", active=True)]},
                "Series": {"projections": [proj_col("Dim_Weather_Daily", "Weather_Category")]},
                "X": {"projections": [proj_meas("_Measures", "Peak Wind Gust Flown (kt)", display_name="Peak Wind Gust (kt)")]},
                "Y": {"projections": [proj_meas("_Measures", "Total Flights (Series)", display_name="Daily Flights")]},
                "Size": {"projections": [proj_meas("_Measures", "Flight Hours (Series)", display_name="Flight Hours")]},
                "Tooltips": {
                    "projections": [
                        proj_meas("_Measures", "Daily Precip (Active Days, in)", display_name="Precip (in)"),
                        proj_meas("_Measures", "Max Sustained Wind (Active Days, kt)", display_name="Sustained Wind (kt)"),
                        proj_meas("_Measures", "Active Aircraft Types", display_name="Aircraft Types"),
                    ]
                },
            },
            objects={
                "legend": [{"properties": {"show": lit("true"), "position": lit("'Top'"), "labelColor": solid_color(C_TEXT_DIM), "fontSize": lit("8D")}}],
                "categoryLabels": [{"properties": {"show": lit("false")}}],
                "categoryAxis": [{"properties": dark_axis(show_title=True, font_size="8.5D")}],
                "valueAxis": [{"properties": dark_axis(show_title=True, font_size="8.5D")}],
            },
            vco=base_vco("DAILY FLIGHTS VS. PEAK WIND GUSTS (KT)", "Each bubble = 1 flight day  |  Size = Flight Hours  |  Color = Weather Condition"),
        ),
        # Bottom Left: Avg Daily Flights by Weather Condition
        make_visual(
            name="p7_bar_wx_cat",
            vtype="clusteredBarChart",
            pos=(12, 418, 540, 292, 500),
            query_state={
                "Category": {"projections": [proj_col("Dim_Weather_Daily", "Weather_Category", active=True)]},
                "Y": {"projections": [proj_meas("_Measures", "Avg Flights per Flight Day", display_name="Avg Flights / Day")]},
                "Tooltips": {
                    "projections": [
                        proj_meas("_Measures", "Active Flight Days", display_name="Flight Days"),
                        proj_meas("_Measures", "Total Flights", display_name="Total Flights"),
                        proj_meas("_Measures", "Avg Flight Hours per Day", display_name="Avg Hrs / Day"),
                    ]
                },
            },
            objects={
                "dataPoint": [{"properties": {"fill": solid_color(C_AMBER)}}],
                "labels": [{"properties": {"show": lit("true"), "fontSize": lit("8.5D"), "color": solid_color(C_TEXT)}}],
                "categoryAxis": [{"properties": dark_axis(show_title=False, font_size="8.5D")}],
                "valueAxis": [{"properties": dark_axis(show_title=False, font_size="8D")}],
            },
            vco=base_vco("AVG DAILY FLIGHTS BY WEATHER CONDITION", "Apples-to-apples flights/day: Clear vs. High Wind (>=15kt/Gust >=20kt) & Rain (>=0.10in)"),
        ),
        # Bottom Right: Aircraft Weather Resilience & Peak Operating Conditions Table
        make_visual(
            name="p7_tbl_ac_wx",
            vtype="tableEx",
            pos=(560, 418, 708, 292, 510),
            query_state={
                "Values": {
                    "projections": [
                        proj_col("Fact_Missions", "Aircraft_Clean", display_name="Aircraft"),
                        proj_meas("_Measures", "Total Flights", display_name="Flights"),
                        proj_meas("_Measures", "Clear Day Flights", display_name="Clear"),
                        proj_meas("_Measures", "High Wind Flights", display_name="Hi-Wind"),
                        proj_meas("_Measures", "Rain Day Flights", display_name="Rain"),
                        proj_meas("_Measures", "Weather-Impacted Flight Share %", display_name="Wx %"),
                        proj_meas("_Measures", "Peak Wind Gust Flown (kt)", display_name="Max Gust"),
                        proj_meas("_Measures", "Peak Precip Flown (in)", display_name="Max Rain"),
                    ]
                }
            },
            sort_def={"sort": [{"field": meas_ref("_Measures", "Total Flights"), "direction": "Descending"}]},
            objects=dark_table_objects(header_bg=C_PANEL2, header_fg=C_AMBER),
            vco=base_vco("AIRCRAFT WEATHER RESILIENCE & PEAK CONDITIONS", "Sorties on Clear vs. High Wind / Rain days plus max wind gust (kt) & daily rain (in) flown per platform"),
        ),
    ]
    write_page("p7_weather_impact", "7. Weather & UAS Impact", p7_visuals)

    # --- PAGE 8: INSTRUCTIONS & ANIMATED HOW-TO GUIDES (OFFLINE LOOPING GIF WALKTHROUGHS) ---
    def make_howto_caption(name: str, pos: tuple, heading: str, lines: list, border_color: str = C_BORDER) -> dict:
        paras = [
            {"textRuns": [{"value": heading, "textStyle": {"fontWeight": "bold", "fontSize": "9.5pt", "color": C_AMBER}}]},
        ]
        for lead, body, lead_col in lines:
            paras.append(
                {
                    "textRuns": [
                        {"value": lead, "textStyle": {"fontWeight": "bold", "fontSize": "8.5pt", "color": lead_col}},
                        {"value": body, "textStyle": {"fontSize": "8.5pt", "color": C_TEXT}},
                    ]
                }
            )
        return make_textbox(
            name,
            pos,
            paras,
            vco=base_vco(title=None, show_border=True, bg_color=C_PANEL, border_color=border_color),
        )

    p8_visuals = [
        make_header_banner(
            "p8_banner",
            "INSTRUCTIONS & ANIMATED HOW-TO GUIDES",
            "100% Offline Looping Clips (Zero Custom Visuals)  ·  Ctrl+Click Any Clip in Desktop (Click in Service) to Open That Tab",
            width=956,
        ),
        make_action_button(
            "p8_btn_add",
            (976, 8, 142, 42, 110),
            "+ ADD ROTATION",
            "p6_add_rotation",
            "Jump to Page 6: + Add Rotation Parameter Control Panel",
            fill_color=C_AMBER,
            text_color=C_BG,
            border_color=C_AMBER,
        ),
        make_action_button(
            "p8_btn_back",
            (1126, 8, 142, 42, 120),
            "<- BACK TO OPS",
            "p1_overview",
            "Return to Page 1: UAS Flight Operations",
            fill_color=C_PANEL2,
            text_color=C_AMBER,
            border_color=C_AMBER,
        ),
        # Top-Left: Clip 1 — Add a New Rotation (Zero Code)
        make_gif_clip_button(
            "p8_clip_add_rot",
            (12, 58, 624, 222, 200),
            "demo_add_rotation.gif",
            "p6_add_rotation",
            "Ctrl+Click to open Page 6: + Add Rotation Control Panel",
            border_color=C_AMBER,
        ),
        make_howto_caption(
            "p8_txt_add_rot",
            (12, 286, 624, 94, 210),
            "1. ADD A NEW ROTATION (ZERO CODE — JUMP TO TAB 6)",
            [
                ("Open Form: ", "Home -> Transform data (drop-down arrow) -> Edit parameters.", C_BLUE),
                ("Fill Fields: ", "Set p_Enable_New_Rotation = Yes, T-1 Start Date (auto-aligns R/T/RD), SharePoint URL & List Name.", C_BLUE),
                ("Apply: ", "Click OK -> Apply changes -> sign in with CAC/Org Account; verify new row in Tab 6 Registry.", C_GREEN),
            ],
            border_color=C_AMBER,
        ),
        # Top-Right: Clip 2 — Slice, Compare & Cross-Filter
        make_gif_clip_button(
            "p8_clip_filter",
            (644, 58, 624, 222, 220),
            "demo_filter_cross.gif",
            "p1_overview",
            "Ctrl+Click to open Page 1: UAS Flight Operations",
            border_color=C_BORDER,
        ),
        make_howto_caption(
            "p8_txt_filter",
            (644, 286, 624, 94, 230),
            "2. SLICE, COMPARE & CROSS-FILTER (JUMP TO TAB 1)",
            [
                ("Multi-Rotation: ", "Use the left ROTATION / MBCT slicer; hold Ctrl to compare 2+ rotations side by side.", C_BLUE),
                ("Cross-Filter: ", "Click any Aircraft bar or Launch Keypad column to filter OPFOR (1-509th) vs BLUEFOR tempo.", C_BLUE),
                ("Reset View: ", "Click the highlighted bar again (or the slicer eraser icon) to return to the full FY26 archive.", C_GREEN),
            ],
        ),
        # Bottom-Left: Clip 3 — Fort Polk Keypad Map & Weather Impact
        make_gif_clip_button(
            "p8_clip_map_wx",
            (12, 388, 624, 222, 240),
            "demo_keypad_weather.gif",
            "p7_weather_impact",
            "Ctrl+Click to open Page 7: Weather & UAS Impact",
            border_color=C_BORDER,
        ),
        make_howto_caption(
            "p8_txt_map_wx",
            (12, 616, 624, 94, 250),
            "3. FORT POLK MAP & WEATHER CORRELATION (TABS 2 & 7)",
            [
                ("Tab 2 Map: ", "38-block / 312-cell offline satellite grid (A-R & AA-AT); click RED + BLUE hotspot rows to zoom focus.", C_BLUE),
                ("Tab 7 Weather: ", "Offline_Embedded default holds all Mar-Sep 2026 Fort Polk wind/rain with zero internet or credentials.", C_BLUE),
                ("Future 26-11+: ", "Set p_Weather_Source_Mode = Live_OpenMeteo in Edit parameters to pull live archive weather.", C_GREEN),
            ],
        ),
        # Bottom-Right: Clip 4 — Monthly Archive, Publish & Pin to Teams
        make_gif_clip_button(
            "p8_clip_publish",
            (644, 388, 624, 222, 260),
            "demo_publish_teams.gif",
            "p4_fy_trends",
            "Ctrl+Click to open Page 4: FY Rotation Trends",
            border_color=C_BORDER,
        ),
        make_howto_caption(
            "p8_txt_publish",
            (644, 616, 624, 94, 270),
            "4. MONTHLY ARCHIVE, PUBLISH & TEAMS TAB (ONE MASTER FILE)",
            [
                ("Freeze Old Rots: ", "In Transform data, uncheck 'Include in report refresh' on completed rotations so closed Teams never break refresh.", C_BLUE),
                ("Publish Once: ", "Publish to OPS GRP Workspace (overwrite UAS_FY_Master) -> set OAuth2 credentials + Scheduled Refresh.", C_BLUE),
                ("Pin & Transfer: ", "Add a Power BI tab in each new Teams channel; use File -> Save As -> .pbix for DoD SAFE handoff.", C_GREEN),
            ],
        ),
    ]
    write_page("p8_instructions", "8. Instructions & How-To", p8_visuals)


def main():
    clean_old_build()
    build_shell_files()
    build_semantic_model()
    build_report()
    print(f"Successfully rebuilt Tactical Dark Ops Power BI Project (8 pages, 4 real FY26 rotations, Fort Polk weather + animated Tab 8 guides) at: {ROOT}")


if __name__ == "__main__":
    main()


