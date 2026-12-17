// =============================================================================
// UAS FY MASTER — STANDALONE POWER QUERY (M) BACKUP PACK
// Auto-extracted from UAS_FY_Master.SemanticModel/definition/
// Use this only if you ever need to rebuild queries manually in a blank PBIX.
// =============================================================================

// --- SHARED FUNCTIONS & SOURCE TEMPLATES (expressions.tmdl) ---
/// Auto-load every CSV/Excel tracker dropped into PlansEMC -> AVIATION/Archive/Achive Keypad Trackers. Set to No only when testing offline without Army EITaaS access.
expression p_Enable_Archive_Folder = "Yes" meta [IsParameterQuery=true, List={"Yes", "No"}, DefaultValue="Yes", Type="Text", IsParameterQueryRequired=false]
	lineageTag: 9e895b27-c7ae-52db-8cc0-0d2363704b8b

	annotation PBI_NavigationStepName = Navigation

	annotation PBI_ResultType = Text

/// Permanent PlansEMC SharePoint Site URL (STOP at /teams/PlansEMC). Do not change unless the Archive folder moves.
expression p_Archive_Hub_Site_URL = "https://armyeitaas.sharepoint-mil.us/teams/PlansEMC" meta [IsParameterQuery=true, Type="Text", IsParameterQueryRequired=false]
	lineageTag: fbee93dd-91fc-5279-900b-2c3e95009dfe

	annotation PBI_NavigationStepName = Navigation

	annotation PBI_ResultType = Text

/// Live Slot 1 (Primary Active Rotation): Set to Yes after filling in p_Live1_* fields below.
expression p_Live1_Enable = "No" meta [IsParameterQuery=true, List={"No", "Yes"}, DefaultValue="No", Type="Text", IsParameterQueryRequired=false]
	lineageTag: 20f69a52-0225-599f-83f2-dde4967c1a51

	annotation PBI_NavigationStepName = Navigation

	annotation PBI_ResultType = Text

/// Live Slot 1 rotation code (e.g. 27-03).
expression p_Live1_Rotation = "27-03" meta [IsParameterQuery=true, Type="Text", IsParameterQueryRequired=false]
	lineageTag: 3b9b52e6-70de-5a15-ac19-c170cdb71ed8

	annotation PBI_NavigationStepName = Navigation

	annotation PBI_ResultType = Text

/// Live Slot 1 unit / MBCT label shown in slicers and charts (e.g. 1-10 MTN).
expression p_Live1_MBCT = "1-10 MTN" meta [IsParameterQuery=true, Type="Text", IsParameterQueryRequired=false]
	lineageTag: b73562b0-bd59-52c2-ac34-d152a334a43d

	annotation PBI_NavigationStepName = Navigation

	annotation PBI_ResultType = Text

/// Live Slot 1 T-1 calendar date (YYYY-MM-DD). Auto-aligns R-1..R-10, T-1..T-14, and RD-1..RD-8.
expression p_Live1_T1_Date = "2026-11-15" meta [IsParameterQuery=true, Type="Text", IsParameterQueryRequired=false]
	lineageTag: eb8d5fd5-c348-54b7-89d0-ceba19b1f94f

	annotation PBI_NavigationStepName = Navigation

	annotation PBI_ResultType = Text

/// Live Slot 1 Teams SharePoint Site URL — STOP at the Team name (e.g. https://armyeitaas.sharepoint-mil.us/teams/JRTCRTN27-03110MBCT). Do NOT include /Lists/...
expression p_Live1_Site_URL = "" meta [IsParameterQuery=true, Type="Text", IsParameterQueryRequired=false]
	lineageTag: 93e2c44b-0698-5a93-9a29-3fcb0087aac3

	annotation PBI_NavigationStepName = Navigation

	annotation PBI_ResultType = Text

/// Live Slot 1 exact SharePoint List display name inside that Teams channel.
expression p_Live1_List_Name = "Keypad Tracker" meta [IsParameterQuery=true, Type="Text", IsParameterQueryRequired=false]
	lineageTag: cb76341f-3ffd-5cd2-b5da-51e0bda70504

	annotation PBI_NavigationStepName = Navigation

	annotation PBI_ResultType = Text

/// Live Slot 2 (Second Simultaneous Rotation / Overlap): Set to Yes to connect a second live Teams List at the same time.
expression p_Live2_Enable = "No" meta [IsParameterQuery=true, List={"No", "Yes"}, DefaultValue="No", Type="Text", IsParameterQueryRequired=false]
	lineageTag: aa842c4e-4180-58e7-a9fc-403c1b4d3e84

	annotation PBI_NavigationStepName = Navigation

	annotation PBI_ResultType = Text

/// Live Slot 2 rotation code (e.g. 27-04).
expression p_Live2_Rotation = "27-04" meta [IsParameterQuery=true, Type="Text", IsParameterQueryRequired=false]
	lineageTag: 8d267b65-ce85-5dc9-93dc-4a41f3c20cc4

	annotation PBI_NavigationStepName = Navigation

	annotation PBI_ResultType = Text

/// Live Slot 2 unit / MBCT label.
expression p_Live2_MBCT = "2-101 ABN" meta [IsParameterQuery=true, Type="Text", IsParameterQueryRequired=false]
	lineageTag: 40f1115b-f751-5506-8a2c-50650ac3f2cc

	annotation PBI_NavigationStepName = Navigation

	annotation PBI_ResultType = Text

/// Live Slot 2 T-1 calendar date (YYYY-MM-DD).
expression p_Live2_T1_Date = "2026-12-12" meta [IsParameterQuery=true, Type="Text", IsParameterQueryRequired=false]
	lineageTag: 3c6e8350-3174-5071-9e39-5c43294536a8

	annotation PBI_NavigationStepName = Navigation

	annotation PBI_ResultType = Text

/// Live Slot 2 Teams SharePoint Site URL — STOP at the Team name (do NOT include /Lists/...).
expression p_Live2_Site_URL = "" meta [IsParameterQuery=true, Type="Text", IsParameterQueryRequired=false]
	lineageTag: 30b4eb2b-ff34-59f7-b8ff-ed92964fa7e6

	annotation PBI_NavigationStepName = Navigation

	annotation PBI_ResultType = Text

/// Live Slot 2 exact SharePoint List display name.
expression p_Live2_List_Name = "Keypad Tracker" meta [IsParameterQuery=true, Type="Text", IsParameterQueryRequired=false]
	lineageTag: 25c9efac-8f4f-5974-a3db-8a08369cfaa8

	annotation PBI_NavigationStepName = Navigation

	annotation PBI_ResultType = Text

/// Live Slot 3 (Third Simultaneous Rotation / Overlap): Set to Yes to connect a third live Teams List at the same time.
expression p_Live3_Enable = "No" meta [IsParameterQuery=true, List={"No", "Yes"}, DefaultValue="No", Type="Text", IsParameterQueryRequired=false]
	lineageTag: 40e40fa9-1f2b-50f3-8a52-a9680840057b

	annotation PBI_NavigationStepName = Navigation

	annotation PBI_ResultType = Text

/// Live Slot 3 rotation code (e.g. 27-05).
expression p_Live3_Rotation = "27-05" meta [IsParameterQuery=true, Type="Text", IsParameterQueryRequired=false]
	lineageTag: fbf7f15d-a5bd-5ae8-9966-54cbbcd96a4c

	annotation PBI_NavigationStepName = Navigation

	annotation PBI_ResultType = Text

/// Live Slot 3 unit / MBCT label.
expression p_Live3_MBCT = "3-82 ABN" meta [IsParameterQuery=true, Type="Text", IsParameterQueryRequired=false]
	lineageTag: 0f817ae1-259b-5f22-a507-dbc7274b6a92

	annotation PBI_NavigationStepName = Navigation

	annotation PBI_ResultType = Text

/// Live Slot 3 T-1 calendar date (YYYY-MM-DD).
expression p_Live3_T1_Date = "2027-01-15" meta [IsParameterQuery=true, Type="Text", IsParameterQueryRequired=false]
	lineageTag: 426f7657-8803-594e-b303-7075b3310e5d

	annotation PBI_NavigationStepName = Navigation

	annotation PBI_ResultType = Text

/// Live Slot 3 Teams SharePoint Site URL — STOP at the Team name (do NOT include /Lists/...).
expression p_Live3_Site_URL = "" meta [IsParameterQuery=true, Type="Text", IsParameterQueryRequired=false]
	lineageTag: 690f1e27-f412-592b-b679-d91d43567afc

	annotation PBI_NavigationStepName = Navigation

	annotation PBI_ResultType = Text

/// Live Slot 3 exact SharePoint List display name.
expression p_Live3_List_Name = "Keypad Tracker" meta [IsParameterQuery=true, Type="Text", IsParameterQueryRequired=false]
	lineageTag: 7041c3da-ca9e-5bdd-ad28-b532a2d655a4

	annotation PBI_NavigationStepName = Navigation

	annotation PBI_ResultType = Text

/// Fort Polk (31.045N, -93.192W) daily weather mode: Offline_Embedded (instant zero-credential FY26 Mar-Sep baseline) or Live_OpenMeteo (pulls live archive through today for FY27+).
expression p_Weather_Source_Mode = "Offline_Embedded" meta [IsParameterQuery=true, List={"Offline_Embedded", "Live_OpenMeteo"}, DefaultValue="Offline_Embedded", Type="Text", IsParameterQueryRequired=false]
	lineageTag: a2b0a776-a36a-5d59-8ba9-65ed7e4eb9a4

	annotation PBI_NavigationStepName = Navigation

	annotation PBI_ResultType = Text

/// Auto-trims /Lists/..., /SitePages/..., /_layouts/..., sharing prefixes, and query strings down to the clean SharePoint Team Site Root URL.
expression fn_CleanSharePointUrl =
		let
		    fn = (rawUrl as nullable text) as text =>
		        let
		            u0 = Text.Trim(if rawUrl = null then "" else rawUrl),
		            u1 = if Text.Contains(u0, "?") then Text.BeforeDelimiter(u0, "?") else u0,
		            uNoShare =
		                List.Accumulate(
		                    {"/:f:/r/", "/:l:/r/", "/:x:/r/", "/:u:/r/", "/:w:/r/", "/:p:/r/", "/:b:/r/", "/:f:/s/", "/:l:/s/"},
		                    u1,
		                    (acc, tok) => Text.Replace(acc, tok, "/")
		                ),
		            uLower = Text.Lower(uNoShare),
		            CutTokens = {"/lists/", "/sitepages/", "/_layouts/", "/shared documents/", "/shared%20documents/", "/forms/"},
		            CutPositions = List.Select(
		                List.Transform(CutTokens, each Text.PositionOf(uLower, _)),
		                each _ >= 0
		            ),
		            uTrimMid =
		                if List.Count(CutPositions) > 0 then Text.Range(uNoShare, 0, List.Min(CutPositions))
		                else if Text.EndsWith(uLower, "/lists") then Text.Range(uNoShare, 0, Text.Length(uNoShare) - 6)
		                else uNoShare,
		            Clean = Text.TrimEnd(uTrimMid, "/")
		        in
		            Clean
		in
		    fn
	lineageTag: 2e448223-eb03-536f-8c62-ae43ad427b9e

	annotation PBI_NavigationStepName = Navigation

	annotation PBI_ResultType = Function

/// Extracts rotation code (##-## like 27-03) automatically from any archived CSV/Excel filename.
expression fn_ExtractRotationCode =
		let
		    fn = (fileName as nullable text) as text =>
		        let
		            raw = Text.Trim(if fileName = null then "" else fileName),
		            stem = if Text.Contains(raw, ".") then Text.BeforeDelimiter(raw, ".", {0, RelativePosition.FromEnd}) else raw,
		            n = Text.Length(stem),
		            digits = {"0".."9"},
		            Matches =
		                if n < 5 then {}
		                else List.Select(
		                    List.Transform({0..(n - 5)}, each Text.Range(stem, _, 5)),
		                    (w) =>
		                        List.Contains(digits, Text.At(w, 0))
		                        and List.Contains(digits, Text.At(w, 1))
		                        and Text.At(w, 2) = "-"
		                        and List.Contains(digits, Text.At(w, 3))
		                        and List.Contains(digits, Text.At(w, 4))
		                )
		        in
		            if List.Count(Matches) > 0 then Matches{0}
		            else if stem <> "" then Text.Start(stem, 20)
		            else "UNLABELED"
		in
		    fn
	lineageTag: 454625a1-a4cf-54b3-8ac2-bf1c676bfcb4

	annotation PBI_NavigationStepName = Navigation

	annotation PBI_ResultType = Function

/// Extracts optional MBCT unit label from archived CSV/Excel filename (e.g., 27-03_1-10_MTN.csv -> 1-10 MTN).
expression fn_ExtractMbctFromFilename =
		let
		    fn = (fileName as nullable text, rotCode as text) as text =>
		        let
		            raw = Text.Trim(if fileName = null then "" else fileName),
		            stem = if Text.Contains(raw, ".") then Text.BeforeDelimiter(raw, ".", {0, RelativePosition.FromEnd}) else raw,
		            afterRot = if Text.Contains(stem, rotCode) then Text.AfterDelimiter(stem, rotCode) else "",
		            cleaned = Text.Trim(Text.Replace(afterRot, "_", " "), " -"),
		            words = List.Select(
		                Text.Split(cleaned, " "),
		                each _ <> "" and not List.Contains(
		                    {"KEYPAD", "TRACKER", "TRACKERS", "UAS", "SUAS", "REDACTED", "ARCHIVE", "ACHIVE", "FINAL", "EXPORT", "LIST", "CSV", "XLSX", "MISSIONS", "DATA", "ROTATION", "RTN", "JRTC"},
		                    Text.Upper(_)
		                )
		            ),
		            joined = Text.Combine(words, " ")
		        in
		            if joined <> "" then Text.Start(joined, 24) else "Archived RTU"
		in
		    fn
	lineageTag: 270b8aa4-5d12-5c3b-ba14-d4f76355fecb

	annotation PBI_NavigationStepName = Navigation

	annotation PBI_ResultType = Function

/// Expands JSON MultiChoice arrays, single/range/slash/space/concatenated/whole-block keypads, 0->O typos, and Fighter Quads.
expression fn_ExpandKeypads =
		let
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
		    fn
	lineageTag: a722c175-3dea-5cc0-bb32-443b0b337db3

	annotation PBI_NavigationStepName = Navigation

	annotation PBI_ResultType = Function

/// Parses altitude text (including SharePoint Admin choice) into Low (SFC-700), Admin Buffer (701-1299), High (1300-2500), and Above 2500.
expression fn_ParseAltitude =
		let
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
		    fn
	lineageTag: 95a784e1-2160-53ed-afb4-cf8a67ccf1d0

	annotation PBI_NavigationStepName = Navigation

	annotation PBI_ResultType = Function

/// Maps every exact SharePoint Internal Name and Display Name, fixes Excel-mangled unit dates, guards >240h outliers, and tags OPFOR 509th as RED.
expression fn_NormalizeRotationList =
		let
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
		    fn
	lineageTag: 80931318-1f47-59b4-b219-cd2fe49839b3

	annotation PBI_NavigationStepName = Navigation

	annotation PBI_ResultType = Function

/// Embedded FY26 historical baseline for Rotation 26-05 (3-82 ABN, 238 closed missions).
expression SRC_Hist_26_05 =
		let
		    RawCsv = Csv.Document(
		        Binary.FromText("TVNOIFN0YXR1cyxSZXBvcnQgVGltZSxNaXNzaW9uIENsb3NlZCxPQy9UIENhbGxzaWduLENPIC0gQk4sQWlyY3JhZnQgVHlwZSxMYXVuY2ggS2V5cGFkLE1TTiBLZXlwYWQsTVNOIEFsdGl0dWRlLFRvdGFsIEZsaWdodHMsVG90YWwgZmxpZ2h0IG1pbnV0ZXMNCkNsb3NlZCwzLzYvMjAyNiAxMjowMCwzLzcvMjAyNiAxNDowMCxEcmFndXIgMSwsR2hvc3QgWCxHMSwiWyIiRzIiIiwiIk04IiIsIiJNOSIiXSIsMzAwMCwsMTIwDQpDbG9zZWQsMy82LzIwMjYgMTI6MDAsMy82LzIwMjYgMTQ6MDAsQmFuc2hlZSAxLCxSUS0yOEEsRzEsIlsiIkcxIiJdIiw1MDAsLDEyMA0KQ2xvc2VkLDMvNi8yMDI2IDEyOjAwLDMvNi8yMDI2IDE0OjAwLEJhbnNoZWUgMiwsUlEtMjhBLEcxLCJbIiJHMiIiXSIsNTAwLCwxMjANCkNsb3NlZCwzLzYvMjAyNiAxMjowMCwzLzYvMjAyNiAxNDowMCxTcGVjdGVyIDcsLFJRLTI4QSxHMSwiWyIiRzEiIl0iLDUwMCwsMTIwDQpDbG9zZWQsMy85LzIwMjYgMTI6MTksLCJXNjEsIFAwM0IiLCxWSEEsQUYzLCJbIiJBRjMiIl0iLDIwMCwxLDM1DQpDbG9zZWQsMy85LzIwMjYgMTI6MzcsLFk2Nl8gUDAzQiwsUlEtMjhBLEFGMywiWyIiQUYzIiJdIiwzMDAsMiwxODANCkNsb3NlZCwzLzkvMjAyNiAxMjo1MiwzLzkvMjAyNiAxNjo0MyxXNjFfIFAwM0IsLFZIQSxBSzksIlsiIkFLOSIiXSIsMjAwLDEsMjANCkNsb3NlZCwzLzEwLzIwMjYgMTM6MjIsLFk2NkFfUDAzQiwsRlBWIDgsQUs5LCJbIiJBSzkiIl0iLDUwMCw2LDE4MA0KQ2xvc2VkLDMvMTAvMjAyNiAxNDozMSwsTDAyTiwsUlEtMjhBLEFDNCwiWyIiQUM0IiJdIiw1MDAsMSwzMA0KQ2xvc2VkLDMvMTAvMjAyNiAxNzo0MSwsWTExLCxSUS0yOEEsQUYzLCJbIiJBRjMiIl0iLDIwMCwxLDUNCkNsb3NlZCwzLzEwLzIwMjYgMjA6MjAsMy8xMC8yMDI2IDA6MDAsRjMzLCxBUkMtVSxBSzYsIlsiIkFLNiIiXSIsMjAwLDIsMTUwDQpDbG9zZWQsMy8xMC8yMDI2IDIxOjMwLDMvMTAvMjAyNiAyMzowMCxMNzAsLFJRLTI4QSxONywiWyIiTjciIl0iLDIwMCwsOTANCkNsb3NlZCwzLzExLzIwMjYgMTozMiwsQlI3WiwsRlBWIDcsRTEsIlsiIkUxIiIsIiJFMiIiXSIsNTAwLCwNCkNsb3NlZCwzLzExLzIwMjYgODoxMSwsRjMzLCxBUkMtVSxBSzksIlsiIkFMNyIiLCIiQUw0IiJdIiwyNTAsNywxODANCkNsb3NlZCwzLzExLzIwMjYgOToxOCwsUjMwQSwsVmVjdG9yLEFHNSwiWyIiQUciIl0iLDE2NTAsMSw3OA0KQ2xvc2VkLDMvMTEvMjAyNiAxMjoyNSwsR2F0b3IgMS01LCxNYW5uZWQsQTEsIlsiIkoiIiwiIkQiIl0iLDUwMCwsDQpDbG9zZWQsMy8xMS8yMDI2IDEyOjM4LCxSZWRLaWxvLCxESkkgTUFWSUssTzgsIlsiIkkyIiIsIiJPOCIiXSIsNSwyLDQzDQpDbG9zZWQsMy8xMS8yMDI2IDE0OjE4LDMvMTEvMjAyNiAxMzoyMixTM1osLEZQViAxMCxPNiwiWyIiTzYiIl0iLDMwLDEsNg0KQ2xvc2VkLDMvMTIvMjAyNiA5OjE4LDMvMTIvMjAyNiAxMDowMCxTMEEsLEZQViA3LE42LCJbIiJONiwgTzQiIl0iLDQ1MCwxLDcNCkNsb3NlZCwzLzEyLzIwMjYgMjM6MTYsMy8xMi8yMDI2IDA6MDAsUzJCLCxGUFYgNSxBQzEsIlsiIkFDMSIiXSIsNTAwLDEsNA0KQ2xvc2VkLDMvMTEvMjAyNiAxMjoyNSwzLzExLzIwMjYgMTQ6MDAsUjMwQSwsU3RhbGtlcixBRzUsIlsiIkFHIiJdIiwxNjUwLDEsNjgNCkNsb3NlZCwzLzEyLzIwMjYgMjM6NTcsMy8xMi8yMDI2IDEzOjAwLFM0RCwsRlBWIDcsQUg3LCJbIiJBSDciIl0iLDUwMCwxLDUNCkNsb3NlZCwzLzEyLzIwMjYgMTM6MzksMy8xMi8yMDI2IDE0OjAwLFMxQSwsREpJIFBoYW50b20sTzUsIlsiIk81LE82LE84IiJdIiw1LDMsNQ0KQ2xvc2VkLDMvMTIvMjAyNiAxOTowMSwzLzEzLzIwMjYgMTo0OCxCMzFBLCxGUFYgNyxJMSwiWyIiTzEiIiwiIk8zIiIsIiJPMiIiLCIiTzQiIiwiIk81IiIsIiJPNiIiLCIiTzciIiwiIk84IiIsIiJPOSIiLCIiSDEiIiwiIkgyIiIsIiJIMyIiLCIiSDQiIiwiIkg1IiIsIiJINiIiLCIiSDciIiwiIkg4IiIsIiJIOSIiLCIiTjQiIiwiIk41IiIsIiJONiIiLCIiTjciIiwiIk44IiIsIiJOOSIiXSIsNTAwLDUsNDgNCkNsb3NlZCwzLzEzLzIwMjYgMTE6MDAsMy8xMy8yMDI2IDA6MTcsU3BlY3RlciA3LCxESkkgTUFWSUssUDksIlsiIlE3IiIsIiJKMyIiLCIiSzEiIiwiIlA4IiJdIiw1MDAsMSw0MQ0KQ2xvc2VkLDMvMTMvMjAyNiAxMzo0NywsUzFBLCxESkkgUGhhbnRvbSxPNSwiWyIiTzUiIiwiIk82IiIsIiJPOCIiXSIsMjMsMywyMw0KQ2xvc2VkLDMvMTMvMjAyNiAxNTowMywzLzEzLzIwMjYgMjM6MjMsQlIxM0QsLEZQViA3LCJONCwgMDcsSDMsSTEsUDQsSjMiLCJbIiJOIiIsIiJPIiIsIiJIIiIsIiJJIiIsIiJQIiIsIiJKIiJdIiw1MDAsNiwxMDcNCkNsb3NlZCwzLzE2LzIwMjYgODowMCwzLzE2LzIwMjYgMTM6NDQsT1VUS0FTVCA5OSwsTWFubmVkLEExLCJbIiJKOSIiLCIiRDMiIiwiIkszIiIsIiJLNiIiLCIiSzciIiwiIks4IiIsIiJLOSIiLCIiTDQiIiwiIkw3IiIsIiJGMiIiLCIiRTEiIiwiIkUyIiIsIiJFMyIiLCIiRTQiIiwiIkU1IiIsIiJFNiIiLCIiRTciIiwiIkU4IiIsIiJFOSIiXSIsMjAwLDEsMTIwDQpDbG9zZWQsMy8xNC8yMDI2IDk6MTksMy8xNC8yMDI2IDA6MDAsRHJhdWdyIDcsLEdob3N0IFgsTjQsIlsiIk40IiIsIiJONSIiLCIiTjYiIiwiIk43IiIsIiJOOCIiLCIiTjkiIiwiIk80IiIsIiJPNSIiLCIiTzciIiwiIk84IiIsIiJPNiIiLCIiTzkiIiwiIkkxIiIsIiJJMiIiLCIiSDIiIiwiIkg1IiIsIiJIOCIiLCIiSDMiIiwiIkg2IiIsIiJIOSIiLCIiSTciIiwiIkk0IiIsIiJJOCIiLCIiSTYiIiwiIkk5IiIsIiJKNyIiLCIiSjgiIl0iLDMwMDAsMywxODANCkNsb3NlZCwzLzE0LzIwMjYgMTE6NTgsMy8xNC8yMDI2IDE0OjAxLEExNCwsU3RhbGtlcixFOSwiWyIiRTEiIiwiIkUyIiIsIiJFMyIiLCIiRTQiIiwiIkU1IiIsIiJFNiIiLCIiRTciIiwiIkU4IiIsIiJFOSIiXSIsMjAwMCwxLDE1MA0KQ2xvc2VkLDMvMTQvMjAyNiAxMjo1NywzLzE0LzIwMjYgMTM6MTIsU09QLCxTa3kgUmFpZGVyLEUzLCJbIiJFMyIiXSIsMzUwLDIsMTEwDQpDbG9zZWQsMy8xNC8yMDI2IDEzOjAyLDMvMTQvMjAyNiAxMjo1MyxPVVRMQVcgMTYsLE1RTSAxNzBFLEExLCJbIiJBMSIiXSIsNDAwMCwxLDcyDQpDbG9zZWQsMy8xNC8yMDI2IDE0OjA0LDMvMTQvMjAyNiAxNzowMCwiU3BlY3RyZSA3LCBCYW5zaGVlIDciLCxGUFYgMTAsRzMsIlsiIkczIiJdIiw1MDAsMyw0NQ0KQ2xvc2VkLDMvMTQvMjAyNiAxNDoyMSwzLzE0LzIwMjYgMTQ6MjAsSzAyLCxSUS0yOEEsQTEsIlsiIkExIiJdIiwxMDAsMSw1DQpDbG9zZWQsMy8xNC8yMDI2IDE2OjUwLCxCUjcwLCxGUFYgNyxPNCwiWyIiSTEiIiwiIkkyIiIsIiJJMyIiLCIiSTQiIiwiIkk1IiIsIiJJNiIiLCIiSTciIiwiIkk4IiIsIiJJOSIiXSIsNTAwLDAsMA0KQ2xvc2VkLDMvMTQvMjAyNiAxNjo1MCwsQlIzOEEsLEZQViA3LE80LCJbIiJOMSIiLCIiTjIiIiwiIk4zIiIsIiJONSIiLCIiTjQiIiwiIk42IiIsIiJONyIiLCIiTjgiIiwiIk45IiIsIiJPMSIiLCIiTzIiIiwiIk8zIiIsIiJPNCIiLCIiTzUiIiwiIk82IiIsIiJPNyIiLCIiTzgiIiwiIk85IiJdIiw1MDAsMCwwDQpDbG9zZWQsMy8xNS8yMDI2IDE0OjAzLCxCYW5zaGVlIDcsLEZQViA1LEUyLCJbIiJFMiIiLCIiRTUiIiwiIkU2IiIsIiJFOCIiLCIiRTkiIl0iLDUwMCwzLDkwDQpDbG9zZWQsMy8xNS8yMDI2IDE2OjE3LCxCVVJST1cgNjgsLEZQViA1LEg2LCJbIiJINiIiXSIsMTUwLDEsNQ0KQ2xvc2VkLDMvMTUvMjAyNiAyMDowOSwzLzE1LzIwMjYgMjI6NTcsU0MyLCxGUFYgNSxBRDMsIlsiIkFEMyIiXSIsNTAwLDEsNQ0KQ2xvc2VkLDMvMTYvMjAyNiA0OjEwLDMvMTYvMjAyNiA0OjUwLEsyMCwsUlEtMjhBLEozLCJbIiJKNiIiXSIsMzAwLDEsNTANCkNsb3NlZCwzLzE2LzIwMjYgNjoyMywsWTIyLCxSUS0yOEEsSzUsIlsiIks1IiJdIiwxMDAsLA0KQ2xvc2VkLDMvMTYvMjAyNiA3OjM5LDMvMTYvMjAyNiA4OjEzLEsyMCwsUlEtMjhBLEozLCJbIiJKNiIiXSIsMzAwLCwNCkNsb3NlZCwzLzE2LzIwMjYgNzo1NSwsSzY2QSwsUlEtMjhBLEo1LCJbIiJKNSIiXSIsMzAwLCwNCkNsb3NlZCwzLzE2LzIwMjYgOTozNSwzLzE2LzIwMjYgOToxMCxZMjIsLFJRLTI4QSxLMiwiWyIiSzEiIl0iLDE1MCwxLDI1DQpDbG9zZWQsMy8xNi8yMDI2IDExOjQxLCxCb29tc3RpY2sgNDUsMi01MDgsUlEtMjhBLEogOCwiWyIiSjgiIl0iLDMwMCwsDQpDbG9zZWQsMy8xNi8yMDI2IDEyOjE2LDMvMTYvMjAyNiAxMToxMCxLMzMsLFJRLTI4QSxKNSwiWyIiSjUiIl0iLDI1MCwxLDENCkNsb3NlZCwzLzE3LzIwMjYgODowMCwsT1VUS0FTVCA5OSwsTWFubmVkLEUxLCJbIiJFMSIiLCIiRTIiIiwiIkU0IiIsIiJFNSIiLCIiRTgiIiwiIkU5IiIsIiJLNiIiLCIiSzgiIiwiIks5IiIsIiJFNiIiLCIiRTciIl0iLDMwMCwsDQpDbG9zZWQsMy8xNi8yMDI2IDIwOjAwLCxPVVRLQVNUIDEsLE1hbm5lZCxFMSwiWyIiRTEiIiwiIkUyIiIsIiJFNCIiLCIiRTUiIiwiIkU2IiIsIiJFNyIiLCIiRTgiIiwiIkU5IiIsIiJLNiIiLCIiSzciIiwiIks4IiIsIiJLOSIiXSIsMzAwLCwNCkNsb3NlZCwzLzE2LzIwMjYgMTM6MzgsLERyYXVnciA3LEhIQyAxNTA5LEdob3N0IFgsSDYsIlsiIkg2IiIsIiJJNCIiLCIiSTUiIiwiIkk2IiIsIiJJNyIiLCIiSTgiIiwiIkk5IiIsIiJKNyIiLCIiSjgiIiwiIko0IiJdIiwzMDAwLDEsMjANCkNsb3NlZCwzLzE2LzIwMjYgMTI6NDQsLFNQZWN0ZXIgNyxISEMgNTA5LFRTVE9STSxQNywiWyIiSjIiIiwiIkozIiIsIiJwNyIiLCIiUDgiIl0iLDUwMCw1LDI1DQpDbG9zZWQsMy8xNi8yMDI2IDE1OjU5LDMvMTYvMjAyNiAxNzo1MixEcmF1Z3IgNyw1MDksR2hvc3QgWCxINiwiWyIiTjciIiwiIk44IiIsIiJOOSIiLCIiSDEiIiwiIkgyIiIsIiJIMyIiLCIiSDQiIiwiIkg1IiIsIiJINiIiLCIiSTQiIiwiIkk1IiIsIiJJNiIiLCIiSTciIiwiIkk4IiIsIiJKNyIiLCIiSTkiIiwiIkQyIiIsIiJKOCIiLCIiRDEiIl0iLDMwMDAsNCwxMjANCkNsb3NlZCwzLzE2LzIwMjYgMTY6MjMsMy8xNi8yMDI2IDE3OjUxLEJhbnNoZWUgNyw1MDksREpJIE1BVklLLE42LCJbIiJONiIiLCIiTjkiIiwiIk80IiIsIiJPNyIiXSIsNTAwLDQsMTExDQpDbG9zZWQsMy8xOS8yMDI2IDEzOjIwLCxEaWFtb25kQmFjazA2LDEtNSBBVk4sTWFubmVkLFA2LCJbIiJQOSIiLCIiSjMiIl0iLDUwMCwsDQpDbG9zZWQsMy8xNi8yMDI2IDE3OjE0LDMvMTYvMjAyNiAyMDoxMyxDNjZBLFNDVHMgMS01MDUgUElSLFJRLTI4QSxPNiwiWyIiTzYiIiwiIk85IiIsIiJPMyIiXSIsMzAwLDEsMjANCkNsb3NlZCwzLzE2LzIwMjYgMTc6NTMsLEsyMiwsUlEtMjhBLEo1LCJbIiJKNSIiXSIsMzAwLDAsMA0KQ2xvc2VkLDMvMTYvMjAyNiAxODo0MSwzLzE2LzIwMjYgMTk6MTEsQm9vbXN0aWNrNDUsMTUwOXRoLFJRLTI4QSxKOSwiWyIiSzciIiwiIks4IiIsIiJEMyIiLCIiRTEiIiwiIkUyIiJdIiwzMDAsMSwzMA0KQ2xvc2VkLDMvMTYvMjAyNiAyMDoxNSwzLzE3LzIwMjYgODozMSxSODhELCxWZWN0b3IsSjIsIlsiIkoyIiIsIiJKMyIiLCIiUDQiIiwiIlA1IiIsIiJQNiIiLCIiUDciIiwiIlA4IiIsIiJQOSIiLCIiTzYiIiwiIk85IiIsIiJKNSIiLCIiSjYiIiwiIko3IiIsIiJKOCIiLCIiSjkiIiwiIkQxIiIsIiJEMiIiLCIiRDMiIiwiIkQ0IiIsIiJENSIiLCIiRDYiIl0iLDIwMDAsNyw3ODANCkNsb3NlZCwzLzE2LzIwMjYgMjA6NDUsLEs2NkMsMS01MDggUElSLFJRLTI4QSxKNSwiWyIiSjUiIl0iLDIwMCwxLDMwDQpDbG9zZWQsMy8xNi8yMDI2IDIxOjAwLDMvMTYvMjAyNiAyMTozNyxCb29tc3RpY2s0NSwsUlEtMjhBLEo5LCJbIiJKOSIiLCIiRDMiIiwiIks3IiJdIiwzMDAsMSwzNw0KQ2xvc2VkLDMvMTcvMjAyNiAxOjQwLDMvMTcvMjAyNiAyOjE2LEJvb21zdGlja3M0NSwyNTA4LFJRLTI4QSxKOSwiWyIiSzciIiwiIkQzIiJdIiwzMDAsMSwzNg0KQ2xvc2VkLDMvMTcvMjAyNiAyOjQ2LCxZNjYsSEhDIDItNTA1LFJRLTI4QSxQNiwiWyIiUDkiIiwiIlE0IiIsIiJRNyIiXSIsMzAwLCwNCkNsb3NlZCwzLzE3LzIwMjYgNDowMCwzLzE3LzIwMjYgNjowOCxPVVRMQVcxNiwxNTA5dGgsTVFNIDE3MEUsTFJTLCJbIiJGaWdodGVyIFF1YWQgTkUiIiwiIkZpZ2h0ZXIgUXVhZCBOVyIiLCIiRmlnaHRlciBRdWFkIFNFIiIsIiJGaWdodGVyIFF1YWQgU1ciIl0iLDQwMDAsLA0KQ2xvc2VkLDMvMTcvMjAyNiA4OjUyLDMvMTcvMjAyNiAyMzo1OSxCb29tc3RpY2s0NSwyLTUwOCxSUS0yOEEsSjksIlsiIks3LEQzIiJdIiwzMDAsMyw2DQpDbG9zZWQsMy8xNy8yMDI2IDk6NTIsMy8xNy8yMDI2IDQ6MTgsRHJhdWdyIDcsNTA5LEdob3N0IFgsTjUsIlsiIk40IiIsIiJONSIiLCIiTjYiIiwiIk43IiIsIiJOOCIiLCIiTjkiIiwiIk80IiIsIiJPNSIiLCIiTzciIiwiIk84IiIsIiJPNiIiLCIiTzkiIiwiIlAxIiIsIiJQMiIiLCIiUDMiIiwiIlA0IiIsIiJQNSIiLCIiUDYiIiwiIlA3IiIsIiJQOCIiLCIiUDkiIl0iLDI4MDAsMSwxMjANCkNsb3NlZCwzLzE3LzIwMjYgOTowMCwzLzE3LzIwMjYgMjM6MzgsUjg4RCwsU3RhbGtlcixKMywiWyIiSjIiIiwiIkozIiIsIiJKNSIiLCIiSjYiIiwiIko3IiIsIiJKOCIiLCIiSjkiIiwiIlAxIiIsIiJQMiIiLCIiUDMiIiwiIlA0IiIsIiJQNSIiLCIiUDYiIiwiIlA3IiIsIiJQOCIiLCIiUDkiIiwiIlE0IiIsIiJRNSIiLCIiUTYiIiwiIlE3IiIsIiJROCIiLCIiUTkiIl0iLDMwMDAsLA0KQ2xvc2VkLDMvMTcvMjAyNiA5OjMwLCxTcGVjdGVyIDcsNTA5LERKSSBNQVZJSyxPNCwiWyIiTzQiIiwiIk81IiJdIiw1MDAsMSwxMA0KQ2xvc2VkLDMvMTcvMjAyNiAxMDoxNywzLzE3LzIwMjYgMjM6NTksSDIyLCxUZWFsIDMvQmxhY2sgV2lkb3csUDcsIlsiIlA3IiIsIiJQOCIiXSIsNTAwLDEsNDUNCkNsb3NlZCwzLzE3LzIwMjYgMTE6NDYsLEMzMiwsUlEtMjhBLEk1LCJbIiJJNSIiXSIsMzAwLDEsMjANCkNsb3NlZCwzLzE3LzIwMjYgMTM6MTIsMy8xNy8yMDI2IDE3OjE0LEM0MSwsUlEtMjhBLFA4LCJbIiJQNCIiLCIiUDUiIiwiIlA3IiIsIiJQOCIiXSIsMzUwLDUsMzAwDQpDbG9zZWQsMy8xNy8yMDI2IDE0OjEyLDMvMTcvMjAyNiAxMzo0MCxQYXRoZmluZGVyIDE2UiwsREpJIE1BVklLLEo2LCJbIiJKNiIiXSIsMjAwLDEsMzQNCkNsb3NlZCwzLzE3LzIwMjYgMTQ6MDAsMy8xNy8yMDI2IDE2OjM1LFNQRUNURVIgNywsVFNUT1JNLHA3LCJbIiJQNCxQNSxQOCIiXSIsNTAwLDQsMzANCkNsb3NlZCwzLzE3LzIwMjYgMTQ6NDMsMy8xNy8yMDI2IDE0OjUzLE9VVEtBU1QgOTksLE1hbm5lZCxLNiwiWyIiSzYiIiwiIks3IiIsIiJLOCIiLCIiSzkiIiwiIkUxIiIsIiJFMiIiLCIiRTMiIiwiIkU0IiIsIiJFNSIiLCIiRTYiIiwiIkU3IiIsIiJFOCIiLCIiRTkiIl0iLDUwMCwsDQpDbG9zZWQsMy8xNy8yMDI2IDE0OjU1LDMvMTcvMjAyNiAxNjoyMCxBMTMsMy04MiBNRlJDLFN0YWxrZXIsSjMsIlsiIkoyIiIsIiJKMyIiLCIiSjUiIiwiIko2IiIsIiJKNyIiLCIiSjgiIiwiIko5IiIsIiJQMSIiLCIiUDIiIiwiIlAzIiIsIiJQNCIiLCIiUDUiIiwiIlA2IiIsIiJQNyIiLCIiUDgiIiwiIlA5IiIsIiJPNCIiLCIiTzUiIiwiIk82IiIsIiJPNyIiLCIiTzgiIiwiIk85IiJdIiwzMDAwLDIsMTY4DQpDbG9zZWQsMy8xNy8yMDI2IDE0OjU3LDMvMTcvMjAyNiAxNjo0MyxCcm9vbXN0aWNrIDQ1LDItNTA4LFJRLTI4QSxKOSwiWyIiSzciIiwiIkQzIiJdIiw0MDAsMSwyMA0KQ2xvc2VkLDMvMTcvMjAyNiAxNDo1MCwsQTMyLCxSUS0yOEEsUDgsIlsiIlA4IiJdIiwzMDAsMSwyMA0KQ2xvc2VkLDMvMTcvMjAyNiAxNTozNywzLzE4LzIwMjYgMTA6MjIsWTY2QywsUlEtMjhBLFA0LCJbIiJQNCIiXSIsNTAwLDE1LDQyMA0KQ2xvc2VkLDMvMTcvMjAyNiAxNjo0OSwzLzE3LzIwMjYgMTc6MTQsQzIyQiwsUlEtMjhBLFA1LCJbIiJQNCIiLCIiUDUiIl0iLDUwMCwxLDMwDQpDbG9zZWQsMy8xNy8yMDI2IDE3OjA3LDMvMTcvMjAyNiAxNzozNyxCb29tc3RpY2s0NSwsUlEtMjhBLEo5LCJbIiJKOSIiLCIiSjYiIiwiIks0IiJdIiw0MDAsMSwzMQ0KQ2xvc2VkLDMvMTcvMjAyNiAxNzozNiwzLzE3LzIwMjYgMTg6MTUsQzIyQiwsUlEtMjhBLFA1LCJbIiJQNSIiLCIiUDQiIl0iLDUwMCwyLDQ1DQpDbG9zZWQsMy8xNy8yMDI2IDE3OjQ5LDMvMTgvMjAyNiAxNjo0OSxDNDJBLCxSUS0yOEEsUDQsIlsiIlA0IiIsIiJQNSIiLCIiUDciIl0iLDUwMCw0OCwiMSw0NDAiDQpDbG9zZWQsMy8xNy8yMDI2IDE4OjAxLDMvMTcvMjAyNiAxODoxOCxLNDJBLEhIQy0xNTA5dGgsUlEtMjhBLEo1LCJbIiJKNSIiLCIiSjYiIl0iLDUwMCwxLDE3DQpDbG9zZWQsMy8xNy8yMDI2IDE5OjI0LCxDMjNCLDEtNTA1IEIgY29tcGFueSxSUS0yOEEsUDUsIlsiIlA0IiIsIiJQNSIiXSIsNTAwLDMsNDUNCkNsb3NlZCwzLzE3LzIwMjYgMTk6MjksMy8xNy8yMDI2IDE5OjQ4LEsyNEEsLFJRLTI4QSxKNiwiWyIiSjYiIl0iLDUwMCwxLDE4DQpDbG9zZWQsMy8xNy8yMDI2IDIwOjM2LCxCb29tc3RpY2s0NSwsUlEtMjhBLEo5LCJbIiJKNiIiLCIiSzQiIl0iLDQwMCwxLDMwDQpDbG9zZWQsMy8xNy8yMDI2IDIwOjQ1LCxBMTIgJiBBMTMsMy04MiBNRlJDLFZlY3RvcixKMywiWyIiRTEiIiwiIkUyIiIsIiJFMyIiLCIiRTQiIiwiIkU1IiIsIiJFNiIiLCIiRTciIiwiIkU4IiIsIiJFOSIiLCIiRDEiIiwiIkQyIiIsIiJEMyIiLCIiRDQiIiwiIkQ1IiIsIiJENiIiLCIiRDciIiwiIkQ4IiIsIiJEOSIiLCIiSjEiIiwiIkoyIiIsIiJKMyIiLCIiSjQiIiwiIko1IiIsIiJKNiIiLCIiSjciIiwiIko4IiIsIiJKOSIiLCIiUDEiIiwiIlAyIiIsIiJQMyIiLCIiUDQiIiwiIlA1IiIsIiJQNiIiLCIiUDciIiwiIlA4IiIsIiJQOSIiXSIsMjAwMCw0LDQ0MA0KQ2xvc2VkLDMvMTcvMjAyNiAyMjowMCwzLzE3LzIwMjYgMjE6MjAsWTEwLEEyLTUwNSxSUS0yOEEsUDMsIlsiIlAzIiIsIiJQNSIiLCIiUDYiIl0iLDMwMCwyLDQwDQpDbG9zZWQsMy8xOC8yMDI2IDA6MTMsLEMyMkIsLFJRLTI4QSxQNCwiWyIiUDQiIiwiIlA1IiJdIiw1MDAsMTIsDQpDbG9zZWQsMy8xOC8yMDI2IDg6MDAsMy8xOC8yMDI2IDE0OjI1LE9VVEtBU1QgOTksMS01IEFWTixNYW5uZWQsQTIsIlsiIko3IiIsIiJEMiIiLCIiRDMiIiwiIkUxIiJdIiwzMDAsLA0KQ2xvc2VkLDMvMTgvMjAyNiA3OjIzLDMvMTgvMjAyNiA4OjM0LEsxMUEsQSBDbyAxLTUwOCBQSVIsUlEtMjhBLEo2LCJbIiJKNTg5IiJdIiwzMDAsMiw0NQ0KQ2xvc2VkLDMvMTgvMjAyNiA4OjM1LCxEcmF1Z3IgNyw1MDksR2hvc3QgWCxPNCwiWyIiTzQiIiwiIk81IiIsIiJPNiIiLCIiTzciIiwiIk84IiIsIiJPOSIiLCIiUDQiIiwiIlA1IiIsIiJQNiIiLCIiSjIiIiwiIkozIiIsIiJQNyIiXSIsMzAwMCwzLDMwMA0KQ2xvc2VkLDMvMTgvMjAyNiA4OjQzLDMvMTgvMjAyNiAxNzozOCxTcGVjdGVyIDcsNTA5LFRTVE9STSxKOSwiWyIiSjUiIiwiIko2IiIsIiJKOCIiLCIiSjkiIiwiIkoyIiIsIiJLNCIiLCIiSzciIiwiIkozIiJdIiw1MDAsNCwxMjANCkNsb3NlZCwzLzE4LzIwMjYgMTQ6MDAsMy8xOC8yMDI2IDEzOjM3LEsyLCxSUS0yOEEsSjMsIlsiIkozIiJdIiwyMDAsLA0KQ2xvc2VkLDMvMTgvMjAyNiA5OjQwLDMvMTgvMjAyNiAxMjowNSxCb29tc3RpY2s0NSwsUlEtMjhBLEo5LCJbIiJKNixLNCIiXSIsNDUwLDEsNDANCkNsb3NlZCwzLzE4LzIwMjYgMjI6MjgsMy8xOS8yMDI2IDk6MzYsWTY2QiwsUlEtMjhBLFA0LCJbIiJQNCIiLCIiUDciIiwiIlA1IiJdIiw1MDAsMTMsNTE1DQpDbG9zZWQsMy8xOC8yMDI2IDEwOjMwLDMvMTgvMjAyNiAxMzoyMCxDMjFBLCxSUS0yOEEsUDQsIlsiIlA0IiIsIiJQNSIiXSIsNTAwLDIsNDANCkNsb3NlZCwzLzE4LzIwMjYgMTI6MDAsMy8xOC8yMDI2IDEyOjE1LEMzMkEsVEYxLFJRLTI4QSxQNSwiWyIiUDUiIl0iLDMwMCw0LDE0DQpDbG9zZWQsMy8xOC8yMDI2IDEyOjQ1LDMvMTgvMjAyNiAxNDoxMSxDMzFBLCxSUS0yOEEsUDcsIlsiIlA0IiIsIiJQNSIiXSIsMjAwLDIsODUNCkNsb3NlZCwzLzE4LzIwMjYgMTQ6MzMsLEE4MCwxMC1KYW4sTWFubmVkLEwxLCJbIiJLMSIiLCIiSzIiIiwiIkszIiIsIiJLNSIiLCIiSzYiIiwiIks3IiIsIiJLOCIiLCIiSzkiIiwiIkw3IiIsIiJGMSIiLCIiRjQiIiwiIlE0IiIsIiJRNSIiLCIiUTciIiwiIlE4IiIsIiJROSIiLCIiUDgiIiwiIlA5IiIsIiJMMSIiLCIiTDQiIiwiIkUzIiIsIiJFNiIiXSIsNTAwLCwNCkNsb3NlZCwzLzE4LzIwMjYgMTQ6MzAsMy8xOC8yMDI2IDE3OjAxLFMyWiwsREpJIFBoYW50b20sQUk0LCJbIiJBSDYiIiwiIkFINyIiLCIiQUg4IiIsIiJBSDkiIiwiIkFJNCIiLCIiQUk3IiJdIiw0MDAsMyw0NQ0KQ2xvc2VkLDMvMTgvMjAyNiAxNDoyNiwzLzE4LzIwMjYgMTU6MTIsSzIsLFJRLTI4QSxKNiwiWyIiSjYiIl0iLDEwMCwxLDMwDQpDbG9zZWQsMy8xOC8yMDI2IDE2OjIxLCxHaG9zdCAyLDUwOSxESkkgTUFWSUssSzEsIlsiIksxIiIsIiJRNyIiXSIsMzAwLCwNCkNsb3NlZCwzLzE4LzIwMjYgMjM6MDAsLEJVUk8zOEEsLEZQViA3LEsyLCJbIiJLMSIiLCIiSzIiIiwiIkszIiIsIiJLNCIiLCIiSzUiIiwiIks2IiIsIiJLNyIiLCIiSzgiIiwiIks5IiJdIiw1MDAsMSwxMA0KQ2xvc2VkLDMvMTgvMjAyNiAxNjo1MCwzLzE5LzIwMjYgMTY6NDIsQzQxQSxSUTI4QSxSUS0yOEEsUDQsIlsiIlA0IiIsIiJQNSIiLCIiUDciIl0iLDUwMCw3OCwiMSw2NTAiDQpDbG9zZWQsMy8xOC8yMDI2IDE3OjA1LCxDMzFBLCxSUS0yOEEsUDcsIlsiIlA3IiIsIiJQNCIiLCIiUDUiIl0iLDUwMCwyLDI1DQpDbG9zZWQsMy8xOC8yMDI2IDE4OjA2LDMvMTkvMjAyNiA2OjAwLFMyQiwsUlEtMjhBLEFINiwiWyIiQUg2IiIsIiJBSTQiIl0iLDUwMCwsDQpDbG9zZWQsMy8xOC8yMDI2IDE4OjEyLCxZMTEsQSBjbyAyLTUwNSxSUS0yOEEsUDMsIlsiIlAzIiJdIiwyMDAsMSwxMA0KQ2xvc2VkLDMvMTgvMjAyNiAyMDowMCwsRGVtb24sSCBDb21wYW55LFJRLTI4QSxQNywiWyIiUDciIiwiIlA4IiJdIiw1MDAsMiw2MA0KQ2xvc2VkLDMvMTgvMjAyNiAyMDowMCwsVzYxQSwsUlEtMjhBLFA4LCJbIiJQOCIiXSIsMTUwLDEsMzMwDQpDbG9zZWQsMy8xOC8yMDI2IDIwOjAwLCxCVVJPNkIsLFJRLTI4QSxNOSwiWyIiTTkiIl0iLDUwMCwsDQpDbG9zZWQsMy8xOC8yMDI2IDE5OjQ1LCxSODhELE1hci04MixWZWN0b3IsSjMsIlsiIkozIiIsIiJKMiIiLCIiSjUiIiwiIko2IiIsIiJKNyIiLCIiSjgiIiwiIko5IiIsIiJQMSIiLCIiUDIiIiwiIlAzIiIsIiJQNCIiLCIiUDUiIiwiIlA2IiIsIiJQNyIiLCIiUDgiIiwiIlA5IiIsIiJPNCIiLCIiTzUiIiwiIk82IiIsIiJPNyIiLCIiTzgiIiwiIk85IiIsIiJDMSIiLCIiQzIiIiwiIkMzIiIsIiJDNCIiLCIiQzUiIiwiIkM2IiIsIiJDNyIiLCIiQzgiIiwiIkM5IiIsIiJEMSIiLCIiRDIiIiwiIkQzIiIsIiJENCIiLCIiRDUiIiwiIkQ2IiIsIiJENyIiLCIiRDgiIiwiIkQ5IiIsIiJPMSIiLCIiTzIiIiwiIk8zIiIsIiJJMSIiLCIiSTQiIiwiIkk3IiIsIiJJOCIiLCIiSTkiIl0iLDIwMDAsNSw0MjANCkNsb3NlZCwzLzE4LzIwMjYgMjA6NDIsLEs0MkIsLFJRLTI4QSxKNSwiWyIiSjYiIiwiIko3IiIsIiJKOCIiLCIiSjkiIl0iLDUwMCwyLDQ1DQpDbG9zZWQsMy8xOC8yMDI2IDIwOjQzLCxDMjJBLCxSUS0yOEEsUDQsIlsiIlA0IiIsIiJQNSIiXSIsNTAwLDEsMjMNCkNsb3NlZCwzLzE4LzIwMjYgMjA6NTAsLEMyMEEsMS01MDUsUlEtMjhBLFA1LCJbIiJQNSIiLCIiUDQiIl0iLDMwMCwyLDU5DQpDbG9zZWQsMy8xOC8yMDI2IDIxOjM3LCxCb29tc3RpY2s0NSwyLTUwOCxSUS0yOEEsSjksIlsiIks3IiIsIiJEMyIiXSIsNTAwLDMsNzANCkNsb3NlZCwzLzE4LzIwMjYgMjI6MzksLEs0MkIsLFJRLTI4QSxKNSwiWyIiSjYiIiwiIko3IiIsIiJKOCIiLCIiSjkiIl0iLDUwMCwxLDE1DQpDbG9zZWQsMy8xOC8yMDI2IDIyOjUzLDMvMTkvMjAyNiA3OjQ3LFkxMEEsMi01MDUsUlEtMjhBLFAzLCJbIiJQMiIiXSIsMzAwLDIsMjINCkNsb3NlZCwzLzE4LzIwMjYgMjM6MTIsLEw3MywsUlEtMjhBLFA5LCJbIiJQNiIiXSIsNTAwLDIsNDUNCkNsb3NlZCwzLzE5LzIwMjYgNzo1NCwsRHJhdWdyIDcsNTA5LEdob3N0IFgsTjUsIlsiIk81IiIsIiJPNiIiLCIiTzgiIiwiIk85IiIsIiJQMSIiLCIiUDIiIiwiIlAzIiIsIiJQNCIiLCIiUDUiIiwiIlA2IiIsIiJQNyIiLCIiUDgiIiwiIlA5IiIsIiJRNCIiLCIiUTciIiwiIkoyIiIsIiJKMyIiLCIiSjUiIiwiIko2IiIsIiJPNCIiLCIiTzciIiwiIk42IiIsIiJOOSIiLCIiTjgiIl0iLDMwMDAsOSwzNjANCkNsb3NlZCwzLzE5LzIwMjYgMTU6MDAsMy8xOS8yMDI2IDE5OjA0LFNwZWN0ZXIgNyw1MDksVFNUT1JNLFA3LCJbIiJQNCIiLCIiUDUiIiwiIlA3IiIsIiJQOCIiXSIsNTAwLDQsMTMwDQpDbG9zZWQsMy8xOS8yMDI2IDE1OjAwLCxCYW5zaGVlIDcsNTA5LERKSSBNQVZJSyxQOCwiWyIiUDUiIiwiIlA3IiIsIiJQOCIiXSIsNTAwLCwNCkNsb3NlZCwzLzE5LzIwMjYgNzowOSwzLzE5LzIwMjYgMTI6MDAsQzIzQiwsUlEtMjhBLFA0LCJbIiJQNCIiLCIiUDUiIiwiIlA2IiIsIiJQNyIiLCIiUDgiIl0iLDUwMCwzLDYwDQpDbG9zZWQsMy8xOS8yMDI2IDk6NDAsLFk2NkMsLFJRLTI4QSxQNCwiWyIiUDUsUDciIl0iLDUwMCwyNSwzOTANCkNsb3NlZCwzLzE5LzIwMjYgOTo1NCwzLzE5LzIwMjYgMTA6MjIsQzEwQSwsUlEtMjhBLFA1LCJbIiJQNSIiXSIsMzAwLDIsNDUNCkNsb3NlZCwzLzE5LzIwMjYgMTA6NTYsMy8xOS8yMDI2IDk6NTcsQTNBLCxESkkgUGhhbnRvbSxFMywiWyIiRTciIl0iLDIwMCwxLDIwDQpDbG9zZWQsMy8xOS8yMDI2IDExOjIxLCxZMTBCLEFjby8yUCxSUS0yOEEsUDMsIlsiIlAyIiJdIiwzMDAsMSwyMA0KQ2xvc2VkLDMvMTkvMjAyNiAxMToyNiwsWTEwQixBY28vMlAsUlEtMjhBLFAzLCJbIiJQNSIiLCIiUDYiIl0iLDMwMCwxLDIwDQpDbG9zZWQsMy8xOS8yMDI2IDEwOjUxLDMvMTkvMjAyNiAxMTo0NixMNzMsLDIyOEEsUTcsIlsiIlA5IiJdIiwzMDAsMiw0NQ0KQ2xvc2VkLDMvMTkvMjAyNiAyMzo1NywzLzE5LzIwMjYgMTI6NTYsU085LCxESkkgUGhhbnRvbSxBRTEsIlsiIkFFMiwgQUQzIiJdIiw0MDAsMyw1NQ0KQ2xvc2VkLDMvMTkvMjAyNiAxMjo0NSwsUzFQLCxTS1kgUkFJREVSLFA1LCJbIiJQMSIiLCIiUDIiIiwiIlAzIiIsIiJQNCIiLCIiUDUiIl0iLDUwMCw0LDQ1DQpDbG9zZWQsMy8xOS8yMDI2IDEzOjAwLCxERU1PTiwsVGVhbCAzL0JsYWNrIFdpZG93LFA3LCJbIiJQOCIiXSIsNTAwLDIsOTANCkNsb3NlZCwzLzE5LzIwMjYgMTQ6MzAsLE1PSk80MiAoTEFBTkcpLCxVSDYwLEFSOSwiWyIiQVI4IiIsIiJBUjciIiwiIkFNMSIiLCIiQU0yIiIsIiJBUTMiIiwiIkFRMiIiLCIiQUw3IiIsIiJBTDYiIiwiIkFMNSIiLCIiQUw0IiIsIiJBSzkiIiwiIkFLNiIiLCIiQUszIiIsIiJBSzIiIiwiIkFQOCIiLCIiQVA5IiJdIiw1MDAsLA0KQ2xvc2VkLDMvMTkvMjAyNiAxNDoxMCwzLzE5LzIwMjYgMTY6MDEsSzY0QSwsUlEtMjhBLEsxLCJbIiJLMSIiXSIsNDAwLDEsMTUNCkNsb3NlZCwzLzE5LzIwMjYgMTQ6MTAsMy8xOS8yMDI2IDE1OjA4LERFTU9OMTFSLCxSUS0yOEEsTzgsIlsiIk85IiJdIiw0MDAsMSw0Ng0KQ2xvc2VkLDMvMTkvMjAyNiAxNDoyMSwsSzExQSxBIENPIDEtNTA4IFBJUixSUS0yOEEsSjYsIlsiIko1IiIsIiJKOCIiLCIiSjkiIl0iLDMwMCwsDQpDbG9zZWQsMy8xOS8yMDI2IDE1OjQ1LCxEcmF1Z3IgMiw1MDksQXJjaGVyLEczLCJbIiJIMSIiLCIiSDQiIiwiIkg1IiIsIiJJNyIiLCIiSTgiIiwiIkg2IiIsIiJJNCIiLCIiSDIiIiwiIkgzIiIsIiJONCIiLCIiTjUiIiwiIk42IiIsIiJONyIiLCIiTjgiIiwiIk45IiIsIiJPNyIiLCIiTzgiIl0iLDI1MDAsNSwzMzANCkNsb3NlZCwzLzE5LzIwMjYgMTY6MjAsMy8xOS8yMDI2IDE1OjIzLEs0MkEsLFJRLTI4QSxKNSwiWyIiSjUiIl0iLDUwMCwxLDQwDQpDbG9zZWQsMy8xOS8yMDI2IDE2OjMxLCxLMzBBLCxSUS0yOEEsSzQsIlsiIks0LEo2LEo5IiJdIiwzMDAsOCw0MDANCkNsb3NlZCwzLzE5LzIwMjYgMTY6MDAsLEhPTkVZQkFER0VSIDE3LCxSUS0yOEEsSjgsIlsiIko1IEo2IEo4IiJdIiw1MDAsMiw0NQ0KQ2xvc2VkLDMvMTkvMjAyNiAxNjowMCwsT1VUQ0FTVCA5OSwsTWFubmVkLEExLCJbIiJEMSIiLCIiRDIiIiwiIkQzIiIsIiJENCIiLCIiRDUiIiwiIkQ2IiIsIiJENyIiLCIiRDgiIiwiIkQ5IiIsIiJFMSIiLCIiRTIiIiwiIkUzIiIsIiJFNCIiLCIiRTciIl0iLDMwMCwsDQpDbG9zZWQsMy8xOS8yMDI2IDE2OjU5LCxCb29tc3RpY2sgNDUsMi01MDgsUlEtMjhBLEo5LCJbIiJLNCxLNyIiXSIsNDUwLCwNCkNsb3NlZCwzLzE5LzIwMjYgMTY6MjAsMy8xOS8yMDI2IDE2OjM5LEM2NkMsLFJRLTI4QSxQNCwiWyIiUDQiIl0iLDMwMCwyLDQwDQpDbG9zZWQsMy8xOS8yMDI2IDE3OjM3LCxDNDEsLFJRLTI4QSxQNCwiWyIiUDUiIl0iLDM1MCwzMiw4MDANCkNsb3NlZCwzLzE5LzIwMjYgMTc6NDksLEM2NixTQ1QgMS01MDUsUlEtMjhBLFA3LCJbIiJQNyIiXSIsNTAwLDEsMzANCkNsb3NlZCwzLzE5LzIwMjYgMTg6MDAsLFc2MSwxLTUwNSBJTkYsVkhBLFA1LCJbIiJQNSIiXSIsMjAwLDEsMjQwDQpDbG9zZWQsMy8xOS8yMDI2IDE3OjUyLCxCb3JybzEyWiwsRlBWIDEwLEg2LCJbIiJINiIiXSIsNTAwLDEsNQ0KQ2xvc2VkLDMvMTkvMjAyNiAxOToxMywsSzQyQSxISEMgMS01MDl0aCxSUS0yOEEsSjcsIlsiIko4IiJdIiw1MDAsNywxNTANCkNsb3NlZCwzLzE5LzIwMjYgMTg6MzAsLEM2NkMsSEhDIDEtNTA5dGgsUlEtMjhBLFA0LCJbIiJQNCIiXSIsNTAwLCwNCkNsb3NlZCwzLzE5LzIwMjYgMTk6NDcsLEJSMTNELCxGUFYgNyxLMywiWyIiSzMiIl0iLDUwMCwsDQpDbG9zZWQsMy8xOS8yMDI2IDE5OjUzLCxLMjIsSEhDIDE1MDl0aCxSUS0yOEEsSjYsIlsiIko2IiJdIiw1MDAsMTIsMQ0KQ2xvc2VkLDMvMTkvMjAyNiAxOTowOSwsU3BlY3RlciA3LDUwOSxUU1RPUk0sSjgsIlsiIkoyIiIsIiJKMyIiLCIiSjUiIiwiIko2IiIsIiJKOCIiLCIiSjkiIl0iLDUwMCw4LDYwDQpDbG9zZWQsMy8xOS8yMDI2IDIwOjA3LCxSNTBELCxWZWN0b3IsSjMsIlsiIkQxIiIsIiJEMiIiLCIiRDMiIiwiIkQ0IiIsIiJENSIiLCIiRDYiIiwiIkQ3IiIsIiJEOCIiLCIiRDkiIiwiIkUxIiIsIiJFMiIiLCIiRTMiIiwiIkU0IiIsIiJFNSIiLCIiRTYiIiwiIkU3IiIsIiJFOCIiLCIiRTkiIiwiIkkxIiIsIiJJMiIiLCIiSTMiIiwiIkk0IiIsIiJJNSIiLCIiSTYiIiwiIkk3IiIsIiJJOCIiLCIiSTkiIiwiIkoxIiIsIiJKMiIiLCIiSjMiIiwiIko0IiIsIiJKNSIiLCIiSjYiIiwiIko3IiIsIiJKOCIiLCIiSjkiIiwiIk8xIiIsIiJPMiIiLCIiTzMiIiwiIk80IiIsIiJPNSIiLCIiTzYiIiwiIk83IiIsIiJPOCIiLCIiTzkiIiwiIlAxIiIsIiJQMiIiLCIiUDMiIiwiIlA0IiIsIiJQNSIiLCIiUDYiIiwiIlA3IiIsIiJQOCIiLCIiUDkiIl0iLDMwMDAsLA0KQ2xvc2VkLDMvMTkvMjAyNiAyMDowMywsQTEyLE1mcmMsVmVjdG9yLEozLCJbIiJEMSIiLCIiRDIiIiwiIkQzIiIsIiJENCIiLCIiRDUiIiwiIkQ2IiIsIiJENyIiLCIiRDgiIiwiIkQ5IiIsIiJFMSIiLCIiRTIiIiwiIkUzIiIsIiJFNCIiLCIiRTUiIiwiIkM4IiIsIiJFNiIiLCIiRTciIiwiIkU4IiIsIiJFOSIiLCIiSTEiIiwiIkkyIiIsIiJJMyIiLCIiSTQiIiwiIkk1IiIsIiJJNiIiLCIiSTciIiwiIkk4IiIsIiJJOSIiLCIiSjEiIiwiIkoyIiIsIiJKMyIiLCIiSjQiIiwiIko1IiIsIiJKNiIiLCIiSjciIiwiIko4IiIsIiJKOSIiLCIiTzEiIiwiIk8yIiIsIiJPMyIiLCIiTzQiIiwiIk82IiIsIiJPNSIiLCIiTzciIiwiIk84IiIsIiJPOSIiLCIiUDEiIiwiIlAyIiIsIiJQMyIiLCIiUDQiIiwiIlA1IiIsIiJQNiIiLCIiUDciIiwiIlA4IiIsIiJQOSIiXSIsMzAwMCw0LDMwMw0KQ2xvc2VkLDMvMTkvMjAyNiAxOToxMywsQmFuc2hlZSA3LDUwOSxESkkgTUFWSUssSjgsIlsiIkoyIiIsIiJKMyIiLCIiSjUiIiwiIko2IiIsIiJKOCIiLCIiSjkiIl0iLDcwMCw2LDEwNQ0KQ2xvc2VkLDMvMTkvMjAyNiAyMDoyMCwsazIyLCxSUS0yOEEsSjYsIlsiIko2IiJdIiw1MDAsLA0KQ2xvc2VkLDMvMTkvMjAyNiAxOToyMywsSzEwQSwxLTUwOCxSUS0yOEEsSjYsIlsiIko4IiIsIiJKOSIiXSIsMzAwLCwNCkNsb3NlZCwzLzE5LzIwMjYgMjI6MTksLFNDMiwsRlBWIDUsQUg0LCJbIiJBSDQiIl0iLDUwLCwNCkNsb3NlZCwzLzE5LzIwMjYgMjI6NTIsLEMyMCwsUlEtMjhBLFA3LCJbIiJQOCIiLCIiUDkiIiwiIlA0IiIsIiJQNSIiXSIsNTAwLDEsMzANCkNsb3NlZCwzLzE5LzIwMjYgMjM6MjEsLEMxMEEsMS01MDUsUlEtMjhBLFA1LCJbIiJQNSIiXSIsNTAwLCwNCkNsb3NlZCwzLzE5LzIwMjYgMjM6MzgsLEMzMSwxLTUwNSxSUS0yOEEsUDUsIlsiIlA2IiIsIiJQOCIiXSIsNTAwLDIsNjANCkNsb3NlZCwzLzE5LzIwMjYgMjM6NTQsLEM2NkMsSEhDIDEtNTA1LFJRLTI4QSxQNCwiWyIiUDQiIl0iLDUwMCwxLDE1DQpDbG9zZWQsMy8yMC8yMDI2IDI6MTksLEM2NkMsSEhDIDE1MDUsUlEtMjhBLFA0LCJbIiJQNCIiXSIsMzAwLDEsMTcNCkNsb3NlZCwzLzIwLzIwMjYgMjoyMCwsSzQyLEhIQyAxLTUwOHRoLFJRLTI4QSxKNywiWyIiSjgiIl0iLDUwMCwxLDE1DQpDbG9zZWQsMy8yMi8yMDI2IDE2OjQ1LCwiMUxUIENvb2ssIiwiMS01IEFWTiwgMS01MDl0aCIsTWFubmVkLE05LCJbIiJNOSIiLCIiTTYiIiwiIk41IiIsIiJONCIiLCIiTjciIiwiIk44IiIsIiJIMSIiLCIiSDIiIl0iLDUwMCwsDQpDbG9zZWQsMy8yMC8yMDI2IDE2OjEwLDMvMjAvMjAyNiAxNjozOSxCUjEzRCwsRlBWIDcsQUQzLCJbIiJBRDMiIl0iLDUwMCwxLDE1DQpDbG9zZWQsMy8yMC8yMDI2IDE2OjMwLCxTMkIsLFJRLTI4QSxBRzUsIlsiIkFHNSwgQUc2IiJdIiw1MDAsNyw0MA0KQ2xvc2VkLDMvMjAvMjAyNiAxODowMCwsT1VUS0FTVCA5OSwsTWFubmVkLEoyLCJbIiJKMiIiLCIiSjMiIiwiIko1IiIsIiJKNiIiLCIiSjgiIiwiIko5IiIsIiJLMSIiLCIiSzIiIiwiIkszIiIsIiJLNCIiLCIiSzUiIiwiIks2IiIsIiJLNyIiLCIiSzgiIiwiIks5IiIsIiJQMSIiLCIiUDIiIiwiIlAzIiIsIiJQNCIiLCIiUDUiIiwiIlA2IiIsIiJQNyIiLCIiUDgiIiwiIlA5IiIsIiJRNCIiLCIiUTciIl0iLDUwMCwsDQpDbG9zZWQsMy8yMC8yMDI2IDE5OjEyLCxMMDJOLFRGIFN1c3RhaW5tZW50LFJRLTI4QSxKMywiWyIiSjMiIl0iLDUwMCwsDQpDbG9zZWQsMy8yMC8yMDI2IDE4OjM3LDMvMjEvMjAyNiA5OjI0LFk2NkIsU0NULTI1MDUsUlEtMjhBLFA3LCJbIiJQNCIiLCIiTzQiIiwiIk81IiIsIiJPNiIiLCIiTzciIiwiIk84IiIsIiJPOSIiXSIsNTAwLDE4LDcyMA0KQ2xvc2VkLDMvMjAvMjAyNiAyMDoyMywsQTE0LCxWZWN0b3IsSjMsIlsiIkQxIiIsIiJEMyIiLCIiRDIiIiwiIkQ0IiIsIiJENSIiLCIiRDYiIiwiIkQ3IiIsIiJEOCIiLCIiRDkiIiwiIkUxIiIsIiJFMiIiLCIiRTMiIiwiIkU2IiIsIiJFNCIiLCIiRTUiIiwiIkU3IiIsIiJFOCIiLCIiRTkiIiwiIkkxIiIsIiJJMiIiLCIiSTMiIiwiIkk0IiIsIiJJNSIiLCIiSTYiIiwiIkk3IiIsIiJJOCIiLCIiSTkiIiwiIkoxIiIsIiJKMiIiLCIiSjMiIiwiIko0IiIsIiJKNSIiLCIiSjYiIiwiIko3IiIsIiJKOCIiLCIiSjkiIiwiIk8xIiIsIiJPMiIiLCIiTzMiIiwiIk80IiIsIiJPNSIiLCIiTzYiIiwiIk83IiIsIiJPOCIiLCIiTzkiIiwiIlAxIiIsIiJQMiIiLCIiUDMiIiwiIlA0IiIsIiJQNSIiLCIiUDYiIiwiIlA3IiIsIiJQOCIiLCIiUDkiIl0iLDMwMDAsMSw2MA0KQ2xvc2VkLDMvMjAvMjAyNiAyMToxMSwzLzIxLzIwMjYgMTA6MTUsWTExLEEtIENPIDItNTA1LFJRLTI4QSxQNSwiWyIiTzYiIiwiIk81IiIsIiJQNCIiXSIsMzAwLDMsNjANCkNsb3NlZCwzLzIwLzIwMjYgMjM6MDMsLEM2NkEsU0NUIDEtNTA1LFJRLTI4QSxQNCwiWyIiUDciIiwiIk80IiIsIiJPNSIiLCIiTzYiIiwiIk83IiIsIiJPOCIiLCIiTzkiIl0iLDUwMCwyLDYwDQpDbG9zZWQsMy8yMC8yMDI2IDIzOjMxLCxBMTQsLEJsYWNrIEhvcm5ldCxKMywiWyIiSjMiIl0iLDUwMCwwLDANCkNsb3NlZCwzLzIxLzIwMjYgNDozMCwzLzIxLzIwMjYgODowNixLMjAsLFJRLTI4QSxKNCwiWyIiSTYiIiwiIkk1IiJdIiwzMDAsMSwyMA0KQ2xvc2VkLDMvMjEvMjAyNiAxOToxNiwsQzQxLCxSUS0yOEEsTzYsIlsiIk8zIiIsIiJPNiIiLCIiTzUiIiwiIk84IiIsIiJPOSIiXSIsMzAwLDUwLCIxLDIwNSINCkNsb3NlZCwzLzIxLzIwMjYgMTo1MywsQzY2QSxTQ1QgMS01MDUsUlEtMjhBLE82LCJbIiJPNSIiXSIsNTAwLDEsMTQNCkNsb3NlZCwzLzIxLzIwMjYgMzoxOCwzLzIxLzIwMjYgNzo0OCxDNjZBLFNDVCAxLTUwNSxSUS0yOEEsTzQsIlsiIk81IiIsIiJONiIiXSIsMzAwLDUsODANCkNsb3NlZCwzLzIxLzIwMjYgODozMSwsRHJhdWdyIDcsNTA5LEdob3N0IFgsRzMsIlsiIkgyIiIsIiJIMyIiLCIiSDUiIiwiIkg2IiIsIiJJMSIiLCIiSTIiIiwiIkk0IiIsIiJJNSIiLCIiSTYiIiwiIkk3IiIsIiJJOCIiLCIiSTkiIiwiIkMxIiIsIiJDMiIiLCIiQzMiIiwiIkQxIiIsIiJOOSIiLCIiTzQiIiwiIk81IiIsIiJPNiIiLCIiTzciIiwiIk84IiIsIiJPOSIiLCIiSDEiIiwiIkg0IiIsIiJONCIiLCIiTjUiIiwiIk42IiIsIiJONyIiLCIiTjgiIl0iLDMwMDAsNSwNCkNsb3NlZCwzLzIxLzIwMjYgODozOSwzLzIxLzIwMjYgMTQ6MzksU3BlY3RlciA3LDUwOSxUU1RPUk0sTjYsIlsiIk42IiIsIiJOOSIiLCIiTzQiIiwiIk81IiIsIiJPNyIiLCIiTzgiIiwiIk82IiIsIiJPOSIiXSIsNTAwLDgsMTIwDQpDbG9zZWQsMy8yMS8yMDI2IDg6NDMsMy8yMi8yMDI2IDA6MDAsQmFuc2hlZSA3LDUwOSxGUFYgMTAsTzcsIlsiIk42IiIsIiJOOSIiLCIiTzQiIiwiIk81IiIsIiJPNyIiLCIiTzgiIl0iLDQwMCwxLDEwDQpDbG9zZWQsMy8yMS8yMDI2IDc6MDAsMy8yMS8yMDI2IDc6NTgsQzIwQSwsUlEtMjhBLE81LCJbIiJPNiIiXSIsMzAwLCwNCkNsb3NlZCwzLzIxLzIwMjYgMTU6MDAsMy8yMS8yMDI2IDE2OjQ3LEwwM1IsVEYgU3VzdGFpbm1lbnQsUlEtMjhBLFA5LCJbIiJQNCIiLCIiUDkiIiwiIko4IiIsIiJENCIiXSIsNTAwLDEsMTIwDQpDbG9zZWQsMy8yMS8yMDI2IDIxOjI0LDMvMjIvMjAyNiAwOjAwLFk2NkMsLFJRLTI4QSxPOCwiWyIiTzYiIiwiIk83IiIsIiJPOCIiLCIiTzkiIiwiIk80IiIsIiJPNSIiXSIsNTAwLDksMTgwDQpDbG9zZWQsMy8yMi8yMDI2IDEzOjAwLCxEcmF1Z3IgNyw1MDksR2hvc3QgWCxINiwiWyIiTjUiIiwiIk42IiIsIiJOOCIiLCIiTjkiIiwiIkgzIiIsIiJINiIiLCIiSTEiIiwiIkk0IiIsIiJJNSIiLCIiSTciIiwiIkk4IiIsIiJDMSIiLCIiQzIiIiwiIkMzIiIsIiJDNCIiLCIiQzUiIiwiIk81IiIsIiJPNyIiLCIiTzgiIiwiIkkyIiJdIiwzMDAwLDQsMjI0DQpDbG9zZWQsMy8yMS8yMDI2IDEwOjQxLDMvMjEvMjAyNiAxNzowMCxLMzBBLCJDIGNvLCAxLTUwOCIsUlEtMjhBLEQxLCJbIiJEMSIiLCIiRDQiIiwiIkQ1IiIsIiJEMiIiXSIsNTAwLCw5MA0KQ2xvc2VkLDMvMjIvMjAyNiAxMzowMCwsQmFuc2hlZSA3LDUwOSxGUFYgMTAsSDYsIlsiIkgzIiIsIiJIMiIiLCIiSDUiIiwiIkg2IiIsIiJJMSIiLCIiSTQiIiwiIkk1IiIsIiJJOCIiXSIsNDAwLCwNCkNsb3NlZCwzLzIyLzIwMjYgMTM6MDAsLFNQRUNURVIgNyw1MDksVFNUT1JNLEg1LCJbIiJIMyIiLCIiSDUiIiwiIkg2IiIsIiJJNCIiLCIiSTEiIl0iLDUwMCwsDQpDbG9zZWQsMy8yMS8yMDI2IDEyOjI1LCxBMTIsMy04MiBNRlJDLFZlY3RvcixKMywiWyIiQzEiIiwiIkMzIiIsIiJDNCIiLCIiQzUiIiwiIkM3IiIsIiJDOCIiLCIiQzkiIiwiIkQxIiIsIiJEMiIiLCIiRDMiIiwiIkQ0IiIsIiJENSIiLCIiRDYiIiwiIkQ3IiIsIiJEOCIiLCIiRDkiIiwiIkUxIiIsIiJFMyIiLCIiRTQiIiwiIkU1IiIsIiJFNiIiLCIiRTciIiwiIkU4IiIsIiJFOSIiLCIiSDEiIiwiIkgyIiIsIiJIMyIiLCIiSDQiIiwiIkg1IiIsIiJINiIiLCIiSjIiIiwiIkozIiIsIiJKNCIiLCIiSjUiIiwiIko2IiIsIiJKNyIiLCIiSjgiIiwiIko5IiIsIiJOMSIiLCIiTjIiIiwiIk4zIiIsIiJONCIiLCIiTjUiIiwiIk42IiIsIiJONyIiLCIiTjgiIiwiIk45IiIsIiJPMSIiLCIiTzIiIiwiIk8zIiIsIiJPNCIiLCIiTzUiIiwiIk82IiIsIiJPNyIiLCIiTzgiIiwiIk85IiIsIiJQMSIiLCIiUDIiIiwiIlAzIiIsIiJQNCIiLCIiUDUiIiwiIlA2IiIsIiJQNyIiLCIiUDgiIiwiIlA5IiJdIiwzMDAwLDQsNDEwDQpDbG9zZWQsMy8yMS8yMDI2IDEzOjU1LDMvMjIvMjAyNiAwOjAwLERyYXVnciAyLDUwOSxGaXhlZCBXaW5nIERyb25lLE05LCJbIiJIMSIiLCIiSDIiIiwiIkgzIiIsIiJINCIiLCIiSDUiIiwiIkg2IiIsIiJINyIiLCIiSDgiIiwiIkg5IiIsIiJJMiIiLCIiSTMiIiwiIkk0IiIsIiJJNSIiLCIiSTYiIiwiIkk3IiIsIiJJOCIiLCIiSTkiIiwiIk05IiJdIiw3MDAsMiw2MA0KQ2xvc2VkLDMvMjEvMjAyNiAxNTowNiwzLzIxLzIwMjYgMTU6MzUsRE9HIDQzLCxESkkgTUFWSUssMywiWyIiTzUiIiwiIk82IiJdIiw1MDAsMSwzMA0KQ2xvc2VkLDMvMjEvMjAyNiAxODoyNCwsUGF0aGZpbmRlciAyNlIsMS01MDl0aCxESkkgTUFWSUssSTgsIlsiIkk2IiIsIiJJNSIiLCIiSTgiIiwiIkk5IiJdIiw0MDAsMSwzMA0KQ2xvc2VkLDMvMjEvMjAyNiAxODozMiwsQzIwLCxSUS0yOEEsTzUsIlsiIk80IiIsIiJPOCIiXSIsNTAwLDMsODUNCkNsb3NlZCwzLzIxLzIwMjYgMTk6MDYsLEsyMCwsUlEtMjhBLEQyLCJbIiJEMiIiXSIsMTUwLDEsMTUNCkNsb3NlZCwzLzIxLzIwMjYgMTk6MzQsLEUyMCwsUlEtMjhBLFA3LCJbIiJQNyIiXSIsNTAwLDEsMTANCkNsb3NlZCwzLzIxLzIwMjYgMTk6MzcsMy8yMi8yMDI2IDA6MDAsWTMyQiwsUlEtMjhBLE84LCJbIiJPNSIiXSIsNTAwLCwNCkNsb3NlZCwzLzIxLzIwMjYgMjA6MzAsLEJvb21zdGljazQ1LCxSUS0yOEEsSTQsIlsiIkk0IiJdIiw0NTAsMSwyOQ0KQ2xvc2VkLDMvMjEvMjAyNiAyMDozMCwzLzIyLzIwMjYgODowMCxLMzBBLCJDIGNvLCAxLTUwOCIsUlEtMjhBLEk5LCJbIiJJNCIiLCIiSTUiIiwiIkk3IiIsIiJJOCIiLCIiSTkiIl0iLDUwMCwzLDYwDQpDbG9zZWQsMy8yMS8yMDI2IDIzOjA2LCxDNDJBLCxSUS0yOEEsTzQsIlsiIk8zIiIsIiJPNSIiLCIiTzgiIiwiIk85IiIsIiJONiIiLCIiTjkiIl0iLDUwMCw0OCwiMSw0NDAiDQpDbG9zZWQsMy8yMi8yMDI2IDA6MDgsMy8yMi8yMDI2IDA6MDAsQzY2LFNDVCAxLTUwNSxSUS0yOEEsTzQsIlsiIk80IiIsIiJPNSIiLCIiTjYiIl0iLDMwMCwxLDYwDQpDbG9zZWQsMy8yMi8yMDI2IDM6MDMsLEM2NkMsSEhDIDE1MDUsUlEtMjhBLE40LCJbIiJOOSIiXSIsNTAwLDEsMjgNCkNsb3NlZCwzLzIyLzIwMjYgNDoxMywzLzIyLzIwMjYgNjozOCxDMjJCLCxSUS0yOEEsTzQsIlsiIk81IiJdIiw1MDAsMSwzMg0KQ2xvc2VkLDMvMjIvMjAyNiA5OjAwLCxZNjZCLFNDVCxSUS0yOEEsTzgsIlsiIk80IiIsIiJPNyIiXSIsNTAwLDExLDQxMA0KQ2xvc2VkLDMvMjIvMjAyNiA5OjQwLCxDNjYsMS01MDUsUlEtMjhBLE80LCJbIiJONiIiLCIiTjkiIl0iLDMwMCwsDQpDbG9zZWQsMy8yMi8yMDI2IDEwOjIxLDMvMjIvMjAyNiAxMDo1MixDNjZDLCxSUS0yOEEsTjYsIlsiIk45IiJdIiwzMDAsMSwyNQ0KQ2xvc2VkLDMvMjIvMjAyNiAxMjoyMSwzLzIyLzIwMjYgMTU6NDMsWTEwQSxBIDItNTA1LFBhcnJvdCxOOSwiWyIiTjgiIiwiIk45IiJdIiwzMDAsLA0KQ2xvc2VkLDMvMjIvMjAyNiAxMjoyMSwzLzIyLzIwMjYgMTM6NTMsQTE0LDNCQ1QgTUZSQyxWZWN0b3IsUDcsIlsiIlAxIiIsIiJQMiIiLCIiUDMiIiwiIlA0IiIsIiJQNSIiLCIiUDYiIiwiIlA3IiIsIiJQOCIiLCIiUDkiIiwiIk80IiIsIiJPNSIiLCIiTzYiIiwiIk83IiIsIiJPOCIiLCIiTzkiIiwiIk40IiIsIiJONSIiLCIiTjYiIiwiIk43IiIsIiJOOCIiLCIiTjkiIiwiIkgxIiIsIiJIMiIiLCIiSDMiIiwiIkg0IiIsIiJINSIiLCIiSDYiIiwiIkkxIiIsIiJJMiIiLCIiSTMiIiwiIkk0IiIsIiJJNSIiLCIiSTYiIiwiIkk3IiIsIiJJOCIiLCIiSTkiIiwiIkMxIiIsIiJDMiIiLCIiQzMiIiwiIkM0IiIsIiJDNSIiLCIiQzYiIiwiIkM3IiIsIiJDOCIiLCIiQzkiIl0iLDIwMDAsMSw5MA0KQ2xvc2VkLDMvMjIvMjAyNiAxNDowMCwzLzIyLzIwMjYgMTQ6MjYsQzY2QSwsUlEtMjhBLE40LCJbIiJONSIiLCIiTjQiIiwiIk42IiIsIiJONyIiLCIiTjgiIl0iLDUwMCwxLDI0DQpDbG9zZWQsMy8yMi8yMDI2IDE1OjQwLCxMMDJOLFRGIFN1c3RhaW5tZW50LFJRLTI4QSxQNywiWyIiUDciIl0iLDUwMCwyLDYwDQpDbG9zZWQsMy8yMi8yMDI2IDE2OjEwLCxBMTQsM0JDVCBNRlJDLFZlY3RvcixQNywiWyIiUDEiIiwiIlAyIiIsIiJQMyIiLCIiUDQiIiwiIlA1IiIsIiJQNiIiLCIiUDciIiwiIlA4IiIsIiJQOSIiLCIiTzQiIiwiIk81IiIsIiJPNiIiLCIiTzciIiwiIk84IiIsIiJPOSIiLCIiTjQiIiwiIk41IiIsIiJONiIiLCIiTjciIiwiIk44IiIsIiJOOSIiLCIiSDEiIiwiIkgyIiIsIiJIMyIiLCIiSDQiIiwiIkg1IiIsIiJINiIiLCIiSTEiIiwiIkkyIiIsIiJJNCIiLCIiSTUiIiwiIkk2IiIsIiJJNyIiLCIiSTgiIiwiIkk5IiIsIiJDMSIiLCIiQzIiIiwiIkMzIiIsIiJDNCIiLCIiQzUiIl0iLDIwMDAsMywyNDANCkNsb3NlZCwzLzIzLzIwMjYgMzowNiwzLzIzLzIwMjYgMTA6MjcsWTExLCxSUS0yOEEsTzQsIlsiIk42IiJdIiwzMDAsMiw1MA0KQ2xvc2VkLDMvMjIvMjAyNiAxNjowNSwsRE9HIDQ1LCxNQVZJSyAzLE42LCJbIiJOOSIiXSIsNTAwLDIsNTANCkNsb3NlZCwzLzIyLzIwMjYgMTY6MjUsLEJvb21zdGljayA0NSwsUlEtMjhBLEg1LCJbIiJINSIiXSIsNDUwLDEsMzcNCkNsb3NlZCwzLzIyLzIwMjYgMTY6MzAsLERFTU9OLCxTdGFsa2VyLE81LCJbIiJPOCIiXSIsNTAwLDEsMzANCkNsb3NlZCwzLzIzLzIwMjYgOTowMCwsRHJhdWdyIDcsNTA5LEdob3N0IFgsRzMsIlsiIk40IiIsIiJONSIiLCIiTjYiIiwiIk43IiIsIiJOOCIiLCIiTjkiIiwiIkgxIiIsIiJIMiIiLCIiSDQiIiwiIkg1IiIsIiJOMiIiLCIiTjMiIiwiIk80IiIsIiJPNSIiLCIiTzYiIiwiIk83IiIsIiJPOCIiLCIiTzkiIiwiIkgzIiIsIiJINiIiLCIiSjEiIiwiIko0IiJdIiwzMDAwLDcsNDIwDQpDbG9zZWQsMy8yMy8yMDI2IDEzOjAwLDMvMjMvMjAyNiAxNTo1NixTcGVjdGVyIDcsNTA5LFRTVE9STSxONywiWyIiTjciIiwiIk44IiIsIiJIMSIiLCIiSDIiIiwiIk45IiIsIiJIMyIiXSIsNTAwLDYsMTgwDQpDbG9zZWQsMy8yMy8yMDI2IDEzOjAwLDMvMjMvMjAyNiAxNjo1OSxCYW5zaGVlIDcsNTA5LEZQViAxMCxIMiwiWyIiTjgiIiwiIk45IiJdIiwzMDAsMyw0Nw0KQ2xvc2VkLDMvMjIvMjAyNiAyMzo0MywsQzY2QSwsUlEtMjhBLE40LCJbIiJONSIiLCIiTjYiIiwiIk43IiIsIiJOOCIiXSIsNTAwLDEsMjUNCkNsb3NlZCwzLzIyLzIwMjYgMjE6MjEsLERyYXVnciA3LCJISEMsIDEtNTA5IixHaG9zdCBYLE41LCJbIiJONCIiLCIiTjUiIiwiIk42IiIsIiJOOCIiLCIiTjkiIiwiIk80IiIsIiJPNSIiLCIiTzciIiwiIk84IiIsIiJOMSIiLCIiTjIiIiwiIk4zIiIsIiJPMSIiLCIiTzIiIiwiIk8zIiIsIiJPNiIiLCIiTzkiIiwiIkgxIiIsIiJIMiIiLCIiSDMiIl0iLDMwMDAsLA0KQ2xvc2VkLDMvMjMvMjAyNiAwOjAxLDMvMjMvMjAyNiA4OjIzLEM0MkEsLFJRLTI4QSxPNCwiWyIiTzQiIl0iLDUwMCw0MCwiMSwyMDAiDQpDbG9zZWQsMy8yMy8yMDI2IDE6NTYsMy8yMy8yMDI2IDk6MjAsWTY2QiwsUlEtMjhBLE80LCJbIiJPNyIiLCIiTjYiIiwiIk45IiJdIiwyMDAsNywyODANCkNsb3NlZCwzLzIzLzIwMjYgODozMiwsT1VUS0FTVCA5OSwxLTUwOXRoLE1hbm5lZCxFNSwiWyIiTjUiIiwiIk42IiIsIiJOOCIiLCIiTjkiIiwiIk8xIiIsIiJPMiIiLCIiTzMiIiwiIk80IiIsIiJPNSIiLCIiTzYiIiwiIk83IiIsIiJPOCIiLCIiTzkiIiwiIlAxIiIsIiJQMiIiLCIiUDMiIiwiIlA0IiIsIiJQNSIiLCIiUDYiIiwiIlA3IiIsIiJQOCIiLCIiUDkiIiwiIlExIiJdIiwzMDAsLA0KQ2xvc2VkLDMvMjMvMjAyNiA4OjM1LCxIMzYsLEJMQUNLV0lET1csSTQsIlsiIkk0IiIsIiJINiIiXSIsNTAwLDIsNDUNCkNsb3NlZCwzLzIzLzIwMjYgODozNCwzLzIzLzIwMjYgMTY6NDMsQzQxLCxSUS0yOEEsTjYsIlsiIk42IiIsIiJOOCIiLCIiTjkiIl0iLDM1MCwyMCw0NzUNCkNsb3NlZCwzLzIzLzIwMjYgMTE6MjYsMy8yMy8yMDI2IDE5OjUwLFkxMkIsQWNvIDJQLFJRLTI4QSxOOCwiWyIiTjkiIl0iLDMwMCwyLDYwDQpDbG9zZWQsMy8yMy8yMDI2IDExOjA1LCxBMTMvQTEyLTE3MzAsMy04MiBNRlJDLFZlY3RvcixPNywiWyIiQzEiIiwiIkMyIiIsIiJDMyIiLCIiQzQiIiwiIkM1IiIsIiJDNiIiLCIiQzciIiwiIkM4IiIsIiJDOSIiLCIiSDEiIiwiIkgyIiIsIiJIMyIiLCIiSDQiIiwiIkg1IiIsIiJINiIiLCIiSTEiIiwiIkkyIiIsIiJJMyIiLCIiSTQiIiwiIkk1IiIsIiJJNiIiLCIiSTciIiwiIkk4IiIsIiJJOSIiLCIiTjQiIiwiIk41IiIsIiJONiIiLCIiTjciIiwiIk44IiIsIiJOOSIiLCIiTzMiIiwiIk80IiIsIiJPNSIiLCIiTzYiIiwiIk83IiIsIiJPOCIiLCIiTzkiIl0iLDMwMDAsOCw3OTMNCkNsb3NlZCwzLzIzLzIwMjYgMTE6MDAsMy8yMy8yMDI2IDEzOjM5LERFTU9OLCxUZWFsIDMvQmxhY2sgV2lkb3csSTEsIlsiIkkyIiIsIiJPNyIiLCIiTzgiIl0iLDUwMCwzLDEyMA0KQ2xvc2VkLDMvMjMvMjAyNiAxMTozMCwzLzIzLzIwMjYgMTU6NDksQk9NU1RJQ0sgNDUsMzcsUlEtMjhBLEgyLCJbIiJIMyIiLCIiTjkiIl0iLDUwMCwxLDYwDQpDbG9zZWQsMy8yMy8yMDI2IDExOjUwLCxMOTMsLFJRLTI4QSxQNCwiWyIiUDciIl0iLDUwMCwsDQpDbG9zZWQsMy8yMy8yMDI2IDE0OjIyLDMvMjMvMjAyNiAxNDo0NCxDNjZDLDEtNTA1LFJRLTI4LE44LCJbIiJIMSIiLCIiSDIiIl0iLDMwMCwxLDIwDQpDbG9zZWQsMy8yMy8yMDI2IDE2OjQwLDMvMjMvMjAyNiAxNzowMSxLMiwsU0tZRElPLE81LCJbIiJPNSIiXSIsMTUwLDEsMTgNCkNsb3NlZCwzLzIzLzIwMjYgMTc6NDksLERSQUdPTiwsTWFubmVkLEgxLCJbIiJIMS05LCBJMS05LEoxLTksSzEtOSxCMS05LEMxLTksIEQxLTksRTEtOSwgTDEsTDIsTDMsRjEsRjQsRjciIl0iLDUwMCwsDQpDbG9zZWQsMy8yMy8yMDI2IDE5OjQyLCxMM0EsLFJRLTI4QSxQNCwiWyIiUDciIl0iLDUwMCwyLDQ1DQpDbG9zZWQsMy8yMy8yMDI2IDIwOjE3LCxLNDJBLEMgQ28gMS01MDgsUlEtMjhBLE42LCJbIiJONSIiXSIsNTAwLDEsDQpDbG9zZWQsMy8yMy8yMDI2IDIwOjUwLCxFMjJBLCxSUS0yOEEsTjksIlsiIk44IiJdIiw1MDAsMiwzMA0KQ2xvc2VkLDMvMjMvMjAyNiAyMDo1MywsWTEwQixBY28gMlAsUlEtMjhBLEgyLCJbIiJIMiIiXSIsMzAwLCwNCkNsb3NlZCwzLzIzLzIwMjYgMjA6NTMsLERyYXVnciA3LDQxMiBCREVULEdob3N0IFgsRzMsIlsiIk40IiIsIiJONSIiLCIiTjYiIiwiIk43IiIsIiJOOCIiLCIiTjkiIiwiIkgxIiIsIiJIMiIiLCIiSDMiIiwiIk80IiIsIiJPNSIiLCIiTzYiIiwiIk83IiIsIiJPOCIiLCIiTzkiIiwiIlA0IiIsIiJQNyIiLCIiSTEiIiwiIkkyIiJdIiwxNTAwLTMwMDAsMywxOTANCkNsb3NlZCwzLzI0LzIwMjYgMzowMSwsSzQyQSwsUlEtMjhBLEgyLCJbIiJIMiIiXSIsNTAwLCwNCkNsb3NlZCw0LzgvMjAyNiA2OjQzLCxZMTAsQSAzLTE4NyxHaG9zdCBYLEs3LCJbIiJLNCIiLCIiSjkiIl0iLDE1MDAsMiw2MA0KQ2xvc2VkLDQvMTYvMjAyNiAxMjoxMCwsTDAyTixURiBTdXN0YWlubWVudCxSUS0yOEEsUDgsIlsiIlA4IiJdIiw0MDAsLA0K", BinaryEncoding.Base64),
		        [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]
		    ),
		    Promoted = Table.PromoteHeaders(RawCsv, [PromoteAllScalars=true]),
		    Normalized = fn_NormalizeRotationList(Promoted, "26-05")
		in
		    Normalized
	lineageTag: 74775d7e-dfed-5f65-8472-5f81bd852bcd

	annotation PBI_NavigationStepName = Navigation

	annotation PBI_ResultType = Table

/// Embedded FY26 historical baseline for Rotation 26-06 (3-101 ABN, 286 closed missions).
expression SRC_Hist_26_06 =
		let
		    RawCsv = Csv.Document(
		        Binary.FromText("TVNOIFN0YXR1cyxSZXBvcnQgVGltZSxNaXNzaW9uIENsb3NlZCxPQy9UIENhbGxzaWduLENPIC0gQk4sQWlyY3JhZnQgVHlwZSxMYXVuY2ggS2V5cGFkLE1TTiBLZXlwYWQsTVNOIEFsdGl0dWRlLFRvdGFsIEZsaWdodHMsVG90YWwgZmxpZ2h0IG1pbnV0ZXMNCkNsb3NlZCw0LzYvMjAyNiAxMjowMiw0LzYvMjAyNiAwOjAwLEExME4sTUZSQyxBZXJvc29uZGUsTUFYLCJbIiJGaWdodGVyIFF1YWQgTkUiIiwiIkZpZ2h0ZXIgUXVhZCBOVyIiLCIiRmlnaHRlciBRdWFkIFNFIiIsIiJGaWdodGVyIFF1YWQgU1ciIl0iLDQwMDAsMSwzNQ0KQ2xvc2VkLDQvNy8yMDI2IDIyOjI5LCxBRVJPIDEwOCxNRlJDLEFlcm9zb25kZSxBMSwiWyIiQTEiIl0iLDQwMDAsMSwxMjANCkNsb3NlZCw0LzgvMjAyNiA1OjAwLDQvOC8yMDI2IDc6MzksWTEyLDMtMTg3dGgsR2hvc3QgWCxFNSwiWyIiRTEiIiwiIkUyIiIsIiJFNSIiLCIiSzEiIiwiIks0IiIsIiJLNyIiXSIsMzAwMCwyLDUwDQpDbG9zZWQsNC84LzIwMjYgNTowMCw0LzgvMjAyNiA3OjAwLEM2NkEsMS0xODd0aCxTa3lkaW8sTzksIlsiIk85IiIsIiJPOCIiLCIiTzciIiwiIk82IiIsIiJPNSIiLCIiTzQiIl0iLDMwMCwxLDI1DQpDbG9zZWQsNC84LzIwMjYgNjo0MCwsRFJBVUdSIDcsMS01MDl0aCxHaG9zdCBYLEczLCJbIiJONCIiLCIiTjUiIiwiIk42IiIsIiJONyIiLCIiTjgiIiwiIk45IiIsIiJPNCIiLCIiTzUiIiwiIk82IiIsIiJPNyIiLCIiTzgiIiwiIk85IiIsIiJIMSIiLCIiSDIiIiwiIkgzIiIsIiJINCIiLCIiSDUiIiwiIkg2IiJdIiwzMDAwLDMsMTYwDQpDbG9zZWQsNC84LzIwMjYgOTo1MiwsMTBBLDItNTA2dGgsU2t5ZGlvLEk5LCJbIiJJOSIiXSIsMzAwLDEsMTANCkNsb3NlZCw0LzgvMjAyNiAxMTo1Miw0LzgvMjAyNiAxMTo1MCxDNjZBLDEtMTg3dGgsRlBWIDMsTzgsIlsiIk83IiIsIiJOOSIiLCIiTjgiIl0iLDMwMCwsDQpDbG9zZWQsNC84LzIwMjYgMTE6NTYsLEMxMEEsMS0xODd0aCxTa3lkaW8sTzgsIlsiIk81IiIsIiJPNiIiXSIsNTAwLDEsMjUNCkNsb3NlZCw0LzgvMjAyNiAxMjowNiwsSGF3azUwL0Y1MCwxLTUwOXRoLEdob3N0IFgsSjcsIlsiIkk5IiIsIiJJOCIiLCIiSTciIl0iLDUwMCwsDQpDbG9zZWQsNC84LzIwMjYgMTI6MDgsNC84LzIwMjYgMjE6MjQsWTIzQiwzLTE4N3RoLFNreWRpbyxLMSwiWyIiSzEiIl0iLDE1MCwyLDQ4MA0KQ2xvc2VkLDQvOC8yMDI2IDEzOjE4LCxGNTAsMi01MDZ0aCxHaG9zdCBYLEo3LCJbIiJJOSIiLCIiSTgiIl0iLDE1MDAsLA0KQ2xvc2VkLDQvOC8yMDI2IDEzOjE5LCxLNDEsMi01MDZ0aCxHaG9zdCBYLEo3LCJbIiJJOSIiLCIiSTgiIl0iLDE1MDAsMiwxODANCkNsb3NlZCw0LzgvMjAyNiAxMzo0Myw0LzgvMjAyNiAyMTowMyxDNjZBLDEtMTg3dGgsR2hvc3QgWCxPNiwiWyIiTzYiIiwiIk81IiJdIiwxNTAwLDMsNTANCkNsb3NlZCw0LzgvMjAyNiAxMzo0NSwsU3BlY3RlciA3LDEtNTA5dGgsU2t5ZGlvLE42LCJbIiJOOSIiLCIiTzQiIiwiIk81IiIsIiJPNiIiLCIiTzciIiwiIk84IiIsIiJPOSIiXSIsNTAwLDYsOTANCkNsb3NlZCw0LzgvMjAyNiAxNTozMiwsRHJhdWdyIDcsMS01MDl0aCxHaG9zdCBYLEczLCJbIiJONCIiLCIiTjUiIiwiIk42IiIsIiJONyIiLCIiTjgiIiwiIk45IiIsIiJIMSIiLCIiSDIiIiwiIkgzIiIsIiJINCIiLCIiSDUiIiwiIkg2IiIsIiJPNCIiLCIiTzUiIiwiIk83IiIsIiJPOCIiLCIiSTEiIiwiIkkyIiIsIiJJNCIiLCIiSTUiIl0iLDE1MDAsMywxNzUNCkNsb3NlZCw0LzgvMjAyNiAxNjoyOCw0LzgvMjAyNiAyMToxMCxZMjBBLDMtMTg3dGgsU2t5ZGlvLE82LCJbIiJPOCIiLCIiTzkiIl0iLDUwMCwyLDYwDQpDbG9zZWQsNC84LzIwMjYgMTc6MzYsLEM2NiwxLTE4N3RoLFNreWRpbyxPNiwiWyIiTzYiIl0iLDQwMCwxLDIyDQpDbG9zZWQsNC84LzIwMjYgMTg6NDMsNC85LzIwMjYgNTo0NCxEcmF1Z3IgNywxLTUwOXRoLEdob3N0IFgsRzMsIlsiIk40IiIsIiJONSIiLCIiTjYiIiwiIk43IiIsIiJOOCIiLCIiTjkiIiwiIk80IiIsIiJPNSIiLCIiTzciIiwiIk84IiIsIiJIMSIiLCIiSDIiIiwiIkgzIiIsIiJINCIiLCIiSDUiIiwiIkg2IiJdIiwxNTAwLDEyLDU1MA0KQ2xvc2VkLDQvOC8yMDI2IDE5OjI3LDQvOC8yMDI2IDIxOjI0LFkxMSwzLTE4N3RoLFNreWRpbyxQNCwiWyIiUDUiIiwiIlA3IiJdIiw1MDAsMyw0Mw0KQ2xvc2VkLDQvOC8yMDI2IDE5OjU2LCxLMjFCLDItNTA2dGgsU2t5ZGlvLEk5LCJbIiJDMyIiXSIsNTAwLDIsNzANCkNsb3NlZCw0LzgvMjAyNiAyMDozOSw0LzgvMjAyNiA5OjE4LEM2NiwxLTE4N3RoLFNreWRpbyxPNiwiWyIiTzYiIl0iLDQwMCwzLDUwDQpDbG9zZWQsNC85LzIwMjYgMDowOSwsQVJST1cgMTExLE1GUkMsQWVyb3NvbmRlLEZPVVIgUVVBRFMsIlsiIkZPVVIgUVVBRFMiIl0iLDQwMDAsLA0KQ2xvc2VkLDQvOS8yMDI2IDY6MDAsLERSQVVHUiA3LDEtNTA5dGgsR2hvc3QgWCxHMywiWyIiTzUiIiwiIk82IiIsIiJPOCIiLCIiUDQiIiwiIlA1IiIsIiJQNyIiLCIiUDgiIiwiIk80IiIsIiJPNyIiLCIiTzkiIiwiIk40IiIsIiJONSIiLCIiTjYiIiwiIk43IiIsIiJOOCIiLCIiTjkiIiwiIkg0IiIsIiJINSIiLCIiSDYiIiwiIkkxIiIsIiJJMiIiLCIiSTQiIiwiIkk1IiJdIiwxNTAwLDYsMzI1DQpDbG9zZWQsNC85LzIwMjYgNDozNSw0LzEwLzIwMjYgNjozNCxDM1hSQVksMS0xODd0aCxHaG9zdCBYLFA0LCJbIiJPNSIiLCIiTzYiIiwiIlA0IiJdIiwyMDAwLCwNCkNsb3NlZCw0LzkvMjAyNiA1OjQ5LDQvOS8yMDI2IDY6NTMsSzIwLDItNTA2dGgsU2t5ZGlvLEMzLCJbIiJDMyIiLCIiSTkiIl0iLDMwMCwyLDIzDQpDbG9zZWQsNC85LzIwMjYgODoxMCw0LzkvMjAyNiAyMTo0MixLMjBBLDItNTA2dGgsU2t5ZGlvLEQyLCJbIiJEMSIiLCIiRDIiIl0iLDMwMCwsDQpDbG9zZWQsNC85LzIwMjYgNzoyMiwsWTIwQSwzLTE4N3RoLFNreWRpbyxPNiwiWyIiTzYiIiwiIk81IiIsIiJPOCIiLCIiTzkiIl0iLDUwMCwyLDEwNw0KQ2xvc2VkLDQvOS8yMDI2IDc6NDIsLEFSUk9XIDEwOCxNRlJDLEFlcm9zb25kZSw0UVVBRCwiWyIiNFFVQUQiIl0iLDQ1MDAsMSw0MjINCkNsb3NlZCw0LzkvMjAyNiA5OjI0LCxQYXRoZmluZGVyIDIyLDEtNTA5dGgsREpJIE1BVklLLFAyLCJbIiJQMiIiXSIsNTAwLDEsMjANCkNsb3NlZCw0LzEwLzIwMjYgNTozNiwsWTEwLDMtMTg3dGgsU2t5ZGlvLFA0LCJbIiJQNSIiLCIiUDciIiwiIk82IiJdIiw1MDAsOCwxNTANCkNsb3NlZCw0LzkvMjAyNiAxMTowMywsNjZGLCxTa3lkaW8sQzMsIlsiIkMzIiJdIiw1MDAsMSwzMA0KQ2xvc2VkLDQvOS8yMDI2IDExOjIyLCxTcGVjdGVyIDcsMS01MDl0aCxUU1RPUk0sTzgsIlsiIk81IiIsIiJPNiIiLCIiTzkiIiwiIlA0IiIsIiJQNyIiXSIsNTAwLDEwLDMwMA0KQ2xvc2VkLDQvOS8yMDI2IDEyOjI3LCw2NkYsMi01MDZ0aCxTa3lkaW8sQzMsIlsiIkMzIiJdIiw1MDAsMSwzMA0KQ2xvc2VkLDQvOS8yMDI2IDEyOjI5LCxQYXRoZmluZGVyMjIsMS01MDl0aCxESkkgTUFWSUssQUc1LCJbIiJBRzUiIl0iLDMwMCwxLDIwDQpDbG9zZWQsNC85LzIwMjYgMTI6MzAsLEM0NCwxLTE4N3RoLFNreWRpbyxPNiwiWyIiTzYiIl0iLDQwMCwxLDE1DQpDbG9zZWQsNC85LzIwMjYgMTM6MDAsNC85LzIwMjYgMjE6MzUsZWFzeSA3LDEtNTA5dGgsVGVhbCAyLE44LCJbIiJOOCIiXSIsNTAwLDEsMTANCkNsb3NlZCw0LzkvMjAyNiAxNToyMiwsSzMwQiwyLTUwNnRoLFJRLTI4QSxJOSwiWyIiSTgiIl0iLDUwMCwyLDc1DQpDbG9zZWQsNC85LzIwMjYgMTY6MzIsNC85LzIwMjYgMjE6MjcsSzExQSwyLTUwNnRoLFNreWRpbyxKNSwiWyIiSjUiIl0iLDUwMCwxLDQwDQpDbG9zZWQsNC85LzIwMjYgMTc6MzIsLFkzMEEsMy0xODd0aCxTa3lkaW8sUDQsIlsiIlA0LCBPNiIiXSIsNTAwLCwNCkNsb3NlZCw0LzkvMjAyNiAxNzo0OCwsR0hPU1QgMiwxLTUwOXRoLERKSSBNQVZJSyxLOCwiWyIiSzkiIiwiIkUyIiIsIiJFMyIiXSIsNTAwLCwNCkNsb3NlZCw0LzkvMjAyNiAxNzo1OCwsQzY2QSwxLTE4N3RoLFNreWRpbyxQNCwiWyIiUDEiIiwiIk82IiIsIiJPMyIiXSIsNDAwLCwNCkNsb3NlZCw0LzkvMjAyNiAxODoxNiw0LzkvMjAyNiA1OjE1LERyYXVnciA3LDEtNTA5dGgsR2hvc3QgWCxHMywiWyIiTjQiIiwiIk41IiIsIiJONiIiLCIiTjciIiwiIk44IiIsIiJOOSIiLCIiTzQiIiwiIkgxIiIsIiJIMiIiLCIiSDMiIiwiIkg1IiIsIiJINiIiLCIiTzciIl0iLDMwMDAsNywzMjQNCkNsb3NlZCw0LzkvMjAyNiAyMDo0MSwsSzQyQSwyLTUwNnRoLFNreWRpbyxKOCwiWyIiSjUiIl0iLDMwMCwxLDE1DQpDbG9zZWQsNC85LzIwMjYgMjA6NDQsLEFSUk9XIElJSSxNRlJDLEFlcm9zb25kZSxQT0xLIExSUywiWyIiUVVBRFMiIl0iLDUwMDAsLA0KQ2xvc2VkLDQvOS8yMDI2IDIwOjQ1LCxPVVRMQVcxNiwxLTUwOXRoLE1RTSAxNzBFLFBPTEsgTFJTLCJbIiJRVUFEUyIiXSIsNDUwMCwsDQpDbG9zZWQsNC85LzIwMjYgMjI6MTksLFkzMEEsMy0xODd0aCxTa3lkaW8sSjMsIlsiIkozLCBKNiIiXSIsNTAwLCwNCkNsb3NlZCw0LzEwLzIwMjYgMjM6MzAsNC8xMC8yMDI2IDY6MDEsYXJyb3cgMTA4LE1GUkMsQWVyb3NvbmRlLDRRVUFEUywiWyIiNFFVQURTIiJdIiw0NTAwLCwNCkNsb3NlZCw0LzEwLzIwMjYgNTowMCw0LzEwLzIwMjYgNjoyMCxLMjAsMi01MDZ0aCxTa3lkaW8sSjUsIlsiIko1LEo0IiIsIiJKNyIiLCIiSjgiIl0iLDUwMCwxLDIwDQpDbG9zZWQsNC8xMC8yMDI2IDY6MDAsLGRyYXVnciA3LDEtNTA5dGgsR2hvc3QgWCxHMywiWyIiSDEiIiwiIkgyIiIsIiJIMyIiLCIiSDQiIiwiIkg1IiIsIiJINiIiLCIiTjQiIiwiIk41IiIsIiJONiIiLCIiTjciIiwiIk44IiIsIiJOOSIiLCIiTzQiIiwiIk81IiIsIiJPNiIiLCIiTzciIiwiIk84IiIsIiJJMSIiLCIiSTIiIiwiIkk0IiIsIiJJNSIiXSIsMTUwMCw2LDI5NQ0KQ2xvc2VkLDQvMTAvMjAyNiA3OjAzLDQvMTAvMjAyNiA3OjM0LEI5MSwxLTE4N3RoLEdob3N0IFgsUDUsIlsiIlA1IiIsIiJQNCIiXSIsMTUwMCwxLDYwDQpDbG9zZWQsNC8xMC8yMDI2IDg6MjAsLEsxM0IsMi01MDZ0aCxTa3lkaW8sSjUsIlsiIko1IiJdIiwzMDAsMywxMDMNCkNsb3NlZCw0LzEwLzIwMjYgOToyMiwsQjkxLDEtMTg3dGgsR2hvc3QgWCxQNCwiWyIiTzYiIl0iLDE1MDAsMTQsMTYwDQpDbG9zZWQsNC8xMC8yMDI2IDk6MzAsLEs2NkMsMi01MDZ0aCxTa3lkaW8sSTksIlsiIkk5IiJdIiwyMDAsLA0KQ2xvc2VkLDQvMTAvMjAyNiA5OjQ4LCxLMTNCLDItNTA2dGgsRlBWIDgsSjUsIlsiIko1IiJdIiw1MDAsMiwxMg0KQ2xvc2VkLDQvMTAvMjAyNiA5OjUyLDQvMTAvMjAyNiAwOjAwLEszMUIsMi01MDZ0aCxSUS0yOEEsSjUsIlsiIko1IiJdIiw1MDAsMSwzMA0KQ2xvc2VkLDQvMTAvMjAyNiAxMDoxMywsU3BlY3RlciA3LDEtNTA5dGgsREpJIE1BVklLLE85LCJbIiJPNiIiLCIiUDQiIiwiIlA1IiIsIiJQNyIiLCIiUDgiIl0iLDUwMCwxNSwzNjANCkNsb3NlZCw0LzEwLzIwMjYgMTA6MjUsLEs0MSwyLTUwNnRoLEMxMDAsSjYsIlsiIko2IiIsIiJKMiIiLCIiSjMiIiwiIko1IiIsIiJKNyIiLCIiSjgiIl0iLDE1MDAsLDEyMA0KQ2xvc2VkLDQvMTAvMjAyNiAxMDo0MywsQzY2QSwxLTE4N3RoLFNreWRpbyxQNSwiWyIiUDQiIiwiIk81IiIsIiJPNiIiXSIsMzAwLDIsMjcNCkNsb3NlZCw0LzEwLzIwMjYgMTE6MTMsLEs2NkQsMi01MDZ0aCxTa3lkaW8sSTgsIlsiIkk5IiJdIiwyMDAsMSw5DQpDbG9zZWQsNC8xMC8yMDI2IDEwOjQ1LCxCYW5zaGVlIDIsMS01MDl0aCxGUFYgMTAsSDUsIlsiIkgxIiIsIiJIMiIiLCIiSDMiIiwiIkg0IiIsIiJINSIiLCIiSDYiIiwiIkkxIiIsIiJJMiIiLCIiSTMiIiwiIkk0IiIsIiJJNSIiLCIiSTYiIl0iLDUwMCw2LDEyMA0KQ2xvc2VkLDQvMTAvMjAyNiAxMToxOSwsSzQxLDItNTA2dGgsR2hvc3QgWCxKNiwiWyIiSjYiIiwiIkoyIiIsIiJKMyIiLCIiSjUiIiwiIko3IiIsIiJKOCIiXSIsMTUwMCwsMTIwDQpDbG9zZWQsNC8xMC8yMDI2IDEyOjE4LCxZMTEsMy0xODd0aCxSUS0yOEEsUDQsIlsiIlA3IiIsIiJPNiIiLCIiTzkiIl0iLDUwMCwsDQpDbG9zZWQsNC8xMC8yMDI2IDEyOjI5LCxDM1hSQVksMS0xODd0aCxHaG9zdCBYLFA1LCJbIiJQNCIiLCIiUDUiIiwiIk81IiIsIiJPNiIiXSIsMTUwMCwxLDM5DQpDbG9zZWQsNC8xMC8yMDI2IDEyOjMxLCxDNjZBLDEtMTg3dGgsU2t5ZGlvLFA0LCJbIiJPNiIiXSIsMzAwLDIsMzQNCkNsb3NlZCw0LzEwLzIwMjYgMTM6NDUsNC8xMC8yMDI2IDIyOjA4LEsyMEIsMi01MDZ0aCxTa3lkaW8sSjgsIlsiIkQyIiJdIiw1MDAsMSwyNQ0KQ2xvc2VkLDQvMTAvMjAyNiAxNDoxNywsR0hPU1QgMiwxLTUwOXRoLERKSSBNQVZJSyxLMSwiWyIiSzQiIiwiIksyIiIsIiJROCIiXSIsNTAwLDIsNDUNCkNsb3NlZCw0LzEwLzIwMjYgMTQ6NDIsLFkyMEEsMy0xODd0aCxTa3lkaW8sSjMsIlsiIksxIiIsIiJKMyIiLCIiSjYiIiwiIks0IiJdIiw1MDAsMywxMTENCkNsb3NlZCw0LzEwLzIwMjYgMTQ6NDgsNC8xMC8yMDI2IDE0OjAzLEM0MSwxLTE4N3RoLFNreWRpbyxQNCwiWyIiTzYiIiwiIlA0IiJdIiw1MDAsOCw3Nw0KQ2xvc2VkLDQvMTAvMjAyNiAxNTo1NiwsSzQxLDItNTA2dGgsQzEwMCxKNiwiWyIiSjYiIiwiIko3IiIsIiJKOCIiLCIiSjkiIl0iLDE1MDAsLA0KQ2xvc2VkLDQvMTAvMjAyNiAxNjo0NSwsazEyQiwyLTUwNnRoLFNreWRpbyxKNSwiWyIiSjUiIl0iLDUwMCwzLDQxDQpDbG9zZWQsNC8xMC8yMDI2IDE4OjE0LDQvMTEvMjAyNiA2OjEzLERyYXVnciA3LDEtNTA5dGgsR2hvc3QgWCxHMywiWyIiTjQiIiwiIk41IiIsIiJONiIiLCIiTjciIiwiIk44IiIsIiJOOSIiLCIiMDQiIiwiIjA3IiIsIiJIMSIiLCIiSDIiIiwiIkgzIiIsIiJINSIiLCIiSDYiIl0iLDMwMDAsNiwyOTANCkNsb3NlZCw0LzEwLzIwMjYgMTk6NTMsLEMzWFJBWSwxLTE4N3RoLEdob3N0IFgsUDIsIlsiIlA0IiIsIiJQNSIiLCIiTzYiIl0iLDE1MDAsNCwyNDANCkNsb3NlZCw0LzEwLzIwMjYgMjA6MjEsLEExMC9BMTBOLE1GUkMsQWVyb3NvbmRlLFBPTEsgTFJTLCJbIiJRVUFEUyIiXSIsNDAwMCwsDQpDbG9zZWQsNC8xMC8yMDI2IDIxOjM1LCxZMjBBLDMtMTg3dGgsU2t5ZGlvLE81LCJbIiJPNCIiLCIiTzYiIiwiIk83IiIsIiJPOSIiXSIsNTAwLDYsMTg1DQpDbG9zZWQsNC8xMC8yMDI2IDIxOjQyLDQvMTAvMjAyNiAyMzoyOSxLMzFCLDItNTA2dGgsU2t5ZGlvLEo4LCJbIiJKOSIiXSIsNTAwLDEsMzANCkNsb3NlZCw0LzEwLzIwMjYgMjA6NDgsNC8xMS8yMDI2IDI6MDIsQzIyQiwxLTE4N3RoLFNreWRpbyxQNCwiWyIiUDQiIiwiIk82IiJdIiw0MDAsNywyNjUNCkNsb3NlZCw0LzEwLzIwMjYgMjI6MDAsLEJBTlNIRUUgNywxLTUwOXRoLERKSSBNQVZJSyxIMiwiWyIiSDEgSDIgSDMgSDQgSDUgSDYiIiwiIkkxIEkyIEkzIEk0IEk1IEk2IiJdIiw1MDAsOCwyNDANCkNsb3NlZCw0LzEwLzIwMjYgMjI6MDAsNC8xMC8yMDI2IDEwOjE4LEs0MSwyLTUwNnRoLEdob3N0IFgsSjUsIlsiIko1IiIsIiJKNyIiLCIiSjgiIiwiIkQxIiIsIiJEMiIiXSIsMzAwLDEsOTANCkNsb3NlZCw0LzExLzIwMjYgMToxNSw0LzExLzIwMjYgMjA6MTIsSzEwLDItNTA2dGgsU2t5ZGlvLEo1LCJbIiJKNSIiXSIsMzAwLDEwLDE4MA0KQ2xvc2VkLDQvMTEvMjAyNiA4OjAwLCxCYW5zaGVlIDcsMS01MDl0aCxESkkgTUFWSUssTzcsIlsiIk43IiIsIiJOOCIiLCIiTjkiIiwiIk83IiIsIiJIMSIiLCIiSDIiIiwiIkgzIiIsIiJINCIiLCIiSDUiIiwiIkg2IiIsIiJJMSIiLCIiSTIiIiwiIkkzIiIsIiJJNCIiLCIiSTUiIiwiIkk2IiJdIiw1MDAsNSwxMTANCkNsb3NlZCw0LzExLzIwMjYgNjoyNSwsRHJhdWdyIDcsMS01MDl0aCxHaG9zdCBYLEczLCJbIiJONCIiLCIiTjUiIiwiIk42IiIsIiJONyIiLCIiTjgiIiwiIk45IiIsIiJIMSIiLCIiSDIiIiwiIkgzIiIsIiJINCIiLCIiSDUiIiwiIkg2IiIsIiJJMSIiLCIiSTIiIiwiIkk0IiIsIiJJNSIiLCIiTzQiIiwiIk81IiIsIiJPNyIiLCIiTzgiIiwiIk05IiJdIiwxNTAwLDEsMzANCkNsb3NlZCw0LzExLzIwMjYgOTowOSw0LzExLzIwMjYgMTU6MzAsU1BFQ1RFUiA3LDEtNTA5dGgsVFNUT1JNLFA3LCJbIiJQMSIiLCIiUDIiIiwiIlAzIiIsIiJQNiIiLCIiUDkiIl0iLDUwMCwxLDMwMA0KQ2xvc2VkLDQvMTEvMjAyNiAxMDoyMiwsWTIyLDMtMTg3dGgsU2t5ZGlvLFA0LCJbIiJPNiIiXSIsNTAwLCw5MA0KQ2xvc2VkLDQvMTEvMjAyNiAxMDozMSwsSzEzQiwyLTUwNnRoLFNreWRpbyxKNSwiWyIiSjgiIl0iLDUwMCw3LDI0NQ0KQ2xvc2VkLDQvMTEvMjAyNiAxMDozMiwsSzIyQSwyLTUwNnRoLFNreWRpbyxKMywiWyIiSjIiIl0iLDUwMCwzLDYwDQpDbG9zZWQsNC8xMS8yMDI2IDEwOjM1LCxBMTBOIC8gQVJST1cgMTExLE1GUkMsQWVyb3NvbmRlLFBPTEtMU1IsIlsiIlFVQURTIiJdIiw0NTAwLCw0NTINCkNsb3NlZCw0LzExLzIwMjYgMTA6NTcsNC8xMS8yMDI2IDE1OjMwLEI5MSwxLTE4N3RoLEdob3N0IFgsUDUsIlsiIlA0IiIsIiJQMiIiLCIiTzUiIiwiIk82IiJdIiwxNTAwLDIsMTIwDQpDbG9zZWQsNC8xMS8yMDI2IDExOjA0LDQvMTEvMjAyNiAxNjoxOSxPVVRMQVcgMTYsMS01MDl0aCxNUU0gMTcwRSxQT0xLIExSUywiWyIiUVVBRFMiIl0iLDQwMDAsMSwzMTUNCkNsb3NlZCw0LzExLzIwMjYgMTE6MDUsLEExME4gLyBQRVRSSUwsTUZSQyxBZXJvU2t5LFBPTkRTLCJbIiJRVUFEUyIiXSIsNDAwMCwxLDYwDQpDbG9zZWQsNC8xMS8yMDI2IDExOjAwLCxEcmF1Z3IgNywxLTUwOXRoLEdob3N0IFgsTzgsIlsiIk81IiIsIiJPNiIiLCIiTzkiIiwiIlAxIiIsIiJQMiIiLCIiUDMiIiwiIlA0IiIsIiJQNSIiLCIiUDYiIiwiIlA3IiIsIiJQOCIiLCIiUDkiIiwiIkoyIiIsIiJKMyIiLCIiSjUiIiwiIko2IiIsIiJLMSIiLCIiSzQiIl0iLDE1MDAsNSwyMTUNCkNsb3NlZCw0LzExLzIwMjYgMTI6NDYsLERPRyAzNiwxLTUwOXRoLFRlYWwsUDQsIlsiIlA1IiIsIiJQMSIiLCIiUDIiIl0iLDUwMCwsDQpDbG9zZWQsNC8xMS8yMDI2IDEyOjUzLCxQQVRIRklOREVSMjIsMS01MDl0aCxESkkgTUFWSUssSjQsIlsiIko0IiJdIiwzMDAsMSwyMA0KQ2xvc2VkLDQvMTEvMjAyNiAxNDozNywsUzA5QSxTT0YsU2t5ZGlvLEs3LCJbIiJLNyIiXSIsNDAwLDIsMTUNCkNsb3NlZCw0LzExLzIwMjYgMTU6MDMsNC8xMS8yMDI2IDA6MDAsWTMwQSwzLTE4N3RoLFNreWRpbyxQOCwiWyIiUDgsIFA3IiJdIiw1MDAsMiwyMg0KQ2xvc2VkLDQvMTEvMjAyNiAxNjowMCw0LzExLzIwMjYgMjA6MjAsVGFsb3MgNywxLTUwOXRoLEFyaWVzLE42LCJbIiJONiIiLCIiTjkiIiwiIk80IiIsIiJPNSIiLCIiTzciIiwiIk84IiJdIiw0MDAsMyw2MA0KQ2xvc2VkLDQvMTEvMjAyNiAxMDo1Nyw0LzExLzIwMjYgMjM6NDUsQjkxLDEtMTg3dGgsR2hvc3QgWCxQNSwiWyIiUDQiIiwiIlAyIiIsIiJPNSIiLCIiTzYiIiwiIk85IiIsIiJQOCIiXSIsMTUwMCw0LDI0MA0KQ2xvc2VkLDQvMTEvMjAyNiAxNzoxOSw0LzExLzIwMjYgMTk6MzQsWTMwQSwzLTE4N3RoLFNreWRpbyxQNSwiWyIiUDUiIiwiIlA0IiIsIiJQNyIiXSIsNTAwLDMsMzQNCkNsb3NlZCw0LzExLzIwMjYgMTc6MzgsLEs0MiwyLTUwNnRoLEMxMDAsSjksIlsiIko3IiIsIiJKOCIiLCIiRDEiIiwiIkQyIiJdIiwxNTAwLCwNCkNsb3NlZCw0LzExLzIwMjYgMTY6NDAsNC8xMi8yMDI2IDE6NDYsQVJST1cgMTA4LE1GUkMsQWVyb3NvbmRlLFBPTEsgTFJTLCJbIiJRVUFEUyIiXSIsNDAwMCwsDQpDbG9zZWQsNC8xMS8yMDI2IDE4OjQ5LDQvMTEvMjAyNiA5OjU4LFkyMCwzLTE4N3RoLFNreWRpbyxQNCwiWyIiTzYiIl0iLDUwMCwzLDEwNQ0KQ2xvc2VkLDQvMTEvMjAyNiAxOTowNSw0LzEyLzIwMjYgMDowOCxLMjAsMi01MDZ0aCxTa3lkaW8sSjUsIlsiIko2IiIsIiJKOSIiLCIiSjgiIl0iLDUwMCwxLDYwDQpDbG9zZWQsNC8xMS8yMDI2IDE5OjA2LCxLNDIsMi01MDZ0aCxHaG9zdCBYLEo5LCJbIiJKNyIiLCIiSjgiIiwiIkQxIiIsIiJEMiIiLCIiSjQiIl0iLDE1MDAsMSwzMA0KQ2xvc2VkLDQvMTEvMjAyNiAxOTowOCwsSzQyLDItNTA2dGgsQzEwMCxKOSwiWyIiSjciIiwiIko4IiIsIiJEMiIiLCIiRDEiIl0iLDE1MDAsMSwzMA0KQ2xvc2VkLDQvMTEvMjAyNiAxODoyOSw0LzExLzIwMjYgMjA6MTQsYmFuc2hlZSAxLDEtNTA5dGgsREpJIE1BVklLLE43LCJbIiJONCIiLCIiTjUiIiwiIk43IiIsIiJOOCIiXSIsMzAwLDcsOTANCkNsb3NlZCw0LzExLzIwMjYgMTk6MzEsNC8xMi8yMDI2IDc6MTEsSzIwLDItNTA2dGgsU2t5ZGlvLEo1LCJbIiJKNSIiLCIiSjgiIl0iLDUwMCwxLDkwDQpDbG9zZWQsNC8xMS8yMDI2IDE5OjAwLDQvMTIvMjAyNiA1OjUwLERyYXVnciAyLDEtNTA5dGgsR2hvc3QgWCxPOCwiWyIiTzUiIiwiIjA2IiIsIiJPOCIiLCIiTzkiIiwiIlA0IiIsIiJQNSIiLCIiUDYiIiwiIlA3IiIsIiJQOCIiLCIiUDkiIl0iLDE1MDAsOSwzNTgNCkNsb3NlZCw0LzExLzIwMjYgMTA6NTcsNC8xMS8yMDI2IDIzOjQ1LEI5MSwxLTE4N3RoLEMxMDAsUDUsIlsiIlA0IiIsIiJQMiIiLCIiTzUiIiwiIk82IiIsIiJPOSIiLCIiUDgiIl0iLDE1MDAsMSw0NQ0KQ2xvc2VkLDQvMTEvMjAyNiAyMDozNSw0LzExLzIwMjYgMjM6MTEsSzQyLDItNTA2dGgsR2hvc3QgWCxKNSwiWyIiSTkiIiwiIko3IiIsIiJKOCIiLCIiSjQiIiwiIkQxIiIsIiJDMyIiXSIsMTUwMCwxLDYwDQpDbG9zZWQsNC8xMS8yMDI2IDIwOjM1LDQvMTEvMjAyNiAyMjoyNixLNDIsMi01MDZ0aCxDMTAwLEo1LCJbIiJKNSIiXSIsMTUwMCwxLDQwDQpDbG9zZWQsNC8xMS8yMDI2IDIxOjM2LCxZMzBBLDMtMTg3dGgsU2t5ZGlvLFA0LCJbIiJQNCIiLCIiTzYiIiwiIlA3IiJdIiw1MDAsNSw1MA0KQ2xvc2VkLDQvMTEvMjAyNiAyMToyOCw0LzEyLzIwMjYgMzowNixLMTNCLDItNTA2dGgsU2t5ZGlvLEo1LCJbIiJKNSIiLCIiSjYiIiwiIko4IiIsIiJKOSIiXSIsMzAwLDIsMjQwDQpDbG9zZWQsNC8xMS8yMDI2IDExOjUzLDQvMTIvMjAyNiAwOjI2LEs0MiwyLTUwNnRoLEdob3N0IFgsSjYsIlsiIko1IiIsIiJKOCIiLCIiSjciIiwiIko5IiJdIiwxNTAwLDEsMjYNCkNsb3NlZCw0LzExLzIwMjYgMTY6NDAsNC8xMi8yMDI2IDM6MTYsQVJST1cgMTExLE1GUkMsQWVyb3NvbmRlLFBPTEsgTFJTLCJbIiJRVUFEUyIiXSIsNDAwMCwsDQpDbG9zZWQsNC8xMi8yMDI2IDM6MDAsNC8xMi8yMDI2IDc6MTAsSzIwLDItNTA2dGgsU2t5ZGlvLEo1LCJbIiJKNSIiLCIiSjYiIiwiIko5IiIsIiJKOCIiXSIsNTAwLDEsMjMNCkNsb3NlZCw0LzEyLzIwMjYgMzo0NCw0LzEyLzIwMjYgMzo0NyxLNDIsMi01MDZ0aCxHaG9zdCBYLEo2LCJbIiJKNSIiLCIiSjgiIiwiIko5IiIsIiJKNyIiLCIiSTkiIl0iLDE1MDAsMSw2MA0KQ2xvc2VkLDQvMTIvMjAyNiAzOjUzLDQvMTIvMjAyNiA0OjQwLEs0MiwyLTUwNnRoLEMxMDAsSjMsIlsiIkoyIiIsIiJKMyIiLCIiSjQiIiwiIko1IiIsIiJKNiIiLCIiSjciIl0iLDE1MDAsMSw0MA0KQ2xvc2VkLDQvMTEvMjAyNiAxMDozMSwsSzEzQiwyLTUwNnRoLFNreWRpbyxKNSwiWyIiSjgiIl0iLDUwMCw3LDI0NQ0KQ2xvc2VkLDQvMTIvMjAyNiA5OjI5LCxDM1hSQVksMS0xODd0aCxHaG9zdCBYLFA1LCJbIiJQMiIiLCIiUDQiIiwiIk81IiIsIiJPNiIiXSIsMTUwMCw1LDMwMA0KQ2xvc2VkLDQvMTIvMjAyNiAxMDo0NSwsRHJhdWdyIDcsMS01MDl0aCxHaG9zdCBYLEk5LCJbIiJKMSIiLCIiSjIiIiwiIkozIiIsIiJKNCIiLCIiSjUiIiwiIko2IiIsIiJKNyIiLCIiSjgiIiwiIko5IiJdIiwxNTAwLDUsMzEwDQpDbG9zZWQsNC8xMi8yMDI2IDk6NTYsLFkzMSwzLTE4N3RoLFNreWRpbyxQNSwiWyIiUDUiIiwiIlA4IiIsIiJQNyIiLCIiUDQiIl0iLDUwMCwxMyw0MTUNCkNsb3NlZCw0LzEyLzIwMjYgMTE6MDAsLEJhbnNoZWUgMiwxLTUwOXRoLERKSSBNQVZJSyxPNiwiWyIiTzkiIiwiIlA0IiIsIiJQNyIiLCIiUDUiIiwiIlA4IiJdIiw1MDAsMTIsMjQwDQpDbG9zZWQsNC8xMi8yMDI2IDEwOjMwLCxCYW5zaGVlIDcsMS01MDl0aCxESkkgTUFWSUssTjQsIlsiIk40IiIsIiJONSIiXSIsNTAwLCwNCkNsb3NlZCw0LzEyLzIwMjYgMTA6NTQsNC8xMy8yMDI2IDY6MDAsSzIzLDItNTA2dGgsU2t5ZGlvLEo2LCJbIiJKNSIiLCIiSjYiIiwiIko3IiIsIiJKOCIiXSIsNTAwLDksNDINCkNsb3NlZCw0LzEyLzIwMjYgMTE6MjUsLFkyMEEsMy0xODd0aCxTa3lkaW8sUDcsIlsiIlA0IiIsIiJQNiIiLCIiUDkiIl0iLDUwMCwsDQpDbG9zZWQsNC8xMi8yMDI2IDExOjI5LCxUYWxvcyA2LDEtNTA5dGgsQXJpZXMsTjYsIlsiIk42IiIsIiJPNCIiLCIiTzUiIiwiIk82IiJdIiw1MDAsNiwxMjANCkNsb3NlZCw0LzEyLzIwMjYgMTE6MDAsLEJhbnNoZWUgNywxLTUwOXRoLERKSSBNQVZJSyxPNywiWyIiTjQiIiwiIk41IiIsIiJONiIiLCIiTjciIiwiIk45IiIsIiJOOCIiLCIiTzQiIiwiIk81IiIsIiJPNiIiLCIiTzciIiwiIkgzIiIsIiJINiIiXSIsNTAwLDYsMTMwDQpDbG9zZWQsNC8xMi8yMDI2IDEyOjQ4LCxLMTJBLDItNTA2dGgsU2t5ZGlvLEo1LCJbIiJKNSIiXSIsNTAwLCwNCkNsb3NlZCw0LzEyLzIwMjYgMTI6NTUsLEw4Miw2MjZ0aCBMU0IsU2t5ZGlvLFA5LCJbIiJQOSIiXSIsNTAwLDEsMjQNCkNsb3NlZCw0LzEyLzIwMjYgMTM6MzQsNC8xMy8yMDI2IDY6NTQsQzIwLDEtMTg3dGgsU2t5ZGlvLFA0LCJbIiJQNyIiLCIiTzYiIiwiIk85IiJdIiw1MDAsMiwyMA0KQ2xvc2VkLDQvMTIvMjAyNiAxNDowMiwsQzQxLDEtMTg3dGgsU2t5ZGlvLFA0LCJbIiJQMSIiXSIsNDAwLDEsMjUNCkNsb3NlZCw0LzEyLzIwMjYgMTU6MTEsLEs0MSwyLTUwNnRoLEdob3N0IFgsSjMsIlsiIko2IiIsIiJKNyIiLCIiSjgiIiwiIko5IiIsIiJJOSIiLCIiRDEiIiwiIkQyIiJdIiwxNTAwLDEsNjANCkNsb3NlZCw0LzEyLzIwMjYgMTU6NDksNC8xMi8yMDI2IDY6MDcsQzQyQSwxLTE4N3RoLFNreWRpbyxQNCwiWyIiTzYiIl0iLDUwMCw1LDE4MA0KQ2xvc2VkLDQvMTIvMjAyNiAxNTo1NiwsQzNYUkFZLDEtMTg3dGgsR2hvc3QgWCxQNSwiWyIiUDQiIiwiIlA3IiIsIiJPMyIiLCIiTzYiIiwiIk85IiIsIiJQMSIiLCIiUDIiIiwiIk81IiJdIiwxNTAwLDMsMTgwDQpDbG9zZWQsNC8xMi8yMDI2IDE2OjEwLCxDNDEsMS0xODd0aCxTa3lkaW8sUDQsIlsiIk82IiJdIiw1MDAsNCw3MA0KQ2xvc2VkLDQvMTIvMjAyNiAxNzoxMCwsSzQxLDItNTA2dGgsQzEwMCxKMywiWyIiSjYiIiwiIko1IiIsIiJKOCIiLCIiSjkiIiwiIko3IiIsIiJJOSIiLCIiRDEiIiwiIkQyIiJdIiwxNTAwLDEsNjANCkNsb3NlZCw0LzEyLzIwMjYgMTU6NTYsLEMzWFJBWSwxLTE4N3RoLEMxMDAsUDUsIlsiIlA0IiIsIiJQNyIiLCIiTzMiIiwiIk82IiIsIiJPOSIiLCIiUDEiIiwiIlAyIiIsIiJPNSIiXSIsMTUwMCwzLDE4MA0KQ2xvc2VkLDQvMTIvMjAyNiAxNzo1NywsRE9HIDEzLDEtNTA5dGgsREpJIE1BVklLLE42LCJbIiJOOSIiLCIiSDMiIl0iLDUwMCwxLDE1DQpDbG9zZWQsNC8xMi8yMDI2IDE4OjIwLCxDMTBBLDEtMTg3dGgsU2t5ZGlvLE82LCJbIiJPNSIiXSIsNTAwLDEsMzANCkNsb3NlZCw0LzEyLzIwMjYgMTg6NDEsNC8xMi8yMDI2IDIwOjM1LEs0MSwyLTUwNnRoLEdob3N0IFgsSjMsIlsiIko2IiIsIiJKNSIiLCIiSjgiIiwiIko5IiIsIiJKNyIiLCIiSTkiIiwiIkQxIiIsIiJEMiIiLCIiQzMiIl0iLDE1MDAsMSwxMjANCkNsb3NlZCw0LzEyLzIwMjYgMTk6MDIsLEsxMSwyLTUwNnRoLFNreWRpbyxKNSwiWyIiSjgiIiwiIko5IiJdIiwzMDAsMSwxMjANCkNsb3NlZCw0LzEyLzIwMjYgMTk6NTksLFI4MEQsLFNreWRpbyxKOCwiWyIiSjgiIl0iLDUwMCwxLDYwDQpDbG9zZWQsNC8xMi8yMDI2IDE4OjQxLDQvMTIvMjAyNiAyMDozNSxLNDEsMi01MDZ0aCxDMTAwLEozLCJbIiJKNiIiLCIiSjUiIiwiIko4IiIsIiJKOSIiLCIiSjciIiwiIkk5IiIsIiJEMSIiLCIiRDIiIiwiIkMzIiJdIiwxNTAwLDEsMTIwDQpDbG9zZWQsNC8xMi8yMDI2IDIwOjAwLDQvMTMvMjAyNiAxOjA1LERyYXVnciAyLDEtNTA5dGgsR2hvc3QgWCxPOCwiWyIiTzUiIiwiIk82IiIsIiJPOCIiLCIiTzkiIiwiIlA0IiIsIiJQNSIiLCIiUDYiIiwiIlA3IiIsIiJQOCIiLCIiUDkiIiwiIkoyIiIsIiJKMyIiLCIiSjUiIiwiIko2IiJdIiwzMDAwLDksMTkwDQpDbG9zZWQsNC8xMi8yMDI2IDEzOjM0LDQvMTMvMjAyNiA2OjU0LEMyMCwxLTE4N3RoLFNreWRpbyxQNCwiWyIiUDciIiwiIk82IiIsIiJPOSIiXSIsNTAwLDEsMjANCkNsb3NlZCw0LzEyLzIwMjYgMTM6MzQsNC8xMy8yMDI2IDY6NTUsQzIwLDEtMTg3dGgsU2t5ZGlvLFA0LCJbIiJQNyIiLCIiTzYiIiwiIk85IiJdIiw1MDAsMSwyMA0KQ2xvc2VkLDQvMTIvMjAyNiAxOTowMiwsSzExLDItNTA2dGgsU2t5ZGlvLEo1LCJbIiJKOCIiLCIiSjkiIl0iLDMwMCwxLDEyMA0KQ2xvc2VkLDQvMTMvMjAyNiA5OjAwLCxzcGVjdHJlIDcsMS01MDl0aCxUU1RPUk0sTDcsIlsiIkw3IiJdIiw1MDAsNiw1MA0KQ2xvc2VkLDQvMTMvMjAyNiA3OjUwLCxLMTAsMi01MDZ0aCxTa3lkaW8sSjUsIlsiIko1IiIsIiJKOSIiLCIiSjgiIl0iLDMwMCw0LDEyMA0KQ2xvc2VkLDQvMTMvMjAyNiA5OjM5LCxTMkIsU09GLFNreWRpbyxBRDMsIlsiIkFEMyIiXSIsNTAwLDEwLDIwMA0KQ2xvc2VkLDQvMTMvMjAyNiA5OjAwLCxZMzEsMy0xODd0aCxTa3lkaW8sUDUsIlsiIlA1IiIsIiJQOCIiLCIiUDciIiwiIlA0IiJdIiw1MDAsNiw3NA0KQ2xvc2VkLDQvMTMvMjAyNiA5OjAwLDQvMTQvMjAyNiAxOjI3LEI5MSwxLTE4N3RoLEMxMDAsUDUsIlsiIk81IiIsIiJPNiIiLCIiTzkiIiwiIlAyIiIsIiJQNCIiLCIiUDUiIiwiIlAzIiIsIiJQNyIiXSIsMTUwMCwyLDkwDQpDbG9zZWQsNC8xMy8yMDI2IDk6MDAsNC8xNC8yMDI2IDE6MjgsQjkxLDEtMTg3dGgsR2hvc3QgWCxQNSwiWyIiTzUiIiwiIk82IiIsIiJPOSIiLCIiUDIiIiwiIlA0IiIsIiJQNSIiLCIiUDMiIl0iLDE1MDAsOSw2MA0KQ2xvc2VkLDQvMTMvMjAyNiAxNjowMCw0LzEzLzIwMjYgMjM6MTEsU3BlY3RlciA3LDEtNTA5dGgsVFNUT1JNLEo4LCJbIiJKNSIiLCIiSjYiIiwiIko5IiIsIiJKMiIiLCIiSjMiIl0iLDUwMCwxNCwyNDANCkNsb3NlZCw0LzEzLzIwMjYgMTY6MDAsLEJhbnNoZWUgMiwxLTUwOXRoLERKSSBNQVZJSyxKOCwiWyIiSjUiIiwiIko2IiIsIiJKOSIiXSIsMzAwLDEwLDMwMA0KQ2xvc2VkLDQvMTMvMjAyNiAxMjowMCwsRHJhdWdyIDcsMS01MDl0aCxHaG9zdCBYLEg1LCJbIiJJNSIiLCIiSTYiIiwiIkk4IiIsIiJKNyIiLCIiSjgiIiwiIko1IiIsIiJKNiIiLCIiSjkiIiwiIkoyIiIsIiJKMyIiLCIiSzEiIiwiIksyIiIsIiJLNCIiLCIiSzUiIiwiIks3IiIsIiJLOCIiLCIiSDYiIiwiIkk0IiIsIiJJNyIiLCIiSTkiIiwiIkoxIiIsIiJKNCIiLCIiSTEiIiwiIkkyIiIsIiJJMyIiLCIiSzMiIiwiIks2IiIsIiJLOSIiLCIiQTEiIiwiIkQxIiIsIiJEMiIiLCIiRDMiIiwiIkMxIiIsIiJDMiIiLCIiQzMiIl0iLDE1MDAsNSwyNjUNCkNsb3NlZCw0LzEzLzIwMjYgMTA6MzgsNC8xMy8yMDI2IDA6MDAsSzMwQiwyLTUwNnRoLFJRLTI4QSxKOSwiWyIiSjgiIiwiIko5IiJdIiw1MDAsMSwzMA0KQ2xvc2VkLDQvMTIvMjAyNiAxNjowMCwsQTEyQixNRlJDLEFlcm9Ta3ksUE9MSyBMUlMsIlsiIlFVQURTIiJdIiw0NTAwLDEsMjkxDQpDbG9zZWQsNC8xMy8yMDI2IDEwOjU4LCxDMjFBLDEtMTg3dGgsU2t5ZGlvLFA0LCJbIiJPNiIiXSIsNTAwLCwNCkNsb3NlZCw0LzEzLzIwMjYgMTE6MDIsNC8xNC8yMDI2IDI6MzQsQzQxLDEtMTg3dGgsU0tZRElPLFA0LCJbIiJPNiIiLCIiUDUiIl0iLDUwMCwxMSwyNDANCkNsb3NlZCw0LzEzLzIwMjYgMTE6MDMsLEs0MiwyLTUwNnRoLEdob3N0IFgsSjYsIlsiIko1IiIsIiJKOCIiLCIiSjkiIiwiIko3IiIsIiJKMyIiLCIiSjYiIiwiIko0IiIsIiJJOSIiLCIiQzMiIiwiIkQxIiIsIiJEMiIiXSIsMTUwMCwxLDYwDQpDbG9zZWQsNC8xMy8yMDI2IDExOjAzLCxLNDIsMi01MDZ0aCxDMTAwLEo2LCJbIiJKNSIiLCIiSjgiIiwiIko5IiIsIiJKNyIiLCIiSjMiIiwiIko2IiIsIiJKNCIiLCIiSTkiIiwiIkMzIiIsIiJEMSIiLCIiRDIiIl0iLDE1MDAsMSw5MA0KQ2xvc2VkLDQvMTMvMjAyNiAxMjozMCwsTDgxLDYyNnRoIExTQixTa3lkaW8sRTYsIlsiIkU2IiJdIiw1MDAsMSwxMA0KQ2xvc2VkLDQvMTMvMjAyNiAxMzo0NSwsTDAyTixPUFMgR1JQLFNreWRpbyxLOSwiWyIiSzkiIl0iLDQwMCwxLDMwDQpDbG9zZWQsNC8xMy8yMDI2IDE0OjIzLDQvMTMvMjAyNiAxMDo1OSxLMzBCLDItNTA2dGgsU2t5ZGlvLEo4LCJbIiJKOCIiLCIiSjkiIiwiIko3IiIsIiJKNiIiXSIsNDAwLDEsMTUwDQpDbG9zZWQsNC8xMy8yMDI2IDE0OjMzLCxMMDJOLE9QUyBHUlAsU2t5ZGlvLFA5LCJbIiJQOSIiXSIsNDAwLCwNCkNsb3NlZCw0LzEzLzIwMjYgMTU6MDUsLEs0MiwyLTUwNnRoLEdob3N0IFgsSjYsIlsiIko1IiIsIiJKOCIiLCIiSjkiIiwiIko3IiIsIiJKMyIiLCIiSjQiIiwiIkk5IiIsIiJDMyIiLCIiRDEiIiwiIkQyIiJdIiwxNTAwLCw4MA0KQ2xvc2VkLDQvMTMvMjAyNiAxNTowOCwsQzEwLDEtMTg3dGgsU2t5ZGlvLFA0LCJbIiJPNiIiXSIsNTAwLDIsMjINCkNsb3NlZCw0LzEzLzIwMjYgMTU6MjMsLEsyMSwyLTUwNnRoLEZQViA1LEo1LCJbIiJKNiIiXSIsNTAwLCwNCkNsb3NlZCw0LzEzLzIwMjYgMTU6MjgsLEsyMCwyLTUwNnRoLFNLWURJTyxKNSwiWyIiSjgiIl0iLDUwMCwsDQpDbG9zZWQsNC8xMy8yMDI2IDE1OjQwLDQvMTMvMjAyNiAxNToxMCxMODAsNjI2dGggTFNCLFNreWRpbyxFMywiWyIiRTYiIl0iLDUwMCwsDQpDbG9zZWQsNC8xMy8yMDI2IDE2OjE2LCxZMjJBLDMtMTg3dGgsU0tZRElPLFA3LCJbIiJQNyIiXSIsNTAwLDEsNDANCkNsb3NlZCw0LzEzLzIwMjYgMTc6MjAsNC8xNC8yMDI2IDA6NTEsSzQxQiwyLTUwNnRoLEMxMDAsSjYsIlsiIko1IiIsIiJKOCIiLCIiSjkiIiwiIko3IiIsIiJKMyIiLCIiSjYiIiwiIkQxIiIsIiJEMiIiLCIiRDMiIiwiIkoyIiJdIiwxNTAwLCwNCkNsb3NlZCw0LzEzLzIwMjYgMTc6NDMsLFkyMkEsMy0xODd0aCxTS1lESU8sUDcsIlsiIlA3IiJdIiw1MDAsMSwyNg0KQ2xvc2VkLDQvMTMvMjAyNiAxNzoxOSw0LzEzLzIwMjYgMjI6NTgsRHJhdWdyIDIsMS01MDl0aCxHaG9zdCBYLEgyLCJbIiJINiIiLCIiSTQiIiwiIkk1IiIsIiJJNiIiLCIiSTciIiwiIkk4IiIsIiJJOSIiLCIiSjciIiwiIko4IiIsIiJKOSIiLCIiSjUiIiwiIko2IiIsIiJKMiIiLCIiSjMiIiwiIksxIiIsIiJLNCIiLCIiSzciIiwiIksyIiIsIiJIMyIiLCIiTjkiIiwiIk42IiIsIiJPNCIiLCIiTzciIiwiIkkxIiIsIiJPNSIiLCIiTzgiIiwiIk82IiIsIiJPOSIiLCIiUDQiIiwiIlA1IiIsIiJQNyIiLCIiUDgiIl0iLDMwMDAsMywxNTINCkNsb3NlZCw0LzEzLzIwMjYgMTk6NTYsLEI5MiwxLTUwNnRoLEMxMDAsUDcsIlsiIlA4IiJdIiwxNTAwLCwNCkNsb3NlZCw0LzEzLzIwMjYgMTk6NTcsLFkyMCwzLTE4N3RoLFNLWURJTyxQNywiWyIiUDciIl0iLDUwMCwsDQpDbG9zZWQsNC8xMy8yMDI2IDE5OjU4LCxLNDJCLDItNTA2dGgsR2hvc3QgWCxKNiwiWyIiSjUiIiwiIko4IiIsIiJKOSIiLCIiSjciIiwiIkQyIiIsIiJEMSIiXSIsMTUwMCwxLDYwDQpDbG9zZWQsNC8xMy8yMDI2IDIwOjA2LCxMODAsNjI2dGggTFNCLFNreWRpbyxFNiwiWyIiRTYiIl0iLDMwMCwxLDMwDQpDbG9zZWQsNC8xMy8yMDI2IDIwOjA4LCxLNjZDLDItNTA2dGgsU2t5ZGlvLEQxLCJbIiJKNyIiXSIsNTAwLDEsMTUNCkNsb3NlZCw0LzEzLzIwMjYgMjA6MzksNC8xMy8yMDI2IDExOjIxLEExMiAvIEFSUk9XIDExMSxNRlJDLEFlcm9zb25kZSxBMSwiWyIiQTEiIl0iLDQwMDAsMSwxNDUNCkNsb3NlZCw0LzEzLzIwMjYgMjE6NDIsNC8xNC8yMDI2IDA6NTIsSzQxQiwyLTUwNnRoLEMxMDAsSjQsIlsiIkQxIiIsIiJEMiIiLCIiSjEiIiwiIkoyIiIsIiJKMyIiLCIiSjQiIiwiIko1IiIsIiJKNiIiLCIiSjciIiwiIko4IiIsIiJKOSIiXSIsMTUwMCwxLDI1DQpDbG9zZWQsNC8xMy8yMDI2IDIyOjMyLDQvMTMvMjAyNiAyMzozOCxMODAsNjI2dGggTFNCLFNreWRpbyxFNiwiWyIiRTYiIl0iLDMwMCwxLDYzDQpDbG9zZWQsNC8xNC8yMDI2IDE0OjQ1LCxPVVRMQVcxNiwxLTUwOXRoLE1RTSAxNzBFLFBPTEsgTFJTLCJbIiJRVUFEUyIiXSIsNDAwMCwxLDE5Mw0KQ2xvc2VkLDQvMTQvMjAyNiAxOTowMCw0LzE1LzIwMjYgMDowNyxEcmF1Z3IgMiwxLTUwOXRoLEdob3N0IFgsTjgsIlsiIk45IiIsIiJONiIiLCIiTzQiIiwiIk81IiIsIiJPNiIiLCIiTzciIiwiIk84IiIsIiJPOSIiLCIiUDEiIiwiIlAyIiIsIiJQMyIiLCIiUDQiIiwiIlA1IiIsIiJQNiIiLCIiUDciIiwiIlA4IiIsIiJQOSIiXSIsMTUwMCw1LDIzNg0KQ2xvc2VkLDQvMTQvMjAyNiAxOTo0NCwsQTEyLE1GUkMsQWVyb3NvbmRlLFBPTEsgTFJTLCJbIiJRVUFEUyIiXSIsNDUwMCwsDQpDbG9zZWQsNC8xNC8yMDI2IDIwOjA4LCw0MUIsMi01MDZ0aCxHaG9zdCBYLEozLCJbIiJKNyIiLCIiSjYiIiwiIko0IiIsIiJKNSIiLCIiSjgiIiwiIko5IiIsIiJEMSIiLCIiRDIiIiwiIkQzIiIsIiJDMyIiLCIiSTkiIl0iLDE1MDAsLA0KQ2xvc2VkLDQvMTQvMjAyNiAyMTo0OSwsQjkxLDEtMTg3dGgsR2hvc3QgWCxQNCwiWyIiUDQiIiwiIlA1IiIsIiJQNyIiLCIiTzQiIiwiIk82IiIsIiJPOSIiLCIiTzUiIl0iLDE1MDAsOCw0MzUNCkNsb3NlZCw0LzE0LzIwMjYgMjI6MzYsNC8xNC8yMDI2IDIyOjU3LEs2NkUsMi01MDZ0aCxTa3lkaW8sQzMsIlsiIkMzIiJdIiwzMDAsMSwyMA0KQ2xvc2VkLDQvMTUvMjAyNiAwOjU4LDQvMTUvMjAyNiAwOjAwLEM0MSwxLTE4N3RoLFNreWRpbyxQNCwiWyIiTzYiIiwiIlA0IiJdIiw0MDAsNSw3NQ0KQ2xvc2VkLDQvMTUvMjAyNiAxOjA4LDQvMTUvMjAyNiAxOjExLERvZyAxNEVhZ2xlLDEtNTA5dGgsTWF2aWNrIDMsTTksIlsiIk02IiIsIiJNOSIiLCIiTjQiIiwiIk43IiJdIiw1MDAsMSwyMA0KQ2xvc2VkLDQvMTUvMjAyNiAxOjE1LCxLNDEsMi01MDZ0aCxDMTAwLEo2LCJbIiJKNSIiLCIiSjgiIiwiIko5IiIsIiJKNyIiLCIiSjYiIiwiIko0IiIsIiJJOSIiLCIiSTYiIiwiIkMzIiIsIiJEMSIiLCIiRDIiIiwiIkMyIiJdIiwxNTAwLCwNCkNsb3NlZCw0LzE1LzIwMjYgOTowMCwsRHJhdWdyIDcsMS01MDl0aCxHaG9zdCBYLE84LCJbIiJONiIiLCIiTzQiIiwiIk81IiIsIiJPNiIiLCIiTzciIiwiIk84IiIsIiJPOSIiLCIiUDQiIiwiIlA1IiIsIiJQNiIiLCIiUDciIiwiIlA4IiIsIiJQOSIiLCIiUDEiIiwiIlAyIiIsIiJQMyIiLCIiUTQiIiwiIlE3IiIsIiJKMiIiLCIiSjMiIiwiIlExIiJdIiwzMDAwLDUsMjUwDQpDbG9zZWQsNC8xNS8yMDI2IDk6MDAsNC8xNS8yMDI2IDE2OjAzLFNwZWN0ZXIgNywxLTUwOXRoLFRTVE9STSxPNiwiWyIiTzkiIiwiIlA0IiIsIiJQNyIiLCIiUDUiIiwiIlA4IiJdIiw1MDAsLA0KQ2xvc2VkLDQvMTUvMjAyNiAxNjowMCwsQmFuc2hlZSAxLDEtNTA5dGgsREpJIE1BVklLLEgzLCJbIiJINiIiLCIiSDkiIiwiIkkxIiIsIiJJNCIiLCIiSTciIiwiIkkyIiIsIiJJNSIiLCIiSTgiIiwiIk41IiIsIiJONiIiLCIiTjgiIiwiIk45IiIsIiJPNCIiLCIiTzciIl0iLDMwMCw1LDkwDQpDbG9zZWQsNC8xNS8yMDI2IDExOjU5LCxCQU5TSEVFIDIsMS01MDl0aCxBcmllcyxHMywiWyIiRzMiIl0iLDUwMCwyLDEwDQpDbG9zZWQsNC8xNS8yMDI2IDEyOjI3LCxLNDIsMi01MDZ0aCxDMTAwLEo2LCJbIiJKNiIiXSIsMTUwMCwxLDEwDQpDbG9zZWQsNC8xNS8yMDI2IDEyOjMyLCxEMTQsMS01MDl0aCxESkkgTUFWSUssTzcsIlsiIk83IiIsIiJOOSIiLCIiTjYiIiwiIk80IiJdIiw1MDAsMSwzMA0KQ2xvc2VkLDQvMTUvMjAyNiAxMjo0Nyw0LzE2LzIwMjYgNDowMCxLMTNBLDItNTA2dGgsU2t5ZGlvLEo1LCJbIiJKOCIiLCIiSjciIiwiIko1IiIsIiJKNCIiXSIsNTAwLDEsMzYwDQpDbG9zZWQsNC8xNS8yMDI2IDEzOjAzLCxUQUxPUyA3LDEtNTA5dGgsREpJIE1BVklLLEg2LCJbIiJINiIiXSIsNDAwLDIwLDE4MA0KQ2xvc2VkLDQvMTUvMjAyNiAxNDowNCw0LzE1LzIwMjYgMTE6MDgsWTMwQSwzLTE4N3RoLFNreWRpbyxQNCwiWyIiUDQiIiwiIk82IiJdIiw1MDAsMSwyNQ0KQ2xvc2VkLDQvMTUvMjAyNiAxNDowMCw0LzE2LzIwMjYgNDowMCxCOTEsMS0xODd0aCxDMTAwLFA0LCJbIiJQNCIiLCIiUDUiIiwiIlA3IiIsIiJPNCIiLCIiTzYiIiwiIk85IiIsIiJPNSIiLCIiTzgiIl0iLDE1MDAsNCwxODANCkNsb3NlZCw0LzE1LzIwMjYgMTU6NDUsLERPRyAxNCwxLTUwOXRoLERKSSBNQVZJSyxIMywiWyIiSDYiIiwiIkg1IiIsIiJINCIiLCIiSDEiIiwiIkgyIiIsIiJOOSIiXSIsNTAwLDEsMzUNCkNsb3NlZCw0LzE1LzIwMjYgMTU6NTEsNC8xNi8yMDI2IDQ6NDAsQjkyLDEtNTA2dGgsQzEwMCxQOCwiWyIiUDciIl0iLDE1MDAsMyw5MA0KQ2xvc2VkLDQvMTUvMjAyNiAxNTo1MiwsSzQyLDItNTA2dGgsR2hvc3QgWCxKNiwiWyIiSjUiIiwiIko4IiIsIiJKNyIiLCIiSjkiIiwiIkozIiIsIiJKNiIiLCIiSjQiIiwiIkQxIiIsIiJEMiIiXSIsMTUwMCwxLDc1DQpDbG9zZWQsNC8xNS8yMDI2IDE3OjAwLCxBMTIsTUZSQyxBZXJvc29uZGUsUE9MSyBMUlMsIlsiIlFVQURTIiJdIiw0NTAwLDEsMTIwDQpDbG9zZWQsNC8xNS8yMDI2IDE3OjAxLCxBMTIsTUZSQyxBZXJvU2t5LFBPTEsgTFJTLCJbIiJRVUFEUyIiXSIsNDAwMCwxLDY3DQpDbG9zZWQsNC8xNS8yMDI2IDE3OjA1LDQvMTUvMjAyNiAyMToxMyxLMzBCLDItNTA2dGgsUlEtMjhBLEo5LCJbIiJEMSIiLCIiRDIiIiwiIkQzIiIsIiJKNyIiLCIiSjgiIiwiIko5IiJdIiw1MDAsMyw5MA0KQ2xvc2VkLDQvMTUvMjAyNiAxNjoyNiw0LzE2LzIwMjYgMToyOSxEcmF1Z3IgNywxLTUwOXRoLEdob3N0IFgsSDIsIlsiIk41IiIsIiJONiIiLCIiTjgiIiwiIk45IiIsIiJPNCIiLCIiTzUiIiwiIk82IiIsIiJPNyIiLCIiTzgiIiwiIk85IiIsIiJQNCIiLCIiUDUiIiwiIlA2IiIsIiJQNyIiLCIiUDgiIiwiIlA5IiJdIiwzMDAwLDUsMjIxDQpDbG9zZWQsNC8xNS8yMDI2IDE0OjAwLDQvMTYvMjAyNiA0OjAwLEI5MSwxLTE4N3RoLEdob3N0IFgsUDQsIlsiIlA0IiIsIiJQNSIiLCIiUDciIiwiIk80IiIsIiJPNiIiLCIiTzkiIiwiIk81IiIsIiJPOCIiXSIsMTUwMCw3LDMxNQ0KQ2xvc2VkLDQvMTUvMjAyNiAyMDowNyw0LzE1LzIwMjYgMjM6MzQsSzQyLDItNTA2dGgsR2hvc3QgWCxKNiwiWyIiSjUiIiwiIkoxIiIsIiJKMiIiLCIiSjgiIiwiIko5IiIsIiJKNyIiLCIiSjMiIiwiIko2IiIsIiJKNCIiXSIsMTUwMCwxLDEyMA0KQ2xvc2VkLDQvMTUvMjAyNiAyMDo0OCwsQTEyLE1GUkMsQWVyb3NvbmRlLFBPTEsgTFJTLCJbIiJQT0xLIExSUyIiXSIsNDUwMCwxLDgwDQpDbG9zZWQsNC8xNS8yMDI2IDIyOjEzLDQvMTcvMjAyNiAzOjQwLEszMUEsMi01MDZ0aCxSUS0yOEEsSTgsIlsiIkMxIiIsIiJDMiIiLCIiSTciIiwiIkk4IiIsIiJKOSIiLCIiSjgiIiwiIko3IiIsIiJEMiIiXSIsNTAwLCwNCkNsb3NlZCw0LzE1LzIwMjYgMjE6NDUsNC8xNi8yMDI2IDE6NTMsQTEyIEFSUk9XIDEwOCxNRlJDLEFlcm9zb25kZSxBMSwiWyIiQTEiIl0iLDQwMDAsLA0KQ2xvc2VkLDQvMTUvMjAyNiAyMTozNyw0LzE2LzIwMjYgMjE6NTcsSzIwLDItNTA2dGgsU2t5ZGlvLEo3LCJbIiJKNCIiLCIiSjciIiwiIkk5IiIsIiJJNiIiLCIiSTUiIiwiIkk4IiJdIiw1MDAsOCwyNDANCkNsb3NlZCw0LzE1LzIwMjYgMjE6MzcsNC8xNy8yMDI2IDE6MDAsSzIwLDItNTA2dGgsU2t5ZGlvLEo3LCJbIiJKNSIiLCIiSjQiIiwiIko3IiIsIiJKOCIiLCIiSTkiIiwiIkk2IiIsIiJJNSIiLCIiSTgiIl0iLDUwMCwsDQpDbG9zZWQsNC8xNi8yMDI2IDE6NDcsNC8xNi8yMDI2IDIxOjExLEs0MiwyLTUwNnRoLEMxMDAsSjQsIlsiIko3IiIsIiJJNiIiLCIiSTUiIiwiIkk4IiIsIiJJOSIiXSIsMTUwMCwxLDMwDQpDbG9zZWQsNC8xNi8yMDI2IDk6MTksLEs2NkIsMi01MDZ0aCxTa3lkaW8sSTgsIlsiIkk4IiJdIiw1MDAsMSwxOA0KQ2xvc2VkLDQvMTYvMjAyNiAyMDowMCwsQzQxLDEtMTg3dGgsU2t5ZGlvLE82LCJbIiJPNSIiLCIiTzciIiwiIk84IiJdIiw0MDAsMTYsIjEsMDgwIg0KQ2xvc2VkLDQvMTYvMjAyNiA5OjAwLCxEcmF1Z3IgNywxLTUwOXRoLEdob3N0IFgsRzMsIlsiIk05IiIsIiJONCIiLCIiTjUiIiwiIk42IiIsIiJONyIiLCIiTjgiIiwiIk45IiIsIiJPNCIiLCIiTzUiIiwiIk82IiIsIiJPNyIiLCIiTzgiIiwiIk85IiIsIiJIMSIiLCIiSDIiIiwiIkgzIiIsIiJINCIiLCIiSDUiIiwiIkg2IiJdIiwzMDAwLDQsMTk1DQpDbG9zZWQsNC8xNi8yMDI2IDk6MDAsLFNwZWN0cmUgNywxLTUwOXRoLFRTVE9STSxONiwiWyIiTjYiIiwiIk44IiIsIiJOOSIiLCIiTzQiIiwiIk81IiIsIiJPNyIiLCIiTzgiIiwiIk41IiJdIiw1MDAsMTQsMjQwDQpDbG9zZWQsNC8xNi8yMDI2IDk6MDAsLEJhbnNoZWUgMiwxLTUwOXRoLERKSSBNQVZJSyxOOSwiWyIiTzQiIiwiIk81IiIsIiJPNyIiLCIiTzgiIiwiIk41IiIsIiJONiIiXSIsNTAwLDEyLDI2MA0KQ2xvc2VkLDQvMTYvMjAyNiAxMDo1MiwsSzExLDItNTA2dGgsU2t5ZGlvLEo1LCJbIiJKNSIiLCIiSjciIiwiIko4IiJdIiw0MDAsLA0KQ2xvc2VkLDQvMTYvMjAyNiAxMTo1OCwsSzMzQSwyLTUwNnRoLFNreWRpbyxJOSwiWyIiSTkiIl0iLDUwMCwxLDMwDQpDbG9zZWQsNC8xNi8yMDI2IDEyOjE4LDQvMTYvMjAyNiAyMTozNixZNDBCLDMtMTg3dGgsQzEwMCxQNCwiWyIiTzEiIiwiIk81IiIsIiJPNyIiLCIiTzIiIiwiIk80IiIsIiJPOCIiXSIsMzAwMCwxLDYwDQpDbG9zZWQsNC8xNi8yMDI2IDEzOjA0LCxSODBELCxTa3lkaW8sSTYsIlsiIkk4IiJdIiw1MDAsMSwyNw0KQ2xvc2VkLDQvMTYvMjAyNiAxMzoxNCwsTDAyTixPUFMgR1JQLFNreWRpbyxQOCwiWyIiUDgiIl0iLDQwMCwsDQpDbG9zZWQsNC8xNi8yMDI2IDEzOjE3LCxHaG9zdCAyLDEtNTA5dGgsREpJIE1BVklLLFA2LCJbIiJRNCIiXSIsNTAwLDEsMzANCkNsb3NlZCw0LzE2LzIwMjYgMTA6MDAsNC8xNy8yMDI2IDY6MTksQzNYUkFZLDEtMTg3dGgsR2hvc3QgWCxPNiwiWyIiTzQiIiwiIk81IiIsIiJPNiIiLCIiTzciIiwiIk84IiJdIiwxNTAwLDcsNzIwDQpDbG9zZWQsNC8xNi8yMDI2IDE0OjEyLCxSMTBELCxTa3lkaW8sTzcsIlsiIk83IiJdIiwxNTAwLDEsMzANCkNsb3NlZCw0LzE2LzIwMjYgMTY6MTYsLEEzUSwsU2t5ZGlvLE80LCJbIiJPNyIiLCIiTjQiIl0iLDUwMCwzLDkwDQpDbG9zZWQsNC8xNi8yMDI2IDE2OjE5LCxHaG9zdCAyLDEtNTA5dGgsREpJIE1BVklLLFE4LCJbIiJRNyIiXSIsNDAwLDEsMzANCkNsb3NlZCw0LzE2LzIwMjYgMTY6MjEsLFkzMEMsMy0xODd0aCxDMTAwLE82LCJbIiJPOCIiLCIiTzkiIl0iLDMwMDAsMiw1Ng0KQ2xvc2VkLDQvMTYvMjAyNiAxMDo1Miw0LzE3LzIwMjYgMjE6NTQsSzExLDItNTA2dGgsU2t5ZGlvLEk4LCJbIiJJNyIiLCIiSTQiIiwiIkk1IiIsIiJPNSIiLCIiTzciIiwiIk85IiIsIiJPNCIiLCIiTzgiIiwiIkMyIiIsIiJDMSIiLCIiQzQiIiwiIkg5IiIsIiJINiIiLCIiSDMiIiwiIkgyIiIsIiJIMSIiLCIiTjgiIiwiIk45IiIsIiJONSIiXSIsNDAwLCwNCkNsb3NlZCw0LzE3LzIwMjYgNzowMCwsSzQyQiwyLTUwNnRoLEMxMDAsSDksIlsiIkk4IiIsIiJJOSIiLCIiSTciIiwiIkMxIiIsIiJDMiIiLCIiQzMiIiwiIkM0IiIsIiJDNSIiLCIiQzYiIiwiIkM3IiIsIiJDOCIiLCIiQzkiIiwiIkgyIiIsIiJINiIiLCIiSDgiIiwiIkg5IiJdIiwxNTAwLCwzMDANCkNsb3NlZCw0LzE2LzIwMjYgMTc6NDksNC8xNi8yMDI2IDIxOjQyLFkzTiwzLTE4N3RoLEMxMDAsUDIsIlsiIlAyIiJdIiw1MDAsMywxMzUNCkNsb3NlZCw0LzE2LzIwMjYgMTk6MDEsNC8xNy8yMDI2IDE6NDIsRHJhdWdyMiwxLTUwOXRoLEdob3N0IFgsRzMsIlsiIk40IiIsIiJONSIiLCIiTjYiIiwiIk43IiIsIiJOOCIiLCIiTjkiIiwiIk80IiIsIiJPNSIiLCIiTzYiIiwiIk83IiIsIiJPOCIiLCIiTzkiIiwiIkgxIiJdIiwzMDAwLDcsMjgyDQpDbG9zZWQsNC8xNi8yMDI2IDIwOjEyLDQvMTcvMjAyNiA2OjM3LERvZyA2LDEtNTA5dGgsREpJIE1BVklLLEg2LCJbIiJJNCIiLCIiSTUiIiwiIkk4IiJdIiwzMDAsMSwxNw0KQ2xvc2VkLDQvMTYvMjAyNiAyMDoyOSw0LzE2LzIwMjYgOToxNSxZM0MsMy0xODd0aCxDMTAwLE80LCJbIiJPNCIiLCIiTzUiIiwiIk82IiIsIiJPNyIiLCIiTzgiIiwiIk85IiJdIiwzMDAwLDEsMzgNCkNsb3NlZCw0LzE2LzIwMjYgMjA6NDMsLEs0MUIsMi01MDZ0aCxHSE9TVCBYLEo3LCJbIiJKNyIiLCIiSjgiIiwiIkk2IiIsIiJJOCIiLCIiSTkiIiwiIkk1IiIsIiJEMSIiLCIiRDIiIiwiIkMzIiIsIiJDMiIiXSIsMTUwMCwxLDkwDQpDbG9zZWQsNC8xNy8yMDI2IDE6MTYsNC8xNy8yMDI2IDE6MzcsQTNKLCxDMTAwLFAzLCJbIiJQMyIiXSIsMTAwMCwxLDIwDQpDbG9zZWQsNC8xNy8yMDI2IDc6MTcsNC8xNy8yMDI2IDIyOjAwLEsyMEEsMi01MDZ0aCxTa3lkaW8sSDksIlsiIkgxIiIsIiJIMiIiLCIiSDMiIiwiIkg0IiIsIiJINSIiLCIiSDYiIiwiIkg5IiJdIiw1MDAsLA0KQ2xvc2VkLDQvMTcvMjAyNiA3OjE3LDQvMTcvMjAyNiAyMjowMCxLMjBBLDItNTA2dGgsU2t5ZGlvLEg5LCJbIiJIMSIiLCIiSDIiIiwiIkgzIiIsIiJINCIiLCIiSDUiIiwiIkg2IiIsIiJIOSIiXSIsNTAwLCwNCkNsb3NlZCw0LzE3LzIwMjYgODowMCw0LzE3LzIwMjYgMjI6MDAsR0hPU1QgMiwxLTUwOXRoLERKSSBNQVZJSyxQNCwiWyIiUDQiIl0iLDUwMCwxLDMwDQpDbG9zZWQsNC8xNy8yMDI2IDk6MDAsNC8xOC8yMDI2IDE6MjQsRHJhdWdyIDcsMS01MDl0aCxHaG9zdCBYLEczLCJbIiJNOSIiLCIiTjQiIiwiIk41IiIsIiJONiIiLCIiTjciIiwiIk44IiIsIiJOOSIiLCIiSDEiIiwiIkgyIiIsIiJIMyIiLCIiSDQiIiwiIkg1IiIsIiJINiIiLCIiSTEiIiwiIkkyIiIsIiJJNCIiLCIiSTUiIl0iLDMwMDAsMiw2NA0KQ2xvc2VkLDQvMTcvMjAyNiAxMDozNyw0LzE3LzIwMjYgMjI6MDgsQzQxLDEtMTg3dGgsU2t5ZGlvLE83LCJbIiJPNiIiXSIsNTAwLCwNCkNsb3NlZCw0LzE3LzIwMjYgMTI6MDAsNC8xNy8yMDI2IDIyOjE1LFRhbG9zIDEsMS01MDl0aCxBcmllcyxHMywiWyIiTjQiIiwiIk41IiIsIiJONiIiLCIiTjciIiwiIk44IiIsIiJOOSIiLCIiSDEiIiwiIkgyIiJdIiw1MDAsMyw5MA0KQ2xvc2VkLDQvMTcvMjAyNiAxMzoyNiw0LzE4LzIwMjYgMjoxOCxCOTEsMS0xODd0aCxHaG9zdCBYLE83LCJbIiJOOCIiLCIiTjkiIiwiIkgyIiIsIiJIMyIiLCIiSTEiIl0iLDE1MDAsMTIsNTQwDQpDbG9zZWQsNC8xNy8yMDI2IDEyOjMwLCxLNDJCLDItNTA2dGgsQzEwMCxIOSwiWyIiSTgiIiwiIkk5IiIsIiJJNyIiLCIiQzEiIiwiIkMyIiIsIiJDMyIiLCIiQzQiIiwiIkM1IiIsIiJDNiIiLCIiQzciIiwiIkM4IiIsIiJDOSIiLCIiSDIiIiwiIkg2IiIsIiJIOCIiLCIiSDkiIl0iLDE1MDAsMCwwDQpDbG9zZWQsNC8xNy8yMDI2IDEzOjM4LCxCOTIsMS01MDZ0aCxDMTAwLE45LCJbIiJOOSIiXSIsMTUwMCwxLDMwDQpDbG9zZWQsNC8xNy8yMDI2IDEzOjQwLCxLNjQsMi01MDZ0aCxHaG9zdCBYLEMxLCJbIiJDMiIiLCIiQzMiIiwiIkQxIiIsIiJEMiIiLCIiRDMiIiwiIkk3IiIsIiJJOCIiLCIiSTkiIiwiIko3IiIsIiJKOCIiXSIsMTUwMCwxLDQwDQpDbG9zZWQsNC8xNy8yMDI2IDE0OjE1LDQvMTgvMjAyNiAxOjM2LEJBTlNIRUUgMiwxLTUwOXRoLERKSSBNQVZJSyxIMiwiWyIiTjEiIiwiIk4yIiIsIiJONCIiLCIiTjUiIiwiIkgxIiIsIiJIMiIiLCIiSDQiIiwiIkg1IiIsIiJIMyIiLCIiSDYiIl0iLDUwMCwxLDYwDQpDbG9zZWQsNC8xNy8yMDI2IDEyOjU3LCxTcGVjdGVyIDcsMS01MDl0aCxUU1RPUk0sSDIsIlsiIkgxIiIsIiJIMyIiLCIiTjQiIiwiIk41IiIsIiJONiIiLCIiTjciIiwiIk44IiIsIiJOOSIiXSIsNTAwLDE0LDM2MA0KQ2xvc2VkLDQvMTcvMjAyNiAxNTo0MCw0LzE4LzIwMjYgMToyNSxXNjMvSzQwQiwyLTUwNnRoLEdob3N0IFgsQzMsIlsiIkMxIiIsIiJDMiIiLCIiQzMiIiwiIkM0IiIsIiJDNSIiLCIiQzYiIiwiIkM3IiIsIiJDOCIiLCIiQzkiIiwiIkQxIiIsIiJEMiIiLCIiRDMiIiwiIkQ0IiIsIiJENSIiLCIiRDYiIiwiIkQ3IiIsIiJEOCIiLCIiRDkiIiwiIkkxIiIsIiJJMiIiLCIiSTMiIiwiIkk0IiIsIiJJNSIiLCIiSTYiIiwiIkk3IiIsIiJJOCIiLCIiSTkiIl0iLDMwMDAsLA0KQ2xvc2VkLDQvMTcvMjAyNiAxNDozMCwsSzQyQiwyLTUwNnRoLEMxMDAsSDQsIlsiIkg1IiIsIiJIMiIiLCIiSDEiIl0iLDMwMDAsMSwxNQ0KQ2xvc2VkLDQvMTcvMjAyNiAxNDo1MywsTDAyTixURiBTdXN0YWlubWVudCxTa3lkaW8sUDgsIlsiIlA4IiJdIiw1MDAsMSwyMA0KQ2xvc2VkLDQvMTcvMjAyNiAxNjoyNiwsSzY2QiwyLTUwNixTa3lkaW8sSDUsIlsiIkg1IiJdIiw1MDAsNSwxNTANCkNsb3NlZCw0LzE3LzIwMjYgMTU6NDUsNC8xNy8yMDI2IDIzOjA2LEs0MkIsMi01MDZ0aCxDMTAwLEgxLCJbIiJIMiIiLCIiTjgiIiwiIk43IiJdIiwzMDAwLDEsOTANCkNsb3NlZCw0LzE3LzIwMjYgMTc6MDQsLEEyMCwsU2t5ZGlvLE40LCJbIiJONyIiLCIiTjgiIl0iLDUwMCwzLDc1DQpDbG9zZWQsNC8xNy8yMDI2IDE3OjA4LCxMOTIsLFNreWRpbyxQOCwiWyIiUDgiIl0iLDUwMCwxLDEyDQpDbG9zZWQsNC8xNy8yMDI2IDE3OjU2LDQvMTgvMjAyNiAxOjI5LE9VVEtBU1QgMjAsLE1hbm5lZCxQT0xLLCJbIiJFMSIiLCIiRTIiIiwiIkUzIiIsIiJFNCIiLCIiRTUiIiwiIkU2IiIsIiJFNyIiLCIiRTgiIiwiIkU5IiIsIiJKNCIiLCIiSjUiIiwiIko2IiIsIiJKOSIiLCIiSzEiIiwiIksyIiIsIiJLMyIiLCIiSzQiIiwiIks1IiIsIiJLNiIiLCIiSzciIiwiIks4IiIsIiJLOSIiLCIiUTciIiwiIk8xIiIsIiJPMiIiLCIiTzMiIiwiIlAxIiIsIiJQMiIiLCIiUDMiIiwiIlA0IiIsIiJQNSIiLCIiUDYiIiwiIlA3IiIsIiJQOCIiLCIiUDkiIiwiIkQ0IiIsIiJENSIiLCIiRDYiIiwiIkQ3IiIsIiJEOCIiLCIiRDkiIiwiIkM1IiIsIiJDNiIiLCIiQzciIiwiIkM4IiIsIiJDOSIiXSIsNTAwLCwNCkNsb3NlZCw0LzE3LzIwMjYgMTg6MDAsNC8xNy8yMDI2IDIwOjQ3LEszMEIsQ0NPIDItNTA2LFJRLTI4QSxDMiwiWyIiQzEiIiwiIkMyIiIsIiJIOSIiLCIiSDUiIiwiIkg2IiIsIiJIMiIiLCIiSDMiIiwiIkk3IiIsIiJJOCIiLCIiSTQiIiwiIkk1IiJdIiw1MDAsMyw5MA0KQ2xvc2VkLDQvMTcvMjAyNiAxOTo0NCw0LzE4LzIwMjYgMTozNixBMjAsTVBDLzMtMTg3LEMxMDAsTjQsIlsiIk40IiIsIiJONiIiLCIiTjUiIiwiIk44IiIsIiJONyIiXSIsMTUwMCwxLDYwDQpDbG9zZWQsNC8xOC8yMDI2IDk6MjAsLERpYW1vbmRiYWNrIDA1LDEtNSBBVk4sTWFubmVkLE05LCJbIiJDMiIiLCIiQzMiIiwiIkM2IiIsIiJDNSIiLCIiRzQiIiwiIkc1IiIsIiJHNiIiLCIiSDIiIiwiIkgzIiIsIiJINCIiLCIiSDUiIiwiIkg2IiIsIiJJNCIiLCIiSTUiIiwiIkk2IiIsIiJJNyIiLCIiSTgiIiwiIk44IiIsIiJOOSIiLCIiTzEiIiwiIk8yIiIsIiJPMyIiLCIiTzQiIiwiIk81IiIsIiJPNyIiLCIiTzgiIiwiIko1IiIsIiJKNiIiLCIiSjciIiwiIko4IiIsIiJKOSIiLCIiRDEiIiwiIkQyIiIsIiJEMyIiLCIiRDQiIiwiIkQ1IiIsIiJENiIiXSIsMzAwLCwNCkNsb3NlZCw0LzE4LzIwMjYgOToxOCwsTzY5TiwsRHJvbmUsSjMsIlsiIkozIiJdIiwxMDAsLA0KQ2xvc2VkLDQvMTgvMjAyNiAxMTozMCwsVG9tYWhhd2swMCwsTWFubmVkLE1BWCwiWyIiQkVSUlksIEhhbW1lcmhlYWQsIEdlcm9uaW1vIiJdIiwxNjAwLCwNCkNsb3NlZCw0LzE4LzIwMjYgMTY6MzAsLFA1MCwzLTMyMCBGQVIsRHJvbmUsQUg0LCJbIiJBSDQiIiwiIkFINyIiLCIiQUgxIiIsIiJBTTciIiwiIkFHMyIiLCIiQUcyIiIsIiJBRzEiIiwiIkFMMSIiLCIiQUwyIiIsIiJBTDMiIiwiIkFMNCIiLCIiQUw1IiIsIiJBTDYiIiwiIkFMNyIiLCIiQUw4IiIsIiJBTDkiIl0iLDEyMDAsLA0KQ2xvc2VkLDQvMTgvMjAyNiAxNzo0MCwsQzQxLCxTa3lkaW8sQUYzLCJbIiJBRjMiIl0iLDUwMCwsDQpDbG9zZWQsNC8xOC8yMDI2IDE5OjQwLCxMOTQsQjYyNixTa3lkaW8sQUc5LCJbIiJBRzkiIl0iLDIwMCwyLDgNCkNsb3NlZCw0LzE5LzIwMjYgOToxOSwsU3BlY3RlciA3LDEtNTA5dGgsVC1TVE9STSxNNiwiWyIiTjQiIiwiIk43IiJdIiw1MDAsMiw0NQ0KQ2xvc2VkLDQvMTkvMjAyNiAxMDoxMyw0LzE5LzIwMjYgMDowMCxBMTBOLE1GUkMsU2t5ZGlvLEFMMywiWyIiQUwzIiJdIiw1MDAsLDUNCkNsb3NlZCw0LzE5LzIwMjYgMTM6MTYsLFAxOSwyLTUwNixDMTAwLEFMMDMsIlsiIkFMOSwgQUc3IiJdIiwzMDAwLCwNCkNsb3NlZCw0LzE5LzIwMjYgMTQ6NDMsLFAzQiwzLTE4NyxDMTAwLEFMNiwiWyIiQUw2IiJdIiw1MDAsLA0KQ2xvc2VkLDQvMTkvMjAyNiAxNzowNywsQzQyLDEtMTg3LFNreWRpbyxBRjMsIlsiIkFGMyIiXSIsNTAwLDQsODcNCkNsb3NlZCw0LzE5LzIwMjYgMTk6MTAsLEswMiwyLTUwNnRoLFNreWRpbyxBRzYsIlsiIkFHNiIiXSIsMjAwLDEsMzUNCkNsb3NlZCw0LzE5LzIwMjYgMTk6MDAsLFA0OSxDLzEtMTg3LEZQViAzLEFMNCwiWyIiQUw0IiJdIiw1MDAsLA0KQ2xvc2VkLDQvMjAvMjAyNiA2OjI4LCxDMDNYLCxHaG9zdCBYLEFGMywiWyIiQUYzIiIsIiJBRzEiIiwiIkFLNiIiLCIiQUs5IiIsIiJBTDQiIiwiIkFMNyIiXSIsMTUwMC0zMDAwLDgsNDgwDQpDbG9zZWQsNC8yMC8yMDI2IDc6NDIsLEszMEIsLFNreWRpbyxBRzMsIlsiIkFHNiwgQUc2LCBBTDksIEFIMSwgQU03IiJdIiwyMDAsMyw5MA0KQ2xvc2VkLDQvMjAvMjAyNiA5OjMxLCxZNjQsLFNreWRpbyxBTTEsIlsiIkFNMiIiLCIiQU00IiJdIiwyMDAsMSwyMw0KQ2xvc2VkLDQvMjAvMjAyNiAxMToyNSwsQTE0LE1GUkMsQWVyb1NreSxBRjMsIlsiIkFLOCwgQUs5LCBBTDcsIEFHMSwgQUc0LCBBRjYsIEFGNSwgQUYyIiJdIiw4MDAsLA0KQ2xvc2VkLDQvMjAvMjAyNiAxMToxOSwsQTE0LCxBRVJPU0tZLEFGMywiWyIiQUY2IiIsIiJBRjUiIiwiIkFGMiIiLCIiQUw3IiIsIiJBRzEiIiwiIkFHNCIiXSIsODAwLCwNCkNsb3NlZCw0LzIwLzIwMjYgMTE6NDksLEw4OCwsU2t5ZGlvLEFCMywiWyIiQUIzIiJdIiw1MDAsLA0KQ2xvc2VkLDQvMjAvMjAyNiAxMzoxMywsTDg4LCxTa3lkaW8sQUIzLCJbIiJBQjMiIl0iLDgwMCwxLDEwDQpDbG9zZWQsNC8yMC8yMDI2IDE3OjE4LCxLNjQsLFNreWRpbyxBSDEsIlsiIkFIMSIiXSIsNTAwLDEsMjUNCkNsb3NlZCw0LzIwLzIwMjYgMTY6MjIsLEs2NCwsU2t5ZGlvLEFIMSwiWyIiQUgxIiJdIiw1MDAsMyw5OA0KQ2xvc2VkLDQvMjAvMjAyNiAxOTo0MSwsTDgxLCxTa3lkaW8sQUc5LCJbIiJBRzkiIl0iLDMwMCwyLDQ1DQpDbG9zZWQsNC8yMS8yMDI2IDU6NDksLEszMEIsLFNreWRpbyxBRzMsIlsiIkFHMyIiXSIsNTAwLDMsOTANCg==", BinaryEncoding.Base64),
		        [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]
		    ),
		    Promoted = Table.PromoteHeaders(RawCsv, [PromoteAllScalars=true]),
		    Normalized = fn_NormalizeRotationList(Promoted, "26-06")
		in
		    Normalized
	lineageTag: 7b31778a-741d-5634-848f-484b952ef77b

	annotation PBI_NavigationStepName = Navigation

	annotation PBI_ResultType = Table

/// Embedded FY26 historical baseline for Rotation 26-07 (3-10 MTN, 280 closed missions).
expression SRC_Hist_26_07 =
		let
		    RawCsv = Csv.Document(
		        Binary.FromText("TVNOIFN0YXR1cyxSZXBvcnQgVGltZSxNaXNzaW9uIENsb3NlZCxPQy9UIENhbGxzaWduLENPIC0gQk4sQWlyY3JhZnQgVHlwZSxMYXVuY2ggS2V5cGFkLE1TTiBLZXlwYWQsTVNOIEFsdGl0dWRlLFRvdGFsIEZsaWdodHMsVG90YWwgZmxpZ2h0IG1pbnV0ZXMNCkNsb3NlZCw1LzYvMjAyNiAxOToxOSw1LzYvMjAyNiAxOTo0OCxGNzksLFNreWRpbyxBRzUsIlsiIkFHNSIiXSIsMzAwLDEsMjUNCkNsb3NlZCw1LzYvMjAyNiAyMzowMCwsTDcsLFNreWRpbyxBQjYsIlsiIkFCNiIiLCIiQUM0IiIsIiJBQjUiIiwiIkFCOCIiLCIiQUI5IiJdIiwzMDAsMiw2Mw0KQ2xvc2VkLDUvNy8yMDI2IDEwOjM3LDUvNy8yMDI2IDIxOjA1LEEzUSwxMC1NYXIsVmVjdG9yLEFHNywiWyIiQUc3LCBBRzgsIEFHOSwgQUc0LCBBRzUsIEFHNiwgQUcxLCBBRzIsIEFHMywgQUgxLCBBTDcsIEFMOCwgQUw5LCBBTTcsIEFLNiwgQUw0LCBBSzMsIEFMMSwgQVA4LCBBUDkiIl0iLDMwLCwNCkNsb3NlZCw1LzcvMjAyNiAyMToxOCw1LzcvMjAyNiAyMjo1MSxMOTIsLFNreWRpbyxBQjUsIlsiIkFCNSIiLCIiQUI2IiIsIiJBQjgiIiwiIkFCOSIiXSIsMzAwLDEsNTANCkNsb3NlZCw1LzgvMjAyNiA2OjAwLCxMOTIsLFNreWRpbyxBQjUsIlsiIkFCNiIiLCIiQUI4IiIsIiJBQjkiIl0iLDQwMCwsDQpDbG9zZWQsNS84LzIwMjYgODowNiwsTDYzLEYgRlNDIDUtMjUsU2t5ZGlvLEFINywiWyIiQUg3IiJdIiw1MDAsMSwzNw0KQ2xvc2VkLDUvOC8yMDI2IDEzOjMwLCxQMDNCLExGIE9DVCxTa3lkaW8sQU02LCJbIiJBTTQtOSIiXSIsU0ZDLTUwMCwsDQpDbG9zZWQsNS84LzIwMjYgMTU6MTQsNS84LzIwMjYgMTU6NDMsTDhYLDcxMHRoIEJTVFAsU2t5ZGlvLEFCNSwiWyIiQUI1LCBBQjYsIEFCOCwgQUI5IiJdIiw0MDAsMSwzMA0KQ2xvc2VkLDUvOC8yMDI2IDE2OjEwLCxMMk4sLFNreWRpbyxBQjYsIlsiIkFCNiIiXSIsNDAwLDEsMTkNCkNsb3NlZCw1LzgvMjAyNiAxOToyMiw1LzgvMjAyNiAyMTo0OCxGMzMsLFZIQSBURVRIRVJFRCxBTTIsIlsiIkFNMiIiXSIsMTAwLDEsMzANCkNsb3NlZCw1LzkvMjAyNiA3OjA0LDUvOS8yMDI2IDIwOjEzLEszMEIsLEMxMDAsQUc2LCJbIiJBRzYiIl0iLDEyMDAsMSw2MA0KQ2xvc2VkLDUvOS8yMDI2IDc6MDYsNS85LzIwMjYgMjA6MTMsSzMwQiwsU2t5ZGlvLEFHNiwiWyIiQUc2IiJdIiw1MDAsMSw2MA0KQ2xvc2VkLDUvMTAvMjAyNiA4OjAwLDUvMTAvMjAyNiAyMDoyNSxLNjYsLEdob3N0IHgsQUc2LCJbIiJBRzMiIl0iLDMwMDAsNCwxODANCkNsb3NlZCw1LzEwLzIwMjYgOToyNCwsSzExLCJBLCAyLTMwIixTa3lkaW8sQU02LCJbIiJBTSAxIiIsIiJBTTIiIiwiIkFNNCIiLCIiQU01IiIsIiJBTTciIiwiIkFNOCIiXSIsU0ZDLTEyMDAsLA0KQ2xvc2VkLDUvOS8yMDI2IDEyOjQ3LCxQMDNCLCJTcGVjdHJlIDcsIE1ERUMgMSA1MDkiLFNreWRpbyxBQyA3LCJbIiJBQyAxIiIsIiJBQyA0IiIsIiJBQyA3IiIsIiJBQiA1IiIsIiJBQiA2IiIsIiJBQiA5IiJdIiw1MDAsMSw0MA0KQ2xvc2VkLDUvOS8yMDI2IDE0OjQ3LCxQMDNCLCJTcGVjdHJlIDcsIE1ERUMsIDEtNTA5IixPcnFhLEFDNCwiWyIiQUMgMSIiLCIiQUMgNCIiLCIiQUIgNiIiLCIiQUIzIiJdIiw1MDAsLA0KQ2xvc2VkLDUvOS8yMDI2IDIwOjQ1LCxMNjUsLFNreWRpbyxBRzcsIlsiIkFHNyIiXSIsMTIwMCwxLDIwDQpDbG9zZWQsNS8xMC8yMDI2IDc6MDAsLEszMEIsLEMxMDAsQUc2LCJbIiJBRzYiIl0iLDEyMDAsNCwxMjANCkNsb3NlZCw1LzEwLzIwMjYgNzowMCwsSzMwQiwsU2t5ZGlvLEFHNiwiWyIiQUc2IiJdIiwxMjAwLCwNCkNsb3NlZCw1LzEwLzIwMjYgODozMiwsTDY1LCxTa3lkaW8sQUc3LCJbIiJBRzciIl0iLDEyMDAsMSw2MA0KQ2xvc2VkLDUvMTAvMjAyNiAxMjoxNywsU3BlY3RyIDcsMS01MDksU2t5ZGlvLEFHNSwiWyIiQUc1IiIsIiJBRyA4IiJdIixTRkMtNTAwLDQsNjANCkNsb3NlZCw1LzEwLzIwMjYgMTM6MDAsNS8xMC8yMDI2IDIyOjA1LEExMCxNRlJDLHZlY3RvcixBRzUsIlsiIkFHOSIiLCIiQUc4IiIsIiJBRzMiIiwiIkFHNiIiLCIiQUc1IiIsIiJBSDEiIiwiIkFIMiIiLCIiQUg4IiIsIiJBSDUiIiwiIkFINyIiLCIiQUg0IiIsIiJBQzEiIiwiIkFDMiIiLCIiQUIzIiIsIiJBQjIiIl0iLDI1MDAtMzAwMCw3LDQ2NQ0KQ2xvc2VkLDUvMTAvMjAyNiAxMzoyNSwsTDAyTiw3LTEwQlNCTixTa3lkaW8sQUM0LCJbIiJBQzQiIl0iLDUwMCwxLDEwDQpDbG9zZWQsNS8xMC8yMDI2IDE0OjU1LCxBMTMsIlRGIEFWTiwgSlJUQyBPUFMgR1JQIixTa3lkaW8sTTksIlsiIk05IiIsIiJONyIiXSIsMjAwLTQwMCwyLDQwDQpDbG9zZWQsNS8xMC8yMDI2IDEzOjAwLDUvMTAvMjAyNiAyMjowNSxBMTAsLEdob3N0IFgsQUc1LCJbIiJBRzkiIiwiIkFHOCIiLCIiQUczIiIsIiJBRzYiIiwiIkFHNSIiLCIiQUgxIiIsIiJBSDIiIiwiIkFIOCIiLCIiQUg1IiIsIiJBSDciIiwiIkFINCIiLCIiQUMxIiIsIiJBQzIiIiwiIkFCMyIiLCIiQUIyIiJdIiwyMDAwLCwNCkNsb3NlZCw1LzExLzIwMjYgMjA6NDUsNS8xMS8yMDI2IDE3OjI0LERyYXVnciA3LCJISEMsIDEtNTA5dGgiLEdob3N0IFgsQUo1LCJbIiJBSjUiIiwiIkFKNCIiLCIiQUk2IiIsIiJBSTUiIiwiIkFJOCIiXSIsMTUwMC0zMDAwLDMsMTEwDQpDbG9zZWQsNS8xMS8yMDI2IDExOjE2LDUvMTEvMjAyNiAxNjo1MyxCYW5zaGVlIDIsIkhIQywgMS01MDl0aCIsRlBWIDEwLEFJNiwiWyIiQUk2IiIsIiJBSTUiIiwiIkFJMiwgQUk4IiIsIiJBSDciIl0iLDE1MDAtMzAwMCw2LDkwDQpDbG9zZWQsNS8xMS8yMDI2IDE2OjE2LCxMODEsTFNCLFNreWRpbyxBRzgsIlsiIkFHOCIiXSIsU0ZDLTMwMCwxLDE1DQpDbG9zZWQsNS8xMi8yMDI2IDY6NTAsLEExMywiVEYgQVZOLCBKUlRDIE9QUyBHUlAiLFNreWRpbyxNOSwiWyIiTTkiIiwiIk43IiJdIiwxMDAtNDAwLDEsNDUNCkNsb3NlZCw1LzExLzIwMjYgMTY6MDUsNS8xMi8yMDI2IDIxOjIyLEExMCwsVmVjdG9yLEFIOSwiWyIiQUg2IiIsIiJBSTQiIiwiIkFJNSIiLCIiQUk2IiIsIiJBSTciIiwiIkFJOCIiLCIiQUk5IiIsIiJBSjQiIiwiIkFKNSIiLCIiQUo3IiIsIiJBSjgiIiwiIkFDMyIiLCIiQUQxIiIsIiJBRDIiIiwiIkFEMyIiLCIiQUQ0IiIsIiJBRDUiIiwiIkFENiIiLCIiQUUxIiIsIiJBRTIiIiwiIkFFNCIiLCIiQUU1IiJdIiwxNTAwLTMwMDAsLA0KQ2xvc2VkLDUvMTEvMjAyNiAxNzoxMiw1LzEyLzIwMjYgMjE6MjIsSzQyLCxHaG9zdCBYLEFHNiwiWyIiQUg0IiIsIiJBSDUiIl0iLDE1MDAtMzAwMCwsDQpDbG9zZWQsNS8xMS8yMDI2IDE5OjMwLDUvMTEvMjAyNiAyMjowNSxMOTIsLFNreWRpbyxBQzQsIlsiIkFDNCIiXSIsNDAwLDEsMTUNCkNsb3NlZCw1LzExLzIwMjYgMjA6MzQsLEM0NEEsLEMxMDAsQUg0LCJbIiJBSDUiIl0iLDEwMDAtMjAwMCw3LDQ4MA0KQ2xvc2VkLDUvMTEvMjAyNiAyMTozNSw1LzEyLzIwMjYgMjE6MjIsQzIxLCxDMTAwLEFINCwiWyIiQUg1IiJdIiwxMDAwLCwNCkNsb3NlZCw1LzExLzIwMjYgMjE6NDgsLFk0MCwsR2hvc3QgWCxBSDcsIlsiIkFIOCIiXSIsMjUwMC0zMDAwLDQsNjANCkNsb3NlZCw1LzExLzIwMjYgMjE6NTMsNS8xMS8yMDI2IDIyOjQwLEY4MiwsU2t5ZGlvLEFBMiwiWyIiQUEyIiJdIiw1MDAsMSwzMA0KQ2xvc2VkLDUvMTIvMjAyNiA1OjA1LDUvMTIvMjAyNiAyMTozMyxDNjZBLCxTa3lkaW8sQUg2LCJbIiJBSDkiIiwiIkFDMyIiLCIiQUk0IiIsIiJBSTciIiwiIkFJOCIiLCIiQUQxIiJdIiwzMDAsLA0KQ2xvc2VkLDUvMTIvMjAyNiA2OjAwLCxEcmF1Z3IgNywsR2hvc3QgWCxBQzcsIlsiIkFKNCIiLCIiQUo3IiIsIiJBSjgiIiwiIkFJNCIiLCIiQUk1IiIsIiJBSTYiIiwiIkFJNyIiLCIiQUk4IiIsIiJBSTkiIiwiIkFINiIiLCIiQUg5IiIsIiJBQzMiIiwiIkFEMSIiLCIiQUQyIiIsIiJBRDMiIiwiIkFENCIiLCIiQUc0IiIsIiJBRzUiIiwiIkFHNiIiLCIiQUc3IiIsIiJBRzgiIiwiIkFHOSIiLCIiQUg0IiIsIiJBSDciIiwiIkFDMSIiLCIiQUM0IiIsIiJBQjYiIiwiIkFCMyIiXSIsMTUwMC0zMDAwLCwNCkNsb3NlZCw1LzEyLzIwMjYgODozNyw1LzEyLzIwMjYgMjE6MzQsQzIxQiwsU0tZRElPLEFINCwiWyIiQUg2IiIsIiJBSDEiIiwiIkFIMiIiLCIiQUgzIiIsIiJBSDUiIiwiIkFINyIiLCIiQUg4IiIsIiJBSDkiIl0iLDUwMCwsDQpDbG9zZWQsNS8xMi8yMDI2IDg6NDMsLEs0MSxGZWItMzAsR0hPU1QgWCxBRzYsIlsiIkFINCIiLCIiQUg1IiJdIiwxNTAwLTMwMDAsMSwxODANCkNsb3NlZCw1LzEyLzIwMjYgOTo1Miw1LzEyLzIwMjYgMjE6MjcsRE9HIDE0LDEtNTA5LFNreWRpbyxBSDYsIlsiIkFINiIiXSIsMTAwLCwNCkNsb3NlZCw1LzEyLzIwMjYgMTI6MDAsNS8xMi8yMDI2IDIxOjIyLFNwZWN0ZXIgNywsU2t5ZGlvLEFEMiwiWyIiQUQxIiIsIiJBRDIiIiwiIkFEMyIiLCIiQUQ0IiIsIiJBRDUiIiwiIkFENiIiLCIiQUMzIiIsIiJBQzYiIiwiIkFIOSIiXSIsNTAwLDMsMTgwDQpDbG9zZWQsNS8xMi8yMDI2IDEyOjAwLCxCYW5zaGVlIDIsLFNreWRpbyxBSTgsIlsiIkFJNCIiLCIiQUk1IiIsIiJBSTYiIiwiIkFJNyIiLCIiQUk4IiIsIiJBSTkiIiwiIkFINiIiXSIsNTAwLCwNCkNsb3NlZCw1LzEyLzIwMjYgMTE6MzgsLEYzQSw1LTI1RkEsU2t5ZGlvLEFHOCwiWyIiQUc4IiJdIiwwLTIwMCwxLDE1DQpDbG9zZWQsNS8xMi8yMDI2IDExOjQ0LCxTMlosLEZQViA3LEFFMSwiWyIiQUQzIiJdIiwwLTQwMCw3LDQ1DQpDbG9zZWQsNS8xMi8yMDI2IDEyOjAyLDUvMTIvMjAyNiAyMTozMixLMzNBLCxDMTAwLEFINCwiWyIiQUg3IiJdIiwxMjAwLCwNCkNsb3NlZCw1LzExLzIwMjYgMTI6MzcsNS8xMi8yMDI2IDIxOjIyLE9VVEtBU1Q5OSwxLTUwOSxMVUgtNzIsS3VydGggdG8gQ09sZCBFLVcsIlsiIkt1cnRoIHRvIENvbGQgRS13IiJdIiw3MDAsLA0KQ2xvc2VkLDUvMTIvMjAyNiAxMjo1NCwsQzMxQSxCIDItMixDMTAwLEFINSwiWyIiQUg2IiJdIiwyMDAwLDEsMTUNCkNsb3NlZCw1LzEzLzIwMjYgMTU6NDgsLEs0MSwyLUZlYixHaG9zdCBYLEFINiwiWyIiQUk0IiIsIiJBSTUiIiwiIkFJNiIiXSIsMTUwMC0zMDAwLDE1LDE1DQpDbG9zZWQsNS8xMi8yMDI2IDE0OjE5LCxZMTEsYSAyLTRCTixTa3lkaW8sQUg5LCJbIiJBSDkiIl0iLFNGQy0zMDAsMSwxMQ0KQ2xvc2VkLDUvMTIvMjAyNiAxOTozNywsWTMyQSxDIGNvIDItNCBJTixTa3lkaW8sQUg5LCJbIiJBaDYiIiwiIkFpNCIiLCIiQWk3IiIsIiJBaDkiIl0iLDUwMCwxLDE1DQpDbG9zZWQsNS8xMy8yMDI2IDg6MDAsNS8xMy8yMDI2IDg6MDAsUTQ3LFRGIFNVU1QsU2t5ZGlvLE43LCJbIiJONyIiXSIsMzAtMjAwIEFHTCwxLDI1DQpDbG9zZWQsNS8xMi8yMDI2IDE5OjU1LDUvMTIvMjAyNiAyMToyMSxEcmF1Z3IgNywsR2hvc3QgWCxBQzcsIlsiIkFDNCIiLCIiQUMxIiIsIiJBQjMiIiwiIkFCNiIiLCIiQUIyIiIsIiJBQjEiIiwiIkFHMSIiLCIiQUcyIiIsIiJBRzMiIiwiIkFHNCIiLCIiQUc1IiIsIiJBRzYiIiwiIkFHNyIiLCIiQUc4IiIsIiJBRzkiIiwiIkFIMSIiLCIiQUg0IiIsIiJBSDciIiwiIkFIMiIiLCIiQUg1IiIsIiJBSDgiIl0iLDMwMDAsNiw1MzANCkNsb3NlZCw1LzEyLzIwMjYgMTg6MzUsLFkyMEEsLFNreWRpbyxBSDgsIlsiIkFIOCIiLCIiQUg5IiJdIiw0MDAsMSwzOA0KQ2xvc2VkLDUvMTMvMjAyNiAxNTozNyw1LzEzLzIwMjYgMjA6MDAsQzQ0QSwsR2hvc3QgWCxBSDUsIlsiIkFINS05IiIsIiJBSTQtNyIiXSIsMTgwMC0yNTAwLDM0LDU0MA0KQ2xvc2VkLDUvMTIvMjAyNiAyMjozOSw1LzEzLzIwMjYgMTk6NDksRjcxLCxTa3lkaW8sQUw4LCJbIiJBTDgiIiwiIkFMOSIiLCIiQU03IiJdIiw1MDAsNCw2MA0KQ2xvc2VkLDUvMTQvMjAyNiAxNDo0NSw1LzE0LzIwMjYgMjE6MjksQTEwLCxWRUNUT1IsQUg4LCJbIiJBSDMiIiwiIkFINiIiLCIiQUg4IiIsIiJBSDkiIiwiIkFDMyIiLCIiQUk0IiIsIiJBSTUiIiwiIkFJNyIiLCIiQUk4IiIsIiJBSTkiIiwiIkFEMSIiLCIiQUQyIiIsIiJBRDMiIiwiIkFENSIiLCIiQUQ2IiJdIiwxNTAwLTMwMDAsNywiMSwyMDAiDQpDbG9zZWQsNS8xMy8yMDI2IDIzOjAxLCxZNDBBLCxHaG9zdCBYLEFEMSwiWyIiQUMzIiIsIiJBSDgiIiwiIkFIOSIiXSIsMjUwMCw4LDI0MA0KQ2xvc2VkLDUvMTMvMjAyNiAwOjEzLCxGODEsLFNreWRpbyxBQTIsIlsiIkFBMiIiXSIsNTAwLCwNCkNsb3NlZCw1LzEzLzIwMjYgNjoxNyw1LzEzLzIwMjYgMTk6MzAsRjgwLCxTa3lkaW8sQUM0LCJbIiJBQzQiIl0iLDUwMCwsDQpDbG9zZWQsNS8xMy8yMDI2IDg6MTAsLEw2NSwsU2t5ZGlvLEFINSBBSDYsIlsiIkFINSIiXSIsNTAwLDEsMjANCkNsb3NlZCw1LzEzLzIwMjYgOTowMyw1LzEzLzIwMjYgMjM6NDcsWTQwQixMVVMgUExUIDItNCxHaG9zdCBYLEFDMywiWyIiQUQxIiIsIiJBRDIiIiwiIkFEMyIiXSIsMTUwMC0zMDAwLDI1LCIxLDAwMCINCkNsb3NlZCw1LzEzLzIwMjYgOToyNSw1LzEzLzIwMjYgMTk6MzMsWTMyQSxDIGNvIDItNCBJTixTa3lkaW8sQUkxLCJbIiJBRDEiIiwiIkFDMyIiLCIiQUk3IiIsIiJBSDkiIl0iLDUwMCwxLDMwDQpDbG9zZWQsNS8xMy8yMDI2IDEwOjAwLDUvMTMvMjAyNiAxODoyOSxTcGVjdGVyIDcsLFNreWRpbyxBSDksIlsiIkFIOSIiLCIiQUg4IiIsIiJBSDMiIiwiIkFJNyIiLCIiQUQxIiJdIiw1MDAsNiwxOTANCkNsb3NlZCw1LzEzLzIwMjYgMTA6MDAsNS8xMy8yMDI2IDE2OjUwLEJhbnNoZWUgMiwsRlBWIDEwLEFINiwiWyIiQUg2IiIsIiJBSTQiIiwiIkFJNSIiLCIiQUk3IiIsIiJBSTgiIiwiIkFEMSIiLCIiQUQyIiJdIiw1MDAsMTAsMTgwDQpDbG9zZWQsNS8xMy8yMDI2IDExOjAwLDUvMTMvMjAyNiAxNToyNSxEcmF1Z3IgNywsR2hvc3QgWCxBQzcsIlsiIkFDMSIiLCIiQUM0IiIsIiJBQjEiIiwiIkFCMiIiLCIiQUIzIiIsIiJBQjYiIiwiIkFHMSIiLCIiQUcyIiIsIiJBRzMiIiwiIkFHNCIiLCIiQUc1IiIsIiJBRzYiIiwiIkFHNyIiLCIiQUc4IiIsIiJBRzkiIiwiIkFIMSIiLCIiQUgyIiIsIiJBSDQiIiwiIkFINSIiLCIiQUg3IiIsIiJBSDgiIl0iLDMwMDAsNCwyMTUNCkNsb3NlZCw1LzEzLzIwMjYgMTA6MjQsLEMyMUEsLFNreWRpbyxBSDQsIlsiIkFINCIiXSIsNTAwLCwNCkNsb3NlZCw1LzEzLzIwMjYgMTU6MTMsNS8xMy8yMDI2IDE5OjQxLEY4MCwsU2t5ZGlvLEFDMSwiWyIiQUMxIiJdIiw1MDAsLA0KQ2xvc2VkLDUvMTMvMjAyNiAxNTo0MSw1LzEzLzIwMjYgMTk6MzYsSzIyLEZlYi0zMCxTa3lkaW8sQUk1LCJbIiJBSTYiIl0iLDUwMCwxLDEwDQpDbG9zZWQsNS8xMy8yMDI2IDE3OjQ1LDUvMTMvMjAyNiAxODozNixGODIsLFNreWRpbyxBQzEsIlsiIkFDMSIiXSIsNTAwLDEsMzANCkNsb3NlZCw1LzEzLzIwMjYgMTg6MzAsLEw4MSxBIENPIExTQixTa3lkaW8sQUc0LCJbIiJBRzQiIl0iLDUwMCwsDQpDbG9zZWQsNS8xMy8yMDI2IDIxOjAxLCxEcmF1Z3IgNyxISEMgMS01MDksR2hvc3QgWCxBQzcsIlsiIkFHNCIiLCIiQUc1IiIsIiJhZzYiIiwiImFnNyIiLCIiYWc4IiIsIiJhZzkiIiwiImFoNCIiLCIiYWg3IiIsIiJhYzEiIiwiImFjNCIiLCIiYWIxIiIsIiJhYjIiIiwiImFiMyIiLCIiYWI2IiJdIiwxNTAwLTMwMDAsMywyMDANCkNsb3NlZCw1LzE0LzIwMjYgMTg6NDIsNS8xNS8yMDI2IDE2OjUwLEsxMSwsU2t5ZGlvLEFJNSwiWyIiQUk2IiJdIixTRkMtNTAwLDEsMTANCkNsb3NlZCw1LzEzLzIwMjYgOTowMywsWTQwQiwsR2hvc3QgWCxBQzMsIlsiIkFEMSIiLCIiQUQyIiIsIiJBRDMiIl0iLDE1MDAtMzAwMCwxOSw5MDANCkNsb3NlZCw1LzE0LzIwMjYgODozMCwsT1VUS0FTVDk5LCxNYW5uZWQsQUMxLCJbIiJBQzEiIiwiIkFDNCIiLCIiQUg0IiIsIiJBSDUiIiwiIkFINyIiLCIiQUg4IiIsIiJBRzMiIiwiIkFHNiIiLCIiQUc5IiIsIiJBQjMiIiwiIkFCNiIiLCIiQUI5IiJdIiw1MDAsLA0KQ2xvc2VkLDUvMTQvMjAyNiAxMzozMCwsQzQ0LCxHaG9zdCBYLEFJOCwiWyIiQUg5IiIsIiJBSTQiIiwiIkFJNSIiLCIiQUk2IiIsIiJBSTciIiwiIkFJOCIiLCIiQUk5IiIsIiJBRDEiIiwiIkFEMiIiLCIiQUQzIiJdIiwxNTAwLTMwMDAsMTIsNzIwDQpDbG9zZWQsNS8xNC8yMDI2IDY6NTgsLFk0MEIsTFVTIFBMVCAyLTQsR2hvc3QgWCxBQzMsIlsiIkFEMSIiLCIiQUQyIiIsIiJBRDMiIl0iLDE1MDAtMzAwMCwxNCw2MA0KQ2xvc2VkLDUvMTQvMjAyNiA3OjExLCxTcGVjdHJlIDcsSEhDIDEtNTA5IE1ERUMsU2t5ZGlvLEFEMiwiWyIiQUQxIiIsIiJBRDQiIiwiIkFENSIiLCIiQUk3IiIsIiJBSTgiIl0iLDUwMCw0LDYwDQpDbG9zZWQsNS8xNC8yMDI2IDc6MjgsLEJhbnNoZWUgMSxISEMgMS01MDksRlBWIDMsYWk5LCJbIiJhaDYiIiwiImFoOSIiLCIiYWk0IiIsIiJhaTciIiwiImFpNSIiLCIiYWk4IiIsIiJhaTkiIl0iLDUwMCw2LDkwDQpDbG9zZWQsNS8xNC8yMDI2IDc6MzEsLFNwZWN0cmUgNyxISEMgMS01MDksU2t5ZGlvLGFkMiwiWyIiYWQxIiIsIiJhZDQiIiwiImFkNSIiLCIiYWk3IiIsIiJhaTgiIl0iLDUwMCwsDQpDbG9zZWQsNS8xNC8yMDI2IDExOjMwLCxHYXRvciwsTWFubmVkLEFEMywiWyIiQUQzIiIsIiJBRDYiIiwiIkFFMSIiLCIiQUU0IiIsIiJBRTciIl0iLDIwMCwsDQpDbG9zZWQsNS8xNC8yMDI2IDk6MDcsLEM2NkEsMi1GZWIsU2t5ZGlvLEFEMiwiWyIiQUQzIiJdIiwzMDAsMSw5DQpDbG9zZWQsNS8xNC8yMDI2IDIzOjAwLCxDMjNBLCxDMTAwLEFEMSwiWyIiQUQyIiIsIiJBRDMiIl0iLDE1MDAtMzAwMCwxMCwxMjANCkNsb3NlZCw1LzE0LzIwMjYgMTE6MDQsLERyYXVnciA3LCxHaG9zdCBYLEFDNywiWyIiQUM0IiIsIiJBQzEiIiwiIkFCMSIiLCIiQUIyIiIsIiJBQjMiIiwiIkFCNCIiLCIiQUI1IiIsIiJBQjYiIiwiIkFDMyIiLCIiQUciIiwiIkFIIiIsIiJBSSIiLCIiQUQiIl0iLDMwMDAsMywxODkNCkNsb3NlZCw1LzE0LzIwMjYgMTI6MTAsLEExNixNRlJDLEdob3N0IFgsQUg1LCJbIiJBSDQiIl0iLDI1MDAsLA0KQ2xvc2VkLDUvMTQvMjAyNiAxMjoyMCwsUDNCLCxTa3lkaW8sQVA3LCJbIiJBSTUiIiwiIkFJNyIiLCIiQUk4IiIsIiJBUDciIl0iLDUwMCw0LDYwDQpDbG9zZWQsNS8xNC8yMDI2IDEyOjI3LDUvMTQvMjAyNiAxODowNixZMjBBLEIgMi00IElOLFNreWRpbyxBRDEsIlsiIkFEMiIiLCIiQUQ0IiIsIiJBRDUiIl0iLDUwMCwxLDgNCkNsb3NlZCw1LzE0LzIwMjYgMTI6NDgsLEszMUIsMi1GZWIsU2t5ZGlvLEFHNSwiWyIiQUc1IiJdIiwyMDAsMSw0MA0KQ2xvc2VkLDUvMTQvMjAyNiAxMzoyNCwsQzMyQixCIDItMixTa3lkaW8sQUQyLCJbIiJBRDMiIl0iLDIwMCwxLDEwDQpDbG9zZWQsNS8xNC8yMDI2IDEzOjUyLCxCYW5zaGVlIDIsSEhDIDEtNTA5LEZQViAxMCxBRDMsIlsiIkFEMyIiLCIiQUQyIiJdIiw1MDAsMiwxNQ0KQ2xvc2VkLDUvMTQvMjAyNiAxNDoxNiwsRjgyLCxTa3lkaW8sQUg3LCJbIiJBSDciIl0iLDI1MCwsDQpDbG9zZWQsNS8xNC8yMDI2IDE0OjM2LCxMMDJOLFRGIFNVU1QsUlEtMjhBLEFHNSwiWyIiQUc1IiJdIiw1MDAsMSwzNg0KQ2xvc2VkLDUvMTQvMjAyNiAxNTozNCw1LzE0LzIwMjYgMjM6MDIsSzQxLCxHaG9zdCBYLEFJNSwiWyIiQUk2LCBBSTYgQUk5LCBBSiA0IEFKIDUgQUo3IEFKOCIiXSIsMTUwMC0zMDAwLDUsMzAwDQpDbG9zZWQsNS8xNC8yMDI2IDE1OjU3LCxTUEVDVEVSIDcsLFNreWRpbyxNNiwiWyIiTjQiIiwiIk43IiIsIiJNOSIiXSIsNTAwLDQsNDANCkNsb3NlZCw1LzE0LzIwMjYgMTY6MzMsNS8xNC8yMDI2IDE4OjA3LEM2NiwsU2t5ZGlvLCJBRDIsIEFEMyIsIlsiIkFEIDIiIl0iLDMwMCwxLDE1DQpDbG9zZWQsNS8xNC8yMDI2IDE3OjIyLCxPVVRLQVNUNjAsNS1KYW4sTWFubmVkLEQ2LCJbIiJBQzEgQUM0IEFIMS05IEFHIDEtOSBBQiAxLTkgQUk3LTkgQUQgMS0zIiJdIiw1MDAsLA0KQ2xvc2VkLDUvMTQvMjAyNiAxNzoyMCw1LzE0LzIwMjYgMTg6MzYsWTQwQSwsR2hvc3QgWCxBRDIsIlsiIkFEMyIiLCIiQUUxIiIsIiJBRTIiIl0iLDE1MDAtMzAwMCwxLDYwDQpDbG9zZWQsNS8xNC8yMDI2IDE3OjQzLDUvMTQvMjAyNiAxODowNSxHSE9TVCAxLCxNQVZJQ0sgM1QsQUMxLCJbIiJBQzEiIiwiIkFDMiIiLCIiQUMzIiIsIiJBQzQiIiwiIkFINCIiLCIiQUg1IiIsIiJBSDYiIiwiIkFINyIiLCIiQUg4IiIsIiJBSDkiIiwiIkFCMyIiLCIiQUI2IiJdIiw1MDAsMSwyNA0KQ2xvc2VkLDUvMTQvMjAyNiAxODoxOCw1LzE0LzIwMjYgMTg6NDcsRjk0LCxTa3lkaW8sQUg3LCJbIiJBSDciIl0iLDMwMCwxLDYwDQpDbG9zZWQsNS8xNC8yMDI2IDE3OjIwLDUvMTQvMjAyNiAyMTowMyxZNDBBLCxHaG9zdCBYLEFEMiwiWyIiQUQzIiIsIiJBRTEiIiwiIkFFMiIiXSIsMTUwMC0zMDAwLDEsNDANCkNsb3NlZCw1LzE0LzIwMjYgMTc6MjAsNS8xNC8yMDI2IDIyOjUyLFk0MEEsLEdob3N0IFgsQUQyLCJbIiJBRDMiIiwiIkFFMSIiLCIiQUUyIiJdIiwxNTAwLTMwMDAsMSw5Nw0KQ2xvc2VkLDUvMTQvMjAyNiAyMTowNSw1LzE1LzIwMjYgMTc6MDIsRjc5LCxTa3lkaW8sQUg2LCJbIiJBSDYiIiwiIkFJNCIiXSIsU0ZDLTUwMCwxLDYwDQpDbG9zZWQsNS8xNS8yMDI2IDE1OjI2LCxBMTBOLCxWRUNUT1IsQUg4LCJbIiJBSDMiIiwiIkFINiIiLCIiQUg4IiIsIiJBSDkiIiwiIkFDMyIiLCIiQUk0IiIsIiJBSTUiIiwiIkFJNyIiLCIiQUk4IiIsIiJBSTkiIiwiIkFEMSIiLCIiQUQyIiIsIiJBRDMiIiwiIkFENSIiLCIiQUQ2IiJdIiwxNTAwLTMwMDAsMTcsIjIsNDAwIg0KQ2xvc2VkLDUvMTQvMjAyNiAyMjo1NSwsRHJhdWdyIDcsaGhjIDEgNTA5LEdob3N0IFgsYWM3LCJbIiJhYzQiIiwiImFjMSIiLCIiYWIxIiIsIiJhYjIiIiwiImFiMyIiLCIiYWI2IiIsIiJhZzEiIiwiImFnMiIiLCIiYWczIiIsIiJhZzQiIiwiImFnNiIiLCIiYWc3IiIsIiJhZzgiIiwiImFnOSIiLCIiQUg0IiIsIiJBSDUiIiwiIkFINyIiLCIiQUg4IiJdIiwxNTAwLTMwMDAsMiw5NQ0KQ2xvc2VkLDUvMTQvMjAyNiAyMjo1Nyw1LzE1LzIwMjYgMTc6MTAsWTMyQSxDIENPIDItNElOLFNreWRpbyxBRTEsIlsiIkFFMSIiLCIiQUUyIiIsIiJBRTQiIiwiIkFlNSIiXSIsU0ZDLTUwMCwsDQpDbG9zZWQsNS8xNC8yMDI2IDIyOjAyLCxDMjJCLCxTa3lkaW8sQUQyLCJbIiJBRDMiIl0iLDQ1MCw2LDkwDQpDbG9zZWQsNS8xNC8yMDI2IDIyOjI2LDUvMTQvMjAyNiAyMjo1MyxMMk4sLFNreWRpbyxBRzUsIlsiIkFHNSIiXSIsNDUwLDEsMzANCkNsb3NlZCw1LzE0LzIwMjYgMjE6MjYsNS8xNS8yMDI2IDE3OjEyLEY4MCwsU2t5ZGlvLEFINywiWyIiQUg3IiJdIixTRkMtNTAwLCwNCkNsb3NlZCw1LzE1LzIwMjYgMTQ6MzAsNS8xNS8yMDI2IDIxOjI2LFk0MEIsLEdob3N0IFgsQUQyLCJbIiJBRDMiIiwiIkFFMSIiLCIiQUUyIiJdIiwxNTAwLTMwMDAsMSw5Nw0KQ2xvc2VkLDUvMTUvMjAyNiAyMzo0MCwsWTIwQixCIENPIDItNCxDMTAwLEFENiwiWyIiQUQ1IiIsIiJBRTQiIiwiIkFFNSIiXSIsMTUwMC0zMDAwLDEsNDENCkNsb3NlZCw1LzE1LzIwMjYgMTowNywsSzQyLCxHaG9zdCBYLEFJOSwiWyIiQUo0IiIsIiJBSjUiIiwiIkFKNyIiLCIiQUo4IiJdIiwxNTAwLTMwMDAsLA0KQ2xvc2VkLDUvMTUvMjAyNiAxMDozMCwsRHJhdWdyIDcsLEdob3N0IFgsQUM3LCJbIiJBQzEiIiwiIkFDNCIiLCIiQUIxIiIsIiJBQjIiIiwiIkFCMyIiLCIiQUI0IiIsIiJBQjUiIiwiIkFCNiIiLCIiQUc0IiIsIiJBRzUiIiwiIkFHNiIiLCIiQUc3IiIsIiJBRzgiIiwiIkFHOSIiLCIiQUg0IiIsIiJBSDciIiwiIkFINSIiLCIiQUg4IiJdIiwzMDAwLDEsNjINCkNsb3NlZCw1LzE1LzIwMjYgODo0MSwsT1VUS0FTVDk5LDEtNSBBVk4sTWFubmVkLEFDMSwiWyIiQUMxIiIsIiJBQzQiIiwiIkFIMSIiLCIiQUgyIiIsIiJBSDMiIiwiIkFINCIiLCIiQUg1IiIsIiJBSDYiIiwiIkFINyIiLCIiQUg4IiIsIiJBSDkiIiwiIkFHMSIiLCIiQUcyIiIsIiJBRzMiIiwiIkFHNCIiLCIiQUc1IiIsIiJBRzYiIiwiIkFHNyIiLCIiQUc4IiIsIiJBRzkiIiwiIkFCMSIiLCIiQUIyIiIsIiJBQjMiIiwiIkFCNCIiLCIiQUI1IiIsIiJBQjYiIiwiIkFCNyIiLCIiQUI4IiIsIiJBQjkiIiwiIkFJNyIiLCIiQUk4IiIsIiJBSTkiIiwiIkFEMSIiLCIiQUQyIiIsIiJBRDMiIl0iLDUwMCwsDQpDbG9zZWQsNS8xNS8yMDI2IDk6MjUsNS8xNS8yMDI2IDE5OjQ3LEY5OSwyNS1NYXksU2t5ZGlvLEFMOSwiWyIiQUw5IiJdIixTRkMgLSAzMDAsMSw2MA0KQ2xvc2VkLDUvMTUvMjAyNiAxMzozMywsWTIxLDItNCBCLkNPLFNreWRpbyxBRDYsIlsiIkFENiIiXSIsMTAwLDEsMTUNCkNsb3NlZCw1LzE1LzIwMjYgMTU6MzcsNS8xNS8yMDI2IDE3OjE5LEJhbnNoZWUgMSwsTWF2aWMsQUQzLCJbIiJBRDIiIl0iLFNGQy01MDAsMSwxMA0KQ2xvc2VkLDUvMTUvMjAyNiAxNTo1NSw1LzE1LzIwMjYgMTc6MzksWTIxLDItNCBCIENPLEMxMDAsQUQzLCJbIiJBRDEgQUQgNCBBRDYiIl0iLFNGQyAtIDEwMCwxLDkyDQpDbG9zZWQsNS8xNS8yMDI2IDE4OjU5LDUvMTUvMjAyNiAyMjoyOSxZNDBCLCIyLTQsIExVUyBQTFQiLEdob3N0IFgsQUQ2LCJbIiJBRDMiIiwiIkFFMSIiLCIiQUU0IiJdIiwxNTAwLTMwMDAsLA0KQ2xvc2VkLDUvMTYvMjAyNiAyMzo0NCwsWTQwQiwiMi00LCBMVVMgUExUIixHaG9zdCBYLEFFMSwiWyIiQUUyIiJdIiwyNTAwLCwNCkNsb3NlZCw1LzE2LzIwMjYgMzowNCwsWTIxLDQtRmViLEMxMDAsQUUxLCJbIiJBRTIiIl0iLDMwMCwxLDYwDQpDbG9zZWQsNS8xNi8yMDI2IDM6MDMsLFNQRUNUUkUgNyxoaGMgMS01MDksU2t5ZGlvLGozLCJbIiJwOCIiLCIicDkiIiwiImozIiIsIiJxNyIiLCIiazEiIl0iLDUwMCw0LDkwDQpDbG9zZWQsNS8xNi8yMDI2IDM6MjEsLFNQRUNUUkUgNyxoaGMgMS01MDksVFNUT1JNLFA4LCJbIiJQOSIiLCIiSjMiIiwiIlE3IiIsIiJLMSIiXSIsNTAwLDQsOTANCkNsb3NlZCw1LzE2LzIwMjYgNDozNCwsQzIwQSwyLUZlYixDMTAwLFE3LCJbIiJRNyIiLCIiSzEiIiwiIkozIiIsIiJQOSIiXSIsMTUwMC0zMDAwLDEsNjANCkNsb3NlZCw1LzE2LzIwMjYgNTo1Miw1LzE2LzIwMjYgMTk6NTksQzQ0LCxHaG9zdCBYLFE3LCJbIiJLMSIiLCIiSjMiIiwiIlA5IiIsIiJQNiIiXSIsSGlnaCwxLDYwDQpDbG9zZWQsNS8xNi8yMDI2IDY6MzYsNS8xNi8yMDI2IDE2OjQ2LEMyMUEsLFNreWRpbyxQOCwiWyIicDkiIl0iLExvdywsDQpDbG9zZWQsNS8xNi8yMDI2IDY6MTUsNS8xNi8yMDI2IDE2OjU2LEMyMEEsLEMxMDAsUTcsIlsiIlE3IiIsIiJLMSIiLCIiSjMiIiwiIlA5IiJdIixIaWdoLCwNCkNsb3NlZCw1LzE2LzIwMjYgODowMywsRjcwLEEgNS0yNSxTa3lkaW8sQUg5LCJbIiJBSDkiIl0iLDUwMCwxLDMwDQpDbG9zZWQsNS8xNi8yMDI2IDg6MjYsLE9VVEtBU1QgMDAsMS01IEFWTSxNYW5uZWQsUjM4MDQsIlsiIlAxIiIsIiJQMiIiLCIiUDMiIiwiIlA0IiIsIiJQNSIiLCIiUDYiIiwiIlA3IiIsIiJQOCIiLCIiUDkiIiwiIkoxIiIsIiJKMiIiLCIiSjMiIiwiIko0IiIsIiJKNSIiLCIiSjYiIiwiIko3IiIsIiJKOCIiLCIiSjkiIiwiIksxIiIsIiJLMiIiLCIiSzMiIiwiIks0IiIsIiJLNSIiLCIiSzYiIiwiIks3IiIsIiJLOCIiLCIiSzkiIl0iLDUwMCwsDQpDbG9zZWQsNS8xNi8yMDI2IDk6MTUsNS8xNi8yMDI2IDEwOjQ5LEsgNDIsVEYzLEdob3N0IFgsSzEsIlsiIkoyIiIsIiJQOCIiLCIiUDQiIiwiInA1IiIsIiJQNyIiXSIsc2ZjLTMwMDAsMSw2MA0KQ2xvc2VkLDUvMTYvMjAyNiA5OjUyLCxZMTIsVEYyLFNreWRpbyxBRTIsIlsiIkFFMiIiXSIsNTAwLCwNCkNsb3NlZCw1LzE2LzIwMjYgMTA6MDEsLFk0MEIsTFVTIFBMVCxHaG9zdCB4LEFFMSwiWyIiQUUyIiJdIiwyNTAwLCwNCkNsb3NlZCw1LzE2LzIwMjYgMTE6MDYsNS8xNi8yMDI2IDY6MzksQkFOU0hFRSAyLCxGUFYgMTAsUDUsIlsiInA2IiIsIiJwOCIiLCIicDkiIiwiImozIiIsIiJxNyIiLCIiazEiIl0iLExvdywxMCwxODANCkNsb3NlZCw1LzE2LzIwMjYgMTE6MTYsLEsxMUIsRmViLTMwLEMxMDAsUDgsIlsiInA5IiJdIixzZmMtNTAwLDEsMzANCkNsb3NlZCw1LzE2LzIwMjYgMTI6MTUsLEs0MSwsR2hvc3QgWCxKMywiWyIiUDUiIiwiIlA2IiIsIiJQOCIiLCIiUDkiIl0iLEhpZ2gsMyw2MA0KQ2xvc2VkLDUvMTYvMjAyNiAxMjozNyw1LzE2LzIwMjYgMjE6MjAsSzIwLEIuQ08gMi0zMCxTa3lkaW8sSjIsIlsiInA0IiIsIiJwNSIiLCIicDciIiwiInA4IiJdIixMb3csMyw5MA0KQ2xvc2VkLDUvMTYvMjAyNiAxMzowNSwsQzMyQiwsQzEwMCxQOSwiWyIiUDgiIl0iLDE1MDAsMSwyMA0KQ2xvc2VkLDUvMTYvMjAyNiAyMjowMCwsU3BlY3RlciAyLCxUU1RPUk0scDUsIlsiInA2IiIsIiJwNyIiLCIicDgiIiwiInA5IiIsIiJxNyIiLCIiajIiIiwiImozIiIsIiJrMSIiXSIsTG93LDEsMjANCkNsb3NlZCw1LzE2LzIwMjYgMTQ6NTgsNS8xNi8yMDI2IDE2OjUyLFkxMSxBIENPIDItNCxSUS0yOEEsSjMsIlsiIko1IiIsIiJKNiIiXSIsTG93LDIsMjANCkNsb3NlZCw1LzE2LzIwMjYgMTU6MTUsNS8xNi8yMDI2IDE3OjU2LEExMCxtZnJjLFZlY3RvcixRNywiWyIiRTEtOSIiLCIiRjEsIEYyLCBGNCIiLCIiTDQsIEw3LCBMOCIiLCIiSyAxLTkiIiwiIkQxLTkiIiwiIkoyLCBKMyBKNSwgSjYsIEo4LCBKOSIiLCIiUTQsIFE3LCBROCIiLCIiUDEtOSIiLCIiSTUsIEk4LCBJOSwgSTQsIEk3IiIsIiJONSwgTjYsTjgsOSIiLCIiQzEtNiIiLCIiSDEtNiIiXSIsSGlnaCwxLDE1MA0KQ2xvc2VkLDUvMTYvMjAyNiAxNzowNyw1LzE2LzIwMjYgMjI6MjYsWTQwQSwyLTQgTFVTLEdob3N0IFgsSzQsIlsiIks0IiIsIiJKNSIiLCIiSjYiIiwiIko4IiIsIiJKOSIiXSIsSGlnaCwxLDIyNA0KQ2xvc2VkLDUvMTYvMjAyNiAxNzoxMywsSzQxLCxHaG9zdCBYLFA4LCJbIiJQNSIiLCIiUDgiIiwiIlA5IiJdIixIaWdoLDYsMzYwDQpDbG9zZWQsNS8xNi8yMDI2IDE1OjE1LDUvMTYvMjAyNiAxOTo0MyxBMTAsLFZlY3RvcixRNywiWyIiRTEtOSIiLCIiRjEsIEYyLCBGNCIiLCIiTDQsIEw3LCBMOCIiLCIiSyAxLTkiIiwiIkQxLTkiIiwiIkoyLCBKMyBKNSwgSjYsIEo4LCBKOSIiLCIiUTQsIFE3LCBROCIiLCIiUDEtOSIiLCIiSTUsIEk4LCBJOSwgSTQsIEk3IiIsIiJONSwgTjYsTjgsOSIiLCIiQzEtNiIiLCIiSDEtNiIiXSIsSGlnaCwxLDEzMA0KQ2xvc2VkLDUvMTYvMjAyNiAxODoyOSw1LzE2LzIwMjYgMTg6NTMsQzMyLCxDMTAwLFA2LCJbIiJQNiIiXSIsSGlnaCwxLDMwDQpDbG9zZWQsNS8xNi8yMDI2IDE4OjUxLDUvMTYvMjAyNiAyMTowNSxGOTksLFNreWRpbyxBSDcsIlsiIkFINyIiXSIsTG93LDEsNjANCkNsb3NlZCw1LzE2LzIwMjYgMjA6MDAsLE9BVEtBU1QgNjAsLE1hbm5lZCxENiwiWyIiRDEtOSIiLCIiRTEtOSIiLCIiSzItOSIiLCIiSjUtOSIiXSIsTG93LCwNCkNsb3NlZCw1LzE3LzIwMjYgNTowMCwsQzIxYSwsQzEwMCxLMSwiWyIiSzQsSjYsSjMiIl0iLEhpZ2gsNCw2MA0KQ2xvc2VkLDUvMTYvMjAyNiAyMzoxNywsQTEyLE1mcmMsR2hvc3QgWCxRNywiWyIiRTEiIiwiIkUyIiIsIiJFNCIiLCIiRTMiIiwiIkU1IiIsIiJFNiIiLCIiRTciIiwiIkU4IiIsIiJFOSIiLCIiSzEiIiwiIksyIiIsIiJLMyIiLCIiSzQiIiwiIks1IiIsIiJLNiIiLCIiSzciIiwiIks4IiIsIiJLOSIiLCIiUDEiIiwiIlAyIiIsIiJQMyIiLCIiUDQiIiwiIlA1IiIsIiJQNiIiLCIiUDciIiwiIlA4IiIsIiJQOSIiLCIiSjEiIiwiIkoyIiIsIiJKMyIiLCIiSjQiIiwiIko2IiIsIiJKNyIiLCIiSjUiIiwiIko4IiIsIiJKOSIiLCIiRjEiIiwiIkYyIiIsIiJGNCIiLCIiTDQiIiwiIkw3IiIsIiJMOCIiLCIiUTQiIiwiIlE3IiIsIiJROCIiLCIiRDEiIiwiIkQyIiIsIiJEMyIiLCIiRDQiIiwiIkQ1IiIsIiJENiIiLCIiQzEiIiwiIkMyIiIsIiJDMyIiLCIiQzQiIiwiIkM1IiIsIiJDNiIiLCIiSTQiIiwiIkk1IiIsIiJJNiIiLCIiSTciIiwiIkk4IiIsIiJIMSIiLCIiSDIiIiwiIkgzIiIsIiJINCIiLCIiSDUiIiwiIkg2IiIsIiJONSIiLCIiTjYiIiwiIk43IiIsIiJOOCIiXSIsSGlnaCwsDQpDbG9zZWQsNS8xNi8yMDI2IDE3OjA3LCxZNDBBLCxHaG9zdCBYLEs0LCJbIiJLNCIiLCIiSjUiIiwiIko2IiIsIiJKOCIiLCIiSjkiIl0iLEhpZ2gsNCwyNDANCkNsb3NlZCw1LzE2LzIwMjYgMjI6NTEsLFkyMywsQzEwMCxLNywiWyIiSjUsSjYsSjcsSjgsSjkiIl0iLEhpZ2gsMSwzNA0KQ2xvc2VkLDUvMTcvMjAyNiAwOjI3LCxZMzJhLEMgY28gMi00aW4sU2t5ZGlvLEo2LCJbIiJKNSIiLCIiSjYiIiwiIko4IiIsIiJKOSIiXSIsTG93LDIsNjANCkNsb3NlZCw1LzE3LzIwMjYgMjM6MzgsLEY3OSwsU2t5ZGlvLFE0LCJbIiJRNCIiXSIsTG93LCwNCkNsb3NlZCw1LzE3LzIwMjYgMToxOCwsRjgwLFRGIEZTLFNreWRpbyxQOSwiWyIicDkiIl0iLExvdywxLDMwDQpDbG9zZWQsNS8xNy8yMDI2IDc6MzQsLEY4MCxURiBGUyxTa3lkaW8sUDksIlsiInA5IiJdIixMb3csLA0KQ2xvc2VkLDUvMTcvMjAyNiA5OjI4LCxPVVRLQVNUOTksMS01IEFWTixNYW5uZWQsUjM4MDQsIlsiIlAxIiIsIiJQMiIiLCIiUDMiIiwiIlA0IiIsIiJQNSIiLCIiUDYiIiwiIlA3IiIsIiJQOCIiLCIiUDkiIiwiIkoxIiIsIiJKMiIiLCIiSjMiIiwiIko0IiIsIiJKNSIiLCIiSjYiIiwiIko3IiIsIiJKOCIiLCIiSjkiIiwiIksxIiIsIiJLMiIiLCIiSzMiIiwiIks0IiIsIiJLNSIiLCIiSzYiIiwiIks3IiIsIiJLOCIiLCIiSzkiIiwiIlE0IiIsIiJRNyIiLCIiRTEtOSBGMS05IiJdIixMb3csLA0KQ2xvc2VkLDUvMTcvMjAyNiAxMDoyMSw1LzE3LzIwMjYgMTY6NTksU3BlY3RyZSA3LCJISEMsIDEtNTA5dGgiLFRTVE9STSxQNywiWyIiUDgiIiwiIlA5IiIsIiJKMiIiLCIiSjMiIiwiIlA1IiIsIiJQNiIiXSIsTG93IDUwMCw4LDI0MA0KQ2xvc2VkLDUvMTcvMjAyNiAxMDoyOSw1LzE3LzIwMjYgMTU6MDIsRHJhdWdyIDcsIkhIQywgMS01MDl0aCIsVmVjdG9yLFA3LCJbIiJQOCIiLCIiUDkiIiwiIkoyIiIsIiJKMyIiLCIiSzEiIiwiIko1IiIsIiJKNiIiXSIsSGlnaCAxNTAwLTMwMDAsMywxMjUNCkNsb3NlZCw1LzE3LzIwMjYgMTA6MzEsNS8xNy8yMDI2IDE3OjQ2LEJhbnNoZWUgMiwiSEhDLCAxLTUwOXRoIixGUFYgMTAsUDYsIlsiIlA2IiIsIiJRNCIiLCIiUDUiIiwiIlA4IiIsIiJQOSIiLCIiUDciIl0iLExvdyA1MDAsNSw3MA0KQ2xvc2VkLDUvMTgvMjAyNiA5OjAwLCxESUFNT05EQkFDSyAwNSw1LUphbixNYW5uZWQsUDEsIlsiIlA1IiIsIiJQOSIiLCIiUDYiIiwiIlE0IiIsIiJRNyIiXSIsTG93IDUwMCwsDQpDbG9zZWQsNS8xNy8yMDI2IDE0OjQ1LDUvMTcvMjAyNiAyMzowMSxZMjEsLEMxMDAsSjksIlsiIko5IiIsIiJKOCIiXSIsSGlnaCAxNTAwLTMwMDAsMywxMDANCkNsb3NlZCw1LzE3LzIwMjYgMjA6MDAsLE9VVEtBU1QgNjAsLE1hbm5lZCxBMSwiWyIiRDEtOSIiLCIiRTEtOSIiLCIiUDEtOSIiLCIiSjEtOSIiLCIiSzEtOSIiLCIiUTEsNCw3IiIsIiJPNSw2LDgsOSIiXSIsTG93IDUwMCwsDQpDbG9zZWQsNS8xNy8yMDI2IDE1OjQzLCxLMjIsLFNreWRpbyxQMiwiWyIiUDgsIFAyIiJdIixMb3cgNTAwLCwNCkNsb3NlZCw1LzE3LzIwMjYgMTY6MDksNS8xNy8yMDI2IDIwOjUwLEw4MSxBIENPIExTRCxTa3lkaW8sUDYsIlsiIlA2IiJdIixMb3cgNTAwLCwNCkNsb3NlZCw1LzE3LzIwMjYgMTY6MjQsLFk0MEIsIjItNCwgTFVTIFBMVCIsR2hvc3QgWCxKNiwiWyIiSjQsIDUsNiw3LDgsOSIiXSIsSGlnaCAxNTAwLTMwMDAsLA0KQ2xvc2VkLDUvMTcvMjAyNiAxNjoyNywsSzEzQixBQ08gMjMwLEMxMDAsUDgsIlsiIlAxIiIsIiJQMiIiLCIiUDQiIiwiIlA1IiJdIixIaWdoIDE1MDAtMzAwMCwsDQpDbG9zZWQsNS8xOC8yMDI2IDU6MDAsLFk0MEIsLEdob3N0IFgsSjYsIlsiIko0LCA1LDYsNyw4LDkiIl0iLEhpZ2ggMTUwMC0zMDAwLCwNCkNsb3NlZCw1LzE4LzIwMjYgMTc6MDAsLFk0MEIsLEdob3N0IFgsSjYsIlsiIko0LCA1LDYsNyw4LDkiIl0iLEhpZ2ggMTUwMC0zMDAwLCwNCkNsb3NlZCw1LzE4LzIwMjYgODoyMCw1LzE4LzIwMjYgMTQ6MTcsSzQxLFRGMyBEIENPLEdob3N0IFgsSjMsIlsiIkoyIiIsIiJQMSIiLCIiUDQiIiwiIlA1IiIsIiJQNyIiLCIiUDgiIl0iLEhpZ2ggMTUwMC0zMDAwLDUsMzAwDQpDbG9zZWQsNS8xNy8yMDI2IDE0OjQ1LDUvMTcvMjAyNiAyMzowMixZMjEsLFNreWRpbyxKOSwiWyIiSjkiIiwiIko4IiJdIixMb3cgNTAwLDIsOA0KQ2xvc2VkLDUvMTcvMjAyNiAxOToxMSw1LzE3LzIwMjYgMTE6MzIsQzIxLCxDMTAwLEsxLCJbIiJLNCxKMyxKNiIiXSIsSGlnaCAxNTAwLTMwMDAsMyw5MA0KQ2xvc2VkLDUvMTcvMjAyNiAyMDo0NCw1LzE3LzIwMjYgMjM6NDksQkFLRVIgMzIsLERHMSBNQVZJQ0ssQUMxLCJbIiJBQzEsMiw0LDUiIl0iLExvdyA1MDAsMSwzMA0KQ2xvc2VkLDUvMTcvMjAyNiAyMToyMCwsRjcwLCxTa3lkaW8sSjMsIlsiIkozIiJdIixMb3cgNTAwLDE0LDQ0MA0KQ2xvc2VkLDUvMTcvMjAyNiAyMToyOCw1LzE3LzIwMjYgMjI6MzYsQzMwLEIgY28gMi0ySU4sQzEwMCxQNiwiWyIiUDUiIl0iLEhpZ2ggMTUwMC0zMDAwLDEsMzkNCkNsb3NlZCw1LzE4LzIwMjYgNzoyNCwsQTEwLEEgMi00IElOLFNreWRpbyxKNSwiWyIiSjUiIl0iLExvdyA1MDAsMSwyMA0KQ2xvc2VkLDUvMTgvMjAyNiA3OjAwLCxGNzAsLFNreWRpbyxKMywiWyIiSjMiIl0iLExvdyA1MDAsMyw5MA0KQ2xvc2VkLDUvMTgvMjAyNiA4OjM2LDUvMTgvMjAyNiAxNDoxNCxTUEVDVEVSIDcsLERKSSBNQVZJSyxPOSwiWyIiTzYiIiwiIlA2IiIsIiJQNyIiLCIiUDQiIiwiIlA1IiJdIiw1MDAsLA0KQ2xvc2VkLDUvMTgvMjAyNiAxMTowMCw1LzE4LzIwMjYgMTQ6NDQsU1BFQ1RFUiA3LCxUU1RPUk0sTzksIlsiIk82LCBQNiwgUDcsIFA0IiJdIiw1MDAsLA0KQ2xvc2VkLDUvMTgvMjAyNiAxMzowMCw1LzE4LzIwMjYgMTQ6MzgsNS1KYW4sNS1KYW4sTWFubmVkLEExLCJbIiJONiIiLCIiUDQiIiwiIkkxIiIsIiJONyIiXSIsQWRtaW4sLA0KQ2xvc2VkLDUvMTgvMjAyNiAxMTowMSw1LzE4LzIwMjYgMTQ6MTUsWTQwQSwyLTQgTFVTIFBMVCxHaG9zdCBYLEo2LCJbIiJKNCIiLCIiajUiIiwiImo2IiIsIiJqNyIiLCIiajgiIiwiImo5IiJdIixIaWdoIDE1MDAtMzAwMCwyLDExMQ0KQ2xvc2VkLDUvMTgvMjAyNiAxMToxMywsQkFLRVIgMzJCLDEtNTA5LERKSSBNQVZJSyxJNiwiWyIiSTkiIiwiIko0IiIsIiJKNSIiLCIiSjciIiwiIko4IiIsIiJKOSIiXSIsTG93IDUwMCwsDQpDbG9zZWQsNS8xOC8yMDI2IDExOjIyLCxCQU5TSEVFIDEsLEZQViAxMCxPNSwiWyIiTzQiIiwiIk81IiIsIiJPNiIiLCIiTzciIiwiIk84IiIsIiJPOSIiLCIiUDQiIiwiIlA3IiIsIiJQNSIiLCIiUDgiIiwiIlA2IiJdIiw1MDAsMSwxMA0KQ2xvc2VkLDUvMTgvMjAyNiAxMzo0NCwsQkFLRVIgMTcsMS01MDksREpJIE1BVklLLEo3LCJbIiJKOCIiXSIsTG93IDUwMCwxLDIzDQpDbG9zZWQsNS8xOC8yMDI2IDE0OjI1LDUvMTgvMjAyNiAyMTowMixBMTAsTUZSQyBVQVMgUExULEdob3N0IFgsSzcsIlsiIksgMS05IiIsIiJFIDEtOSIiLCIiRDEtOSIiLCIiQzEtNiIiLCIiSTQiIiwiIkk1IiIsIiJJNyIiLCIiSTgiIiwiIkk5IiIsIiJIMS02IiIsIiJONCIiLCIiTiA1IiIsIiJONiIiLCIiTjciIiwiIk44IiIsIiJOOSIiXSIsSGlnaCAxNTAwLTMwMDAsNSwxODENCkNsb3NlZCw1LzE4LzIwMjYgMTQ6NDgsNS8xOC8yMDI2IDE0OjU0LERSQVVHRVIgNywsSGVsaW8gQWlyLEczLCJbIiJIMSxIMiIiXSIsTG93IDUwMCwxLDcNCkNsb3NlZCw1LzE4LzIwMjYgMTQ6NTksNS8xOC8yMDI2IDE3OjE0LEs0MiwyLTMwIElOLEdob3N0IFgsUDgsIlsiIlA0LFA3LE82LE85IiJdIixIaWdoIDE1MDAtMzAwMCwyLDEyMA0KQ2xvc2VkLDUvMTgvMjAyNiAxNTowMyw1LzE4LzIwMjYgMTk6MTYsWTQwQSwiMi00LCBMVVMgUExUIixHaG9zdCBYLEo5LCJbIiJKNyxKOCxKOSxEMSxEMiIiXSIsSGlnaCAxNTAwLTMwMDAsMiw3MQ0KQ2xvc2VkLDUvMTgvMjAyNiAxNToxMSw1LzE4LzIwMjYgMTU6NDUsQzMyLEIgQ08gMjIsQy0xMDAsUDYsIlsiIlA1IiJdIixIaWdoIDE1MDAtMzAwMCwxLDMwDQpDbG9zZWQsNS8xOC8yMDI2IDE2OjM1LDUvMTgvMjAyNiAxNjozNSxMNzAsQlNCLFNreWRpbyxQNiwiWyIiUDYiIl0iLExvdyA1MDAsMSw0OA0KQ2xvc2VkLDUvMTkvMjAyNiA1OjQwLDUvMTkvMjAyNiAxNjowMCxLMjBCLEItMjMwLFNreWRpbyxQNCwiWyIiUDcsIE82LCBPOSIiXSIsTG93IDUwMCwsDQpDbG9zZWQsNS8xOC8yMDI2IDE2OjA3LCxDMzIsQiBDTyAyMixDMTAwLFA2LCJbIiJQNiIiXSIsSGlnaCAxNTAwLTMwMDAsMSwyMA0KQ2xvc2VkLDUvMTgvMjAyNiAxNjozNiw1LzE4LzIwMjYgMjM6MjEsR0hPU1QgMSwxNTAgTUMsTUFWUklDSyAzNCxQNiwiWyIiUDUsUDYsUDgsUDksUTQsUTcsSjMsSzEiIiwiIksyIiJdIixMb3cgNTAwLDQsODANCkNsb3NlZCw1LzIwLzIwMjYgMTc6MjUsLEs0MSwyLTMwIGluLEdob3N0IFgsUDQsIlsiIk80LDUsNiw3LDgsOSIiXSIsSGlnaCAxNTAwLTMwMDAsMTEsNjANCkNsb3NlZCw1LzE4LzIwMjYgMTg6MTMsNS8xOC8yMDI2IDIwOjM1LEM0NCxMVVMgMjIgQk4sR2hvc3QgWCxLMiwiWyIiSzEsUTcsUTgiIl0iLEhpZ2ggMTUwMC0zMDAwLDEsNjANCkNsb3NlZCw1LzE4LzIwMjYgMTk6MDksNS8xOC8yMDI2IDE5OjQ3LEJBS0VSIDE3LDEtNTA5LE1BVklDSyxKNywiWyIiSjgiIl0iLExvdyA1MDAsLA0KQ2xvc2VkLDUvMTgvMjAyNiAxOToyNywsQUJMRSAzNCwxLTUwOSxNQVZJQ0ssTzksIlsiIk82LE85LFA0LFA3IiJdIixMb3cgNTAwLCwNCkNsb3NlZCw1LzE4LzIwMjYgMjA6MzcsLFkzMkEsQyBjbyAyLTQgSU4sU2t5ZGlvLEo3LCJbIiJKNyIiLCIiSjQiIiwiIko1IiIsIiJKOCIiXSIsTG93IDUwMCwxLDMwDQpDbG9zZWQsNS8xOC8yMDI2IDE5OjQ4LCxET0cgMSBFQUdMRSwxLTUwOSxNQVZJQ0ssTzYsIlsiIlA0IiJdIixMb3cgNTAwLDEsMjQNCkNsb3NlZCw1LzE4LzIwMjYgMjA6NTcsLE9VVEtBU1QgNjAsLE1hbm5lZCxBMSwiWyIiRDEtOSwgRTEtOSwgUDEtOSAsIEoxLTksIEsxLTksIFExLDQsNywgTzUsNiw4LDkiIl0iLExvdyA1MDAsLA0KQ2xvc2VkLDUvMTgvMjAyNiAyMDowNSw1LzE4LzIwMjYgMjA6MTYsQzMzLCxTa3lkaW8sUDIsIlsiIlAyIiJdIixMb3cgNTAwLDEsMTANCkNsb3NlZCw1LzE4LzIwMjYgMjE6NDMsLFNwZWN0cmUgNywxLTUwOSxUU1RPUk0sSTgsIlsiIkk1IiIsIiJJNiIiLCIiSTkiIiwiIko3IiIsIiJKOCIiLCIiSjkiIiwiIko2IiIsIiJKNSIiLCIiQzMiIiwiIkMxIiJdIixMb3cgNTAwLDUsNTANCkNsb3NlZCw1LzE4LzIwMjYgMjA6NDksNS8xOC8yMDI2IDIxOjM5LEMzMiwsQzEwMCxQNiwiWyIiUDYiIl0iLEhpZ2ggMTUwMC0zMDAwLDEsMjENCkNsb3NlZCw1LzE4LzIwMjYgMjI6MDgsNS8xOS8yMDI2IDE2OjIxLFk0MEIsIjItNCwgTFVTIFBMVCIsR2hvc3QgWCxKNSwiWyIiSjQsIEk2LzksIEo3LzgiIl0iLEhpZ2ggMTUwMC0zMDAwLDYsMTQyDQpDbG9zZWQsNS8xOC8yMDI2IDIyOjE0LCxGNzksLFNreWRpbyxKMywiWyIiSjMiIl0iLExvdyA1MDAsLA0KQ2xvc2VkLDUvMTkvMjAyNiA2OjMwLCxZMjJBLCIyLTQsIEIgY28iLEMxMDAsRDEsIlsiIkQxIiJdIixIaWdoIDE1MDAtMzAwMCwxLDQ4DQpDbG9zZWQsNS8xOS8yMDI2IDc6MDUsNS8xOS8yMDI2IDE0OjEwLE9VVEtBU1QgOTksMS01IEFWTixNYW5uZWQsUjM4MDQsIlsiIkoxIiIsIiJKMiIiLCIiSjMiIiwiIko0IiIsIiJKNSIiLCIiSjYiIiwiIko3IiIsIiJKOCIiLCIiSjkiIiwiIksxIiIsIiJLMiIiLCIiSzMiIiwiIks0IiIsIiJLNSIiLCIiSzYiIiwiIks4IiIsIiJLOSIiLCIiRTIiIiwiIkUzIiIsIiJFNCIiLCIiRTUiIiwiIkU2IiIsIiJFNyIiLCIiRTgiIiwiIkU5IiJdIixMb3cgNTAwLCwNCkNsb3NlZCw1LzE5LzIwMjYgMTA6MTgsNS8xOS8yMDI2IDE2OjI2LFk2NEIsNC1GZWIsU2t5ZGlvLEo3LCJbIiJKOCIiXSIsTG93IDUwMCwsDQpDbG9zZWQsNS8yMC8yMDI2IDg6MjAsLEY3OSwsU2t5ZGlvLEUxLCJbIiJLNyIiXSIsTG93IDUwMCwsDQpDbG9zZWQsNS8xOS8yMDI2IDEwOjQ0LCxZMjIsMi00IElOLEMxMDAsRDEsIlsiIko3IiIsIiJJOSIiLCIiQzMiIl0iLEhpZ2ggMTUwMC0zMDAwLCwNCkNsb3NlZCw1LzE5LzIwMjYgMTE6MDUsNS8xOS8yMDI2IDE3OjQ2LFNQRUNUUkUgNywxLTUwOSxESkkgTUFWSUssSTksIlsiIkMzIiIsIiJKNyIiLCIiSjgiIiwiIkQxIiIsIiJEMiIiXSIsTG93IDUwMCwzLDE4MA0KQ2xvc2VkLDUvMTkvMjAyNiAxMToxNCwsQmFuc2hlZSAxLCJISEMsIDEtNTA5dGgiLERKSSBNQVZJSyxJOSwiWyIiSTUiIiwiIkk2IiIsIiJJOCIiLCIiSTkiIl0iLExvdyA1MDAsMywxMDANCkNsb3NlZCw1LzIwLzIwMjYgNzo1Miw1LzIwLzIwMjYgMTY6NDgsQTEwTixNRlJDIFVBUyBQTFQsR2hvc3QgWCxKNywiWyIiSjIiIiwiIkozIiIsIiJKNSIiLCIiSjYiIiwiIko3IiIsIiJKOCIiLCIiSjkiIiwiIksxIiIsIiJLMiIiLCIiSzMiIiwiIks0IiIsIiJLNSIiLCIiSzYiIiwiIks3IiIsIiJLOCIiLCIiSzkiIiwiIkUxIiIsIiJFMiIiLCIiRTMiIiwiIkU0IiIsIiJFNSIiLCIiRTYiIiwiIkQxIiIsIiJEMyIiLCIiQzEiIiwiIkMzIiIsIiJJMSIiLCIiSTQiIiwiIkk1IiIsIiJJNyIiLCIiSTgiIiwiIkk5IiIsIiJIMSIiLCIiSDIiIiwiIkgzIiIsIiJINCIiLCIiSDUiIiwiIkg2IiIsIiJONCIiLCIiTjUiIiwiIk42IiIsIiJONyIiLCIiTjgiIiwiIk45IiJdIixIaWdoIDE1MDAtMzAwMCwxLDE2MA0KQ2xvc2VkLDUvMTkvMjAyNiAxMzowNCw1LzE5LzIwMjYgMTY6NDMsWTMyLDItNCBDIENPLFNreWRpbyxJOSwiWyIiSTkiIl0iLExvdyA1MDAsMSwyMA0KQ2xvc2VkLDUvMTkvMjAyNiAxMzowMCw1LzE5LzIwMjYgMTY6MDEsRUFTWSA2Uiw1MDl0aCBISEMsSFlMSU8gQVJJRVMsSDIsIlsiIk80LDUsNiw3LDgsOSIiLCIiUDQiIiwiIlA3IiJdIixMb3cgNTAwLDUsNjgNCkNsb3NlZCw1LzE5LzIwMjYgMTM6NDcsLEJBS0VSIDE3LDEtNTA5LERKSSBNQVZJSyxJOSwiWyIiSjciIiwiIkMzIiIsIiJEMSIiXSIsTG93IDUwMCwxLDIwDQpDbG9zZWQsNS8xOS8yMDI2IDEzOjUzLDUvMTkvMjAyNiAxNzowNixZMjIsMi00IEMgQ08sQzEwMCxKNywiWyIiSTkiIiwiIkk4IiJdIixIaWdoIDE1MDAtMzAwMCwxLDI4DQpDbG9zZWQsNS8xOS8yMDI2IDEzOjU3LDUvMTkvMjAyNiAxNjo1NSxDMzAsQiBDTyAyLTIsU2t5ZGlvLFA2LCJbIiJQOCIiLCIiUDIiIl0iLExvdyA1MDAsLA0KQ2xvc2VkLDUvMTkvMjAyNiAxNDozOCwsQzIyQSxDIDItMiBJTixTa3lkaW8sUDQsIlsiIk82IiJdIixMb3cgNTAwLDEsNw0KQ2xvc2VkLDUvMTkvMjAyNiAxNTowMiw1LzE5LzIwMjYgMTU6NTAsQkFOU0hFRSAxLDEtNTA5LEZQViAxMCxJNSwiWyIiSTUiIiwiIkk2IiIsIiJJOCIiLCIiSTkiIl0iLExvdyA1MDAsMyw2MA0KQ2xvc2VkLDUvMTkvMjAyNiAxNToxOSw1LzE5LzIwMjYgMTY6NTksR0hPU1QxLDEtNTA5LERKSSBNQVZJSyxLMSwiWyIiSzEiIiwiIksyIiIsIiJLNCIiLCIiSzUiIiwiIlE0IiIsIiJRNyIiLCIiUTgiIiwiIlA5IiIsIiJKMiIiLCIiSjMiIiwiIko2IiJdIixMb3cgNTAwLDMsOTANCkNsb3NlZCw1LzE5LzIwMjYgMTU6MjcsNS8xOS8yMDI2IDE2OjExLEM0MkIsLEdob3N0IFgscDYsIlsiIlA0IiIsIiJQNSIiLCIiUDkiIiwiIlA2IiIsIiJQNyIiLCIiUDgiIiwiIlE3IiIsIiJKMiIiLCIiSjMiIiwiIko2IiIsIiJLMSIiLCIiSzIiIiwiIks0IiJdIixIaWdoIDE1MDAtMzAwMCwsDQpDbG9zZWQsNS8xOS8yMDI2IDE1OjIwLDUvMTkvMjAyNiAxNjo1MixCQUtFUiAyNywxLTUwOSxESkkgTUFWSUssQzMsIlsiIkk5IiJdIixMb3cgNTAwLDEsMjUNCkNsb3NlZCw1LzE5LzIwMjYgMTU6NTMsNS8xOS8yMDI2IDE2OjE5LEJBS0VSIDMyQiwsREpJIE1BVklLLEU5LCJbIiJFOSxKMSxKNyxDMyxEMSxEMiIiXSIsTG93IDUwMCwxLDMwDQpDbG9zZWQsNS8yMC8yMDI2IDQ6NDAsLFk0MEIsIjItNCwgTFVTIFBMVCIsR2hvc3QgWCxEMiwiWyIiRDEsQzIsQzMsSjcsSTgsSTkiIl0iLEhpZ2ggMTUwMC0zMDAwLDIsMTc1DQpDbG9zZWQsNS8xOS8yMDI2IDE3OjU3LDUvMTkvMjAyNiAxOTowMyxFQVNZIDYgUiwsSGVsaW8gQXJpZXMsSTEtOSwiWyIiSTEtOSIiXSIsTG93IDUwMCwyLDI0DQpDbG9zZWQsNS8yMC8yMDI2IDM6NDQsLFkyMSwiMi00IElOLCBCIENPIixDMTAwLEMzLCJbIiJEMSIiLCIiSTgiIiwiIkk5IiJdIixIaWdoIDE1MDAtMzAwMCwxLDI0DQpDbG9zZWQsNS8yMC8yMDI2IDU6MDgsLFkzMSwyLTRJTixTa3lkaW8sQzMsIlsiIkk4IiIsIiJJOSIiXSIsTG93IDUwMCwsDQpDbG9zZWQsNS8yMC8yMDI2IDc6MDIsLEsxMkIsQSAyMzAsQzEwMCxPNiwiWyIiTzUiIl0iLEhpZ2ggMTUwMC0zMDAwLCwNCkNsb3NlZCw1LzIwLzIwMjYgNzoxNCwsSzIyQiwsU2t5ZGlvLE80LCJbIiJPNSIiLCIiTzYiIiwiIk83IiIsIiJPOCIiLCIiTzkiIl0iLExvdyA1MDAsLA0KQ2xvc2VkLDUvMjAvMjAyNiA3OjI4LCxPVVRLQVNUIDk5LDEtNSBBVk4sTWFubmVkLFIzODA0LCJbIiJDMiIiLCIiQzMiIiwiIkQxIiIsIiJEMiIiLCIiRDMiIiwiIkUxIiIsIiJFMiIiLCIiRTMiIiwiIkU0IiIsIiJFNSIiLCIiRTYiIiwiIkk1IiIsIiJJNiIiLCIiSTgiIiwiIkk5IiIsIiJKMSIiLCIiSjIiIiwiIkozIiIsIiJKNCIiLCIiSjUiIiwiIko2IiIsIiJKNyIiLCIiSjgiIiwiIko5IiIsIiJLMSIiLCIiSzIiIiwiIkszIiIsIiJLNCIiLCIiSzUiIiwiIks2IiIsIiJLNyIiLCIiSzgiIiwiIks5IiIsIiJPMSIiLCIiTzIiIiwiIk8zIiIsIiJPNCIiLCIiTzUiIiwiIk82IiIsIiJPNyIiLCIiTzgiIiwiIk85IiIsIiJQMSIiLCIiUDIiIiwiIlAzIiIsIiJQNCIiLCIiUDUiIiwiIlA2IiIsIiJQNyIiLCIiUDgiIiwiIlA5IiIsIiJJMSIiLCIiTjQiIiwiIk41IiIsIiJONiIiLCIiTjciIiwiIk44IiIsIiJOOSIiLCIiSDEiIiwiIkgyIiIsIiJIMyIiLCIiSDQiIiwiIkg1IiIsIiJINiIiXSIsTG93IDUwMCwsDQpDbG9zZWQsNS8yMC8yMDI2IDk6MDgsLEY4Miw1LTI1RkEsU2t5ZGlvLFA2LCJbIiJQNiIiXSIsTG93IDUwMCwsDQpDbG9zZWQsNS8yMC8yMDI2IDEwOjAwLDUvMjAvMjAyNiAxODoyOSxTcGVjdGVyIDcsNTA5dGgsVFNUT1JNLE80LCJbIiJPNSIiLCIiTzYiIiwiIk84IiIsIiJPOSIiLCIiTzciIiwiIk42IiIsIiJOOSIiXSIsTG93IDUwMCw4LDE1MA0KQ2xvc2VkLDUvMjAvMjAyNiAxMDowMCwsQkFOU0hFRSAyLDUwOVRIIEhIQyxGUFYgMTAsTzQsIlsiIk81IiIsIiJPOCIiLCIiTzciIiwiIk42IiIsIiJOOSIiXSIsTG93IDUwMCwxNSwxODANCkNsb3NlZCw1LzIwLzIwMjYgMTA6MDMsLEY5NCxDIEJUUlkgNS0yNSBGQSxTa3lkaW8sSzEsIlsiIksyIiIsIiJRNyIiLCIiUTgiIl0iLExvdyA1MDAsMSwzMA0KQ2xvc2VkLDUvMjAvMjAyNiAxMToxOSwsRE9HIDUsMS01MDksREpJIE1BVklLLE44LCJbIiJOOSIiXSIsTG93IDUwMCwxLDE2DQpDbG9zZWQsNS8yMC8yMDI2IDExOjI3LDUvMjAvMjAyNiAxOTozMyxZMzJBLEMgQ08gMi00IElOLFNreWRpbyxJOCwiWyIiSTgiIiwiIkk1IiJdIixMb3cgNTAwLDEsMzANCkNsb3NlZCw1LzIwLzIwMjYgMTI6MzcsLEw4QiwsU2t5ZGlvLFE3LCJbIiJRNyIiXSIsTG93IDUwMCwxLDI4DQpDbG9zZWQsNS8yMC8yMDI2IDEzOjIyLDUvMjAvMjAyNiAxOTozNixLMzFCLEhRIEMuQ08sQzEwMCxPNSwiWyIiTzciIiwiIk80IiIsIiJONiIiLCIiTjciIl0iLEhpZ2ggMTUwMC0zMDAwLCwNCkNsb3NlZCw1LzIwLzIwMjYgMTM6MzgsLEsyMSwyLUZlYixTa3lkaW8sTzgsIlsiIk81IiIsIiJPNyIiXSIsTG93IDUwMCwxLDIwDQpDbG9zZWQsNS8yMC8yMDI2IDE0OjU0LDUvMjAvMjAyNiAxNjoyNCxFQVNZIDZSLDEtNTA5LEFyaWVzLEczLCJbIiJIMSIiLCIiSDIiIiwiIkczIiIsIiJNOSIiXSIsTG93IDUwMCwyLDMwDQpDbG9zZWQsNS8yMC8yMDI2IDE1OjAwLCxLNDEsRmViLTMwLEMxMDAsTzYsIlsiIk42IiIsIiJOOSIiLCIiTzQiIiwiIk81IiIsIiJPNiIiLCIiTzciIiwiIk84IiIsIiJPOSIiXSIsSGlnaCAxNTAwLTMwMDAsLA0KQ2xvc2VkLDUvMjAvMjAyNiAxNTozOCwsTDJOLDcxMCBMU0IsU2t5ZGlvLFE3LCJbIiJRNyIiXSIsTG93IDUwMCwxMCwzMDANCkNsb3NlZCw1LzIwLzIwMjYgMTY6MzgsNS8yMC8yMDI2IDE2OjQzLEsyMSwsU2t5ZGlvLE81LCJbIiJPOCIiLCIiTzciIiwiIk80IiJdIixMb3cgNTAwLDEsNDUNCkNsb3NlZCw1LzIwLzIwMjYgMTY6MzQsLFk0MEEsIjItNCwgTFVTIFBMVCIsR2hvc3QgWCxJOSwiWyIiSTgvNy82LzUvNCIiXSIsSGlnaCAxNTAwLTMwMDAsMSw4NA0KQ2xvc2VkLDUvMjAvMjAyNiAxNjo0OSw1LzIwLzIwMjYgMTc6NTcsQTEwLE1GUkMgVUFTIFBMVCxHaG9zdCBYLEk5LCJbIiJJMS05IiIsIiJIMS02IiIsIiJONy05IiJdIixIaWdoIDE1MDAtMzAwMCwxLDIwDQpDbG9zZWQsNS8yMC8yMDI2IDE3OjEzLCxMNzAsSERDIEJTQixTa3lkaW8sSjYsIlsiIko2IiJdIixMb3cgNTAwLDEsMzANCkNsb3NlZCw1LzIwLzIwMjYgMTc6MzEsLE9VVEtBU1QgNjAsLE1hbm5lZCxENiwiWyIiQzEtOSwgRDEtOSwgRTEtOSwgSjcsOCw5IiJdIixMb3cgNTAwLCwNCkNsb3NlZCw1LzIwLzIwMjYgMTc6NTIsNS8yMC8yMDI2IDE4OjQzLEJBS0VSIDE3LDEtNTA5LERKSSBNQVZJSyxIMywiWyIiSDYsSTEsSTQiIl0iLExvdyA1MDAsMSwxNg0KQ2xvc2VkLDUvMjAvMjAyNiAxNjo0OSwsQTEyLE1GUkMgVUFTIFBMVCxHaG9zdCBYLEk5LCJbIiJJMS05IiIsIiJIMS02IiIsIiJONy05IiJdIixIaWdoIDE1MDAtMzAwMCwzLDE1NQ0KQ2xvc2VkLDUvMjAvMjAyNiAxOTowNywsWTQwQSwiMi00LCBMVVMgUExUIixHaG9zdCBYLEk3LCJbIiJINixIOSxJNCIiXSIsSGlnaCAxNTAwLTMwMDAsMywxNzANCkNsb3NlZCw1LzIwLzIwMjYgMjA6MTMsLFdSQUlUSCA3LDUwOXRoLFRTVE9STSxONiwiWyIiTjkiIiwiIk80IiIsIiJPNSIiLCIiTzYiIiwiIk83IiIsIiJPOCIiLCIiTzkiIl0iLExvdyA1MDAsNCw0MA0KQ2xvc2VkLDUvMjAvMjAyNiAyMDo1Nyw1LzIwLzIwMjYgMjA6MTgsWTMwQSwiQywgMi00IixTa3lkaW8sSTUsIlsiIkk1IiIsIiJJNCIiXSIsTG93IDUwMCwxLDMwDQpDbG9zZWQsNS8yMC8yMDI2IDIwOjEyLDUvMjAvMjAyNiAyMTo0NSxZMjJBLCIyLTQsIEIgY28iLEMxMDAsSTcsIlsiIkg2LEg5LEk0IiJdIixIaWdoIDE1MDAtMzAwMCwxLDYwDQpDbG9zZWQsNS8yMC8yMDI2IDIyOjE2LDUvMjAvMjAyNiAyMjo0NixCQUtFUiAzMkIsLERKSSBNQVZJSyxIMiwiWyIiSDIsMyw1LDYiIiwiIkkxLDIsNCw1IiJdIixMb3cgNTAwLDEsMzINCkNsb3NlZCw1LzIxLzIwMjYgMDo1OSwsQmFrZXIzNiw1MDl0aCxTa3lkaW8sSTEsIlsiIkk0IiJdIixMb3cgNTAwLCwNCkNsb3NlZCw1LzIxLzIwMjYgMTozNSwsTDJOLDcxMCBMU0IsU2t5ZGlvLFE3LCJbIiJRNyIiXSIsTG93IDUwMCwxLDMwDQpDbG9zZWQsNS8yMS8yMDI2IDY6MTgsLEwyTiw3MTAgTFNCLFNreWRpbyxRNywiWyIiUTciIl0iLExvdyA1MDAsMSwzMA0KQ2xvc2VkLDUvMjEvMjAyNiA3OjQ1LCxLNDIsMi0zMCBJbixHaG9zdCBYLE82LCJbIiJONiIiLCIiTjkiIiwiIk80IiIsIiJPNSIiLCIiTzYiIiwiIk83IiIsIiJPOCIiLCIiTzkiIl0iLEhpZ2ggMTUwMC0zMDAwLDEwLDUzMA0KQ2xvc2VkLDUvMjEvMjAyNiA5OjMwLCxPVVRLQVNUIDk5LDEtNSBBVk4sTWFubmVkLFIzODA0LCJbIiJJIiIsIiJDIiIsIiJKIiIsIiJLIiIsIiJEIiIsIiJFIiJdIixMb3cgNTAwLCwNCkNsb3NlZCw1LzIxLzIwMjYgMTM6MDAsLE9VVEtBU1QgOTksMS01IEFWTixNYW5uZWQsUjM4MDQsIlsiIk4iIiwiIk8iIiwiIlAiIiwiIlEiIl0iLExvdyA1MDAsLA0KQ2xvc2VkLDUvMjEvMjAyNiA3OjUxLDUvMjEvMjAyNiAwOjAwLEszMEEsIkMgY28sIDItMzAiLEMxMDAsTzgsIlsiIk83IiIsIiJPNCIiLCIiTjkiIiwiIk42IiJdIixMb3cgNTAwLCwNCkNsb3NlZCw1LzIxLzIwMjYgMTk6MDgsLEM0MkEsLEdob3N0IFgsTjYsIlsiIk40IiIsIiJONSIiLCIiTjYiIiwiIk43IiIsIiJOOCIiLCIiTjkiIiwiIkgxIiIsIiJIMiIiLCIiSDMiIl0iLEhpZ2ggMTUwMC0zMDAwLCwNCkNsb3NlZCw1LzIxLzIwMjYgOToxNSw1LzIxLzIwMjYgMTQ6MTcsWTQwQiwyLTQgTFVTIFBMVCxHaG9zdCBYLEk3LCJbIiJIMSIiLCIiSDIiIiwiIkgzIiIsIiJINCIiLCIiSDUiIiwiIkg2IiIsIiJINyIiLCIiSDgiIiwiIkg5IiIsIiJJMSIiLCIiSTQiIl0iLEhpZ2ggMTUwMC0zMDAwLDEsNjANCkNsb3NlZCw1LzIxLzIwMjYgOToyOCwsRHJhZ3VyIDcsNTA5dGgsQXJpZXMsSDYsIlsiIkgyIiIsIiJIMyIiLCIiSDUiIiwiIkg2IiIsIiJJNCIiLCIiSTEiIl0iLExvdyA1MDAsMiwxNg0KQ2xvc2VkLDUvMjEvMjAyNiAxMjowMCwsQTEwTixNZnJjLEdob3N0IFgsSTUsIlsiIkkxIiIsIiJJMiIiLCIiSTQiIiwiIkk1IiIsIiJJNyIiLCIiSTgiIiwiIkk5IiIsIiJIMSIiLCIiSDIiIiwiIkgzIiIsIiJINCIiLCIiSDUiIiwiIkg2IiIsIiJONyIiLCIiTjgiIl0iLEhpZ2ggMTUwMC0zMDAwLCwNCkNsb3NlZCw1LzIxLzIwMjYgMTA6NDIsLEJha2VyIDMyQiwxLTUwOSxESkkgTUFWSUssSDEsIlsiIkgyIiIsIiJIMyIiLCIiSDQiIiwiIkg1IiIsIiJINiIiXSIsTG93IDUwMCwxLDIwDQpDbG9zZWQsNS8yMS8yMDI2IDEwOjQ1LCxBQkxFIDM0LDEtNTA5LERKSSBNQVZJSyxOOCwiWyIiTjciIiwiIk45IiIsIiJIMSIiLCIiSDIiIiwiIkgzIiJdIixMb3cgNTAwLCwNCkNsb3NlZCw1LzIxLzIwMjYgMTE6MjYsLEJBS0VSIDE3LDEtNTA5LERKSSBNQVZJSyxIMywiWyIiSDIiIiwiIkg1IiIsIiJINiIiXSIsTG93IDUwMCwxLDE4DQpDbG9zZWQsNS8yMS8yMDI2IDEyOjAwLCxTUEVDVEVSIDcsNTA5dGgsVFNUT1JNLE43LCJbIiJOOCIiLCIiTjkiIiwiIk40IiIsIiJONSIiLCIiSDEiIiwiIkgyIiJdIixMb3cgNTAwLDIsMjANCkNsb3NlZCw1LzIxLzIwMjYgMTI6MDAsNS8yMS8yMDI2IDIxOjI5LEJBTlNIRUUgMiw1MDlUSCxGUFYgMTAsSDIsIlsiIkgxIiIsIiJONyIiLCIiTjgiIiwiIk41IiIsIiJOOSIiXSIsTG93IDUwMCwsDQpDbG9zZWQsNS8yMS8yMDI2IDEyOjAwLCxFQVNZIDZSLDUwOVRILEhZTElPIEFFUklFUyxHMywiWyIiTjciIiwiIk44IiIsIiJIMSIiLCIiSDIiIiwiIkg0IiIsIiJINSIiXSIsTG93IDUwMCwsDQpDbG9zZWQsNS8yMS8yMDI2IDEzOjAwLDUvMjEvMjAyNiAxOTozNixEUkFHVVIgNyw1MDl0aCxIZWxpbyBBcmVzLE44LCJbIiJOOCIiXSIsTG93IDUwMCwxLDMNCkNsb3NlZCw1LzIxLzIwMjYgMTM6MDcsLEs0MixGZWItMzAsR2hvc3QgWCxPOCwiWyIiTzQiIiwiIk83IiIsIiJPOCIiLCIiTjYiIiwiIk45IiIsIiJONyIiLCIiTjgiIiwiIkgzIiIsIiJIMiIiLCIiSDEiIiwiIkg1IiJdIixIaWdoIDE1MDAtMzAwMCwsDQpDbG9zZWQsNS8yMS8yMDI2IDE2OjM0LDUvMjEvMjAyNiAyMToyNCxDMjJBLCxTa3lkaW8sTjQsIlsiIk41IiIsIiJONiIiLCIiTjciIiwiIk44IiIsIiJOOSIiXSIsTG93IDUwMCwsDQpDbG9zZWQsNS8yMS8yMDI2IDIzOjAwLCxZNDBCLCIyLTQsIExVUyBQTFQiLEdob3N0IFgsSDYsIlsiIkgxLTUsIE43LTgiIl0iLEhpZ2ggMTUwMC0zMDAwLCwNCkNsb3NlZCw1LzIxLzIwMjYgMTk6MDgsNS8yMS8yMDI2IDE5OjIwLEJBS0VSIDE3LDEtNTA5LERKSSBNQVZJSyxIMiwiWyIiSDEiIl0iLExvdyA1MDAsMSwxMA0KQ2xvc2VkLDUvMjEvMjAyNiAxOTozOCw1LzIxLzIwMjYgMjA6MDMsTDNBLCxTa3lkaW8sUTcsIlsiIlA5IiJdIixMb3cgNTAwLDEsMzANCkNsb3NlZCw1LzIxLzIwMjYgMTk6NDQsLEszMUEsMi0zMElOLEMxMDAsTjksIlsiIk44IiJdIixIaWdoIDE1MDAtMzAwMCwxLDE2DQpDbG9zZWQsNS8yMS8yMDI2IDIwOjQ5LCxZMzEsQyBDbyAyLTQsU2t5ZGlvLEgyLCJbIiJIMiIiXSIsTG93IDUwMCwsDQpDbG9zZWQsNS8yMS8yMDI2IDIxOjA1LCxMOTIsLFNreWRpbyxRNywiWyIiUDkiIl0iLExvdyA1MDAsLA0KQ2xvc2VkLDUvMjEvMjAyNiAyMToxMywsRjcwLDE1LUZlYixTa3lkaW8sSzcsIlsiIks3IiIsIiJFMSIiXSIsTG93IDUwMCwsDQpDbG9zZWQsNS8yMS8yMDI2IDIzOjE2LCxGODIsQiBCVFJZIDUtMjVGQSxTa3lkaW8sTzYsIlsiIk82IiJdIixMb3cgNTAwLCwNCg==", BinaryEncoding.Base64),
		        [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]
		    ),
		    Promoted = Table.PromoteHeaders(RawCsv, [PromoteAllScalars=true]),
		    Normalized = fn_NormalizeRotationList(Promoted, "26-07")
		in
		    Normalized
	lineageTag: 8509fdf8-aed8-55d6-b256-8dc8043fc470

	annotation PBI_NavigationStepName = Navigation

	annotation PBI_ResultType = Table

/// Embedded FY26 historical baseline for Rotation 26-10 (2-82 ABN, 301 closed missions).
expression SRC_Hist_26_10 =
		let
		    RawCsv = Csv.Document(
		        Binary.FromText("TVNOIFN0YXR1cyxSZXBvcnQgVGltZSxNaXNzaW9uIENsb3NlZCxPQy9UIENhbGxzaWduLENPIC0gQk4sQWlyY3JhZnQgVHlwZSxMYXVuY2ggS2V5cGFkLE1TTiBLZXlwYWQsTVNOIEFsdGl0dWRlLFRvdGFsIEZsaWdodHMsVG90YWwgZmxpZ2h0IG1pbnV0ZXMNCkNsb3NlZCw4LzI2LzIwMjYgMTI6MjUsOC8yNi8yMDI2IDE5OjM3LEI5MSwsQzEwMCxBRzUsIlsiIkFHNCIiLCIiQUcxLEFHMiwgQUw3LCBBTDgsIEFLOSxBRjMiIl0iLEhpZ2ggMTUwMC0zMDAwLDcsMjgwDQpDbG9zZWQsOC8yNi8yMDI2IDEzOjA1LCxLNjYsLFJRLTI4QixBRDMsIlsiIkFJOSIiXSIsTG93IDUwMCwsDQpDbG9zZWQsOC8yNi8yMDI2IDEzOjA1LCxLNjYsLFJRLTI4QixBRDMsIlsiIkFJOSIiXSIsTG93IDUwMCwsDQpDbG9zZWQsOC8yNy8yMDI2IDE6NTksOC8yNy8yMDI2IDE2OjAwLFkyLCxDMTAwLEFNNywiWyIiQUwzIDYgOSIiLCIiQU0xLTIiIiwiIkFNNC01IiIsIiJBTTctOCIiXSIsSGlnaCAxNTAwLTMwMDAsLA0KQ2xvc2VkLDkvMS8yMDI2IDEyOjAxLCxZMDIsLEMxMDAsUDYsIlsiIlAxLTkiIl0iLEhpZ2ggMTUwMC0zMDAwLCwNCkNsb3NlZCw5LzIvMjAyNiAyMjo1NiwsQzExLCxSUS0yOEIsUDQsIlsiIlA1ICwgNyIiLCIiTzUgLCA2ICwgOCAsIDkiIl0iLExvdyA1MDAsNSwxMjANCkNsb3NlZCw5LzQvMjAyNiAxMTowNCw5LzQvMjAyNiAxMzoyOSxPVVRLQVNUIDQ0LCxNQU5ORUQsQTEsIlsiIkExIiJdIixISUdIIDQwMDAsLA0KQ2xvc2VkLDkvNS8yMDI2IDE0OjI3LDkvNi8yMDI2IDY6NTAsQzY2QSwsVGVhbCAzL0JsYWNrIFdpZG93LEk4LCJbIiJJOSIiXSIsTG93IDUwMCwxLDYwDQpDbG9zZWQsOS82LzIwMjYgNDo0NSw5LzYvMjAyNiA2OjM2LEI5MSwsQzEwMCxPOCwiWyIiTzU2ODkiIl0iLEhpZ2ggMTUwMC0zMDAwLDEsMTUNCkNsb3NlZCw4LzI1LzIwMjYgMjE6MDcsOC8yNS8yMDI2IDIzOjQ0LEMxMkEsMS0zMjUsUlEtMjhCLEFHNSwiWyIiQUcxLTIiIl0iLExvdyA1MDAsMiwyOA0KQ2xvc2VkLDgvMjcvMjAyNiAxMzo1MCwsQzMxLDEtMzI1LFJRLTI4QixBSzUsIlsiIkFLNSIiXSIsTG93IDUwMCwsDQpDbG9zZWQsOS8zLzIwMjYgMTA6MTgsOS8zLzIwMjYgMjA6MTEsQzEwQSwxLTMyNSxSUS0yOEIsUDQsIlsiIlA0LTkiIiwiIk80LTkiIiwiIkkxLTMiIiwiIkoxLTMiIiwiIk42IiIsIiJOOSIiLCIiSDYiIl0iLExvdyA1MDAsLA0KQ2xvc2VkLDkvMy8yMDI2IDEwOjE4LDkvMy8yMDI2IDIwOjQ3LEMxMEEsMS0zMjUsUlEtMjhCLFA0LCJbIiJQNC05IiIsIiJPNC05IiIsIiJJMS0zIiIsIiJKMS0zIiIsIiJONiIiLCIiTjkiIiwiIkg2IiJdIixMb3cgNTAwLCwNCkNsb3NlZCw5LzMvMjAyNiAxNDo0Niw5LzMvMjAyNiAyMDowMCxDMjJBLDEtMzI1LFJRLTI4QixQNywiWyIiTzkiIl0iLExvdyA1MDAsLA0KQ2xvc2VkLDkvNC8yMDI2IDE2OjMzLDkvNC8yMDI2IDE4OjU0LEMzMSwxLTMyNSxSUS0yOEIsSjIsIlsiIlA4LCBQNyIiXSIsTG93IDUwMCwsDQpDbG9zZWQsOS80LzIwMjYgMjE6NTEsOS81LzIwMjYgNzo1MixDMTAsMS0zMjUsUlEtMjhCLFA3LCJbIiJQNyIiLCIiUDQiIl0iLExvdyA1MDAsMjAsMzAwDQpDbG9zZWQsOS80LzIwMjYgMjM6NDksOS81LzIwMjYgNzo1MixDMzEsMS0zMjUsUlEtMjhCLFA3LCJbIiJQNyIiXSIsTG93IDUwMCwsDQpDbG9zZWQsOS81LzIwMjYgMTA6MzksOS81LzIwMjYgMTA6MzgsQzMxQSwxLTMyNSxSUS0yOEIsUDcsIlsiIlA3IiJdIixMb3cgNTAwLDEsNDANCkNsb3NlZCw5LzUvMjAyNiAyMDoxOCw5LzYvMjAyNiA4OjMwLEMxMUIsMS0zMjUsVGVhbCAzL0JsYWNrIFdpZG93LFA0LCJbIiJQNyIiLCIiTzQtOSIiLCIiTjQtOSIiXSIsTG93IDUwMCwxLDMwDQpDbG9zZWQsOS83LzIwMjYgNzo1Miw5LzcvMjAyNiAxNjowNSxDMTFCLDEtMzI1LEFyY2hlcixONiwiWyIiTjYiIl0iLExvdyA1MDAsNCwzNQ0KQ2xvc2VkLDkvNy8yMDI2IDE3OjAyLDkvOC8yMDI2IDI6MDcsQzExQiwxLTMyNSxBcmNoZXIsTjksIlsiIk43LTksIEgxLTYiIl0iLExvdyA1MDAsMCwwDQpDbG9zZWQsOS8xLzIwMjYgMTM6MDQsOS8xLzIwMjYgMTI6NTgsQzY2QywxLTMyNSBTQ09VVCxUZWFsIDMvQmxhY2sgV2lkb3csUDcsIlsiIlA3IiJdIixMb3cgNTAwLDEsNjANCkNsb3NlZCw5LzIvMjAyNiAxMDowNiw5LzIvMjAyNiAyMDowNyxDMTBBLDEtMzI1IFNDT1VULFRlYWwgMy9CbGFjayBXaWRvdyxPNiwiWyIiTzkiIl0iLExvdyA1MDAsLA0KQ2xvc2VkLDkvMy8yMDI2IDg6NTksOS8zLzIwMjYgMTY6NDIsQzY2QywxLTMyNSBTQ09VVFMsVGVhbCAzL0JsYWNrIFdpZG93LE82LCJbIiJPOSIiLCIiUDciIiwiIlA0IiJdIixMb3cgNTAwLDIsMTIwDQpDbG9zZWQsOS8zLzIwMjYgMTg6MzUsOS8zLzIwMjYgMjE6MTEsQzY2QywxLTMyNSBTQ09VVFMsVGVhbCAzL0JsYWNrIFdpZG93LE85LCJbIiJPOSIiXSIsTG93IDUwMCwsDQpDbG9zZWQsOS81LzIwMjYgMjM6MjcsLEM2NkMsMS0zMjUgU0NPVVRTLFRlYWwgMy9CbGFjayBXaWRvdyxPNywiWyIiTzciIl0iLExvdyA1MDAsMSwxMjANCkNsb3NlZCw5LzMvMjAyNiAwOjE5LDkvMy8yMDI2IDY6MjEsQzY2QywxMzI1IFNDVCxUZWFsIDMvQmxhY2sgV2lkb3csUDcsIlsiIk85IiJdIixMb3cgNTAwLDEsMzAwDQpDbG9zZWQsOS83LzIwMjYgMzoxNCw5LzcvMjAyNiAyOjU0LEM2NkMsMS0zMjUgU0NULFRlYWwgMy9CbGFjayBXaWRvdyxOOCwiWyIiTjkiIl0iLExvdyA1MDAsMCwwDQpDbG9zZWQsOC8yNi8yMDI2IDM6NDksOC8yNi8yMDI2IDU6NTIsQzY2QywxMzI1U0NULFRlYWwgMy9CbGFjayBXaWRvdyxBRzEsIlsiIkFHMSIiXSIsTG93IDUwMCwsDQpDbG9zZWQsOC8yNi8yMDI2IDg6MjcsOC8yNi8yMDI2IDk6NDAsQzY2QywxLTMyNiBISENTLFRlYWwgMy9CbGFjayBXaWRvdyxBTDcsIlsiIkFMNyxBRzEiIl0iLExvdyA1MDAsMiwxMjANCkNsb3NlZCw4LzIyLzIwMjYgMTA6MjMsOC8yMi8yMDI2IDA6MDAsQTIzMSwxLTUwOXRoLEdob3N0IFgsQTkxLCJbIiJBMiIiXSIsSGlnaCAxNTAwLTMwMDAsLA0KQ2xvc2VkLDgvMjUvMjAyNiA2OjAwLDgvMjYvMjAyNiA1OjI0LERyYXVnciAxLDEtNTA5dGgsR2hvc3QgWCxBUDksIlsiIkFLMS05IiIsIiJBTDEtOSIiLCIiQUcxLTkiIiwiIkFNMS80LzUvNy84IiIsIiJBSDEvNC81LzcvOCIiXSIsSGlnaCAxNTAwLTMwMDAsLA0KQ2xvc2VkLDgvMjUvMjAyNiA2OjAwLDgvMjYvMjAyNiA1OjI0LERyYXVnciAyLDEtNTA5dGgsR2hvc3QgWCxBRDMsIlsiIkFINi85IiIsIiJBSTQtOSIiLCIiQUQxLTYiIiwiIkFDMyIiXSIsSGlnaCAxNTAwLTMwMDAsLA0KQ2xvc2VkLDgvMjUvMjAyNiA2OjAwLDgvMjYvMjAyNiA1OjI0LEJhbnNoZWUxLDEtNTA5dGgsVGVhbCAzL0JsYWNrIFdpZG93LEFGMiwiWyIiQUsyLzUvOCIiXSIsTG93IDUwMCwsDQpDbG9zZWQsOC8yNS8yMDI2IDY6MDAsOC8yNS8yMDI2IDE1OjQ2LFNQRUNUUkUgNywxLTUwOXRoLFRlYWwgMy9CbGFjayBXaWRvdyxBTDcsIlsiIkFHMS8yLzQvNS83LzgiIiwiIkFQOCIiLCIiQVA5IiIsIiJBTDEiIiwiIkFMNCIiLCIiQUw3IiIsIiJBUTciIl0iLExvdyA1MDAsMSw2MA0KQ2xvc2VkLDgvMjUvMjAyNiA2OjAwLDgvMjYvMjAyNiA1OjI0LFdSQUlUSCwxLTUwOXRoLFRlYWwgMy9CbGFjayBXaWRvdyxBTDYsIlsiIkFMNi85IiIsIiJBRzMvNi85IiIsIiJBTTQvNyIiLCIiQUgxLzQvNyIiXSIsTG93IDUwMCwsDQpDbG9zZWQsOC8yNS8yMDI2IDY6MDAsLEJBTlNIRUUgMiwxLTUwOXRoLFRlYWwgMy9CbGFjayBXaWRvdyxBSTgsIlsiIkFJNC81LzYvNy84LzkiIiwiIkFEMS8yLzMvNC81IiJdIixMb3cgNTAwLDcsMjQwDQpDbG9zZWQsOC8yNi8yMDI2IDc6MDAsOC8yNi8yMDI2IDE2OjQ2LERyYXVnciAxLDEtNTA5dGgsR2hvc3QgWCxBRDMsIlsiIkFINiIiLCIiQUg3IiIsIiJBSDkiIiwiIkFIOCIiLCIiQUk0IiIsIiJBSTUiIiwiIkFJNiIiLCIiQUk3IiIsIiJBSTgiIiwiIkFJOSIiLCIiQUQxIiIsIiJBRDIiIiwiIkFEMyIiLCIiQUQ0IiIsIiJBRDUiIiwiIkFENiIiLCIiQUMzIiJdIixIaWdoIDE1MDAtMzAwMCw2LDM2MA0KQ2xvc2VkLDgvMjYvMjAyNiAxOTowNSw4LzI2LzIwMjYgMjA6MDcsQkFOU0hFRSAxLDEtNTA5dGgsRlBWIDEwLEFINywiWyIiQUg3IiIsIiJBQzEiIl0iLExvdyA1MDAsNCw0MA0KQ2xvc2VkLDgvMjgvMjAyNiA4OjAwLDgvMjgvMjAyNiAxNjo1MCxTcGVjdHJlLDEtNTA5dGgsQnVtYmxlYmVlLEczLCJbIiJONy05IiIsIiJIMS0zIiIsIiJPNy05IiIsIiJJMS0zIiIsIiJQNy05IiIsIiJKMS0zIiIsIiJRNyIiLCIiSzEiIl0iLExvdyA1MDAsLA0KQ2xvc2VkLDgvMjcvMjAyNiAxNzo1NSw4LzI3LzIwMjYgMTc6MDgsUGF0aGZpbmRlciAyNywxLTUwOXRoLERKSSBNQVZJSyxKMywiWyIiSjMiIl0iLExvdyA1MDAsMSwxNQ0KQ2xvc2VkLDgvMjgvMjAyNiAxMDoyMyw4LzI4LzIwMjYgMTM6NDksUGF0aGZpbmRlciAyNywxLTUwOXRoLERKSSBNQVZJSyxKMywiWyIiSjMiIl0iLExvdyA1MDAsMSwzMA0KQ2xvc2VkLDgvMjgvMjAyNiAxMDowMCw4LzI5LzIwMjYgOToxMyxEcmF1Z3IxLDEtNTA5dGgsR2hvc3QgWCxBRjEsIlsiIkFLNyIiLCIiQUs4IiJdIixIaWdoIDE1MDAtMzAwMCwsDQpDbG9zZWQsOC8yOC8yMDI2IDE4OjE5LCxQYXRoZmluZGVyMjQsMS01MDl0aCxESkkgTUFWSUssSjMsIlsiIkozIiJdIixMb3cgNTAwLDIsNTANCkNsb3NlZCw4LzI4LzIwMjYgMTk6NDYsOC8yOC8yMDI2IDIwOjA5LEJha2VyMzEsMS01MDl0aCxESkkgTUFWSUssUDcsIlsiIlA4IiIsIiJQOSIiLCIiSjIiIiwiIkozIiJdIixMb3cgNTAwLDEsMjANCkNsb3NlZCw4LzI5LzIwMjYgOTowMCw4LzI5LzIwMjYgMTc6MDAsV1JBSVRILDEtNTA5dGgsQnVtYmxlYmVlLE05LCJbIiJONyIiLCIiTjgiIiwiIk45IiIsIiJPNyIiLCIiTzgiIiwiIk85IiIsIiJQNyIiLCIiUDgiIiwiIlA5IiJdIixMb3cgNTAwLDMsNjANCkNsb3NlZCw4LzI5LzIwMjYgMTM6MDAsOC8yOS8yMDI2IDE1OjIzLERSQVVHUiwxLTUwOXRoLEdob3N0IFgsRzMsIlsiIk43IiIsIiJOOCIiLCIiTjkiIiwiIk83IiIsIiJPOCIiLCIiTzkiIiwiIlA3IiIsIiJQOCIiLCIiUDkiIl0iLEhpZ2ggMTUwMC0zMDAwLDEsMjINCkNsb3NlZCw4LzMxLzIwMjYgMzowMCw4LzMxLzIwMjYgODoyOSxEUkFVR1IsMS01MDl0aCxHaG9zdCBYLE85LCJbIiJPNSIiLCIiTzYiIiwiIlAxIiIsIiJQNCIiLCIiUDIiIiwiIlA1IiIsIiJQOCIiLCIiSjIiIiwiIko1IiIsIiJKMyIiXSIsSGlnaCAxNTAwLTMwMDAsNSwyNDUNCkNsb3NlZCw4LzMxLzIwMjYgMzowMCw4LzMxLzIwMjYgODowNyxTUEVDVFJFLDEtNTA5dGgsVFNUT1JNLEozLCJbIiJKMyIiLCIiUDkiIiwiIksxIiJdIixMb3cgNTAwLDI0LDM0MA0KQ2xvc2VkLDgvMzAvMjAyNiAxNzowMCw4LzMxLzIwMjYgOTowMCxCQU5TSEVFMSwxLTUwOXRoLFRlYWwgMy9CbGFjayBXaWRvdyxQNiwiWyIiSjMiIiwiIlA5IiIsIiJLMSIiLCIicDYiIl0iLExvdyA1MDAsLA0KQ2xvc2VkLDgvMzAvMjAyNiAxOTowMCw4LzMxLzIwMjYgNzowMyxFYXN5Ni9FYXN5NywxLTUwOXRoLFRlYWwgMy9CbGFjayBXaWRvdyxOOCwiWyIiTjgiIl0iLExvdyA1MDAsMTAsMjQwDQpDbG9zZWQsOS8xLzIwMjYgODoyMSw5LzEvMjAyNiAyMDoyOSxQYXRoZmluZGVyIDI0LDEtNTA5dGgsREpJIE1BVklLLEs3LCJbIiJLNyIiXSIsTG93IDUwMCwzLDUwDQpDbG9zZWQsOC8zMS8yMDI2IDE3OjI3LCxCYW5zaGVlIDEsMS01MDl0aCxESkkgTUFWSUssSjMsIlsiIlA5IiJdIixMb3cgNTAwLCwNCkNsb3NlZCw4LzMxLzIwMjYgMjI6NDUsOS8xLzIwMjYgNjo1NyxFYXN5NSwxLTUwOXRoLFRlYWwgMy9CbGFjayBXaWRvdyxOOCwiWyIiTjgiIl0iLExvdyA1MDAsNiw5MA0KQ2xvc2VkLDkvMS8yMDI2IDEyOjAwLDkvMS8yMDI2IDE2OjEzLERyYXVncjEsMS01MDl0aCxHaG9zdCBYLE42LCJbIiJPNSIiLCIiTzQiIiwiIk83IiIsIiJPOCIiXSIsSGlnaCAxNTAwLTMwMDAsMiwxMDANCkNsb3NlZCw5LzEvMjAyNiAxMzowMCw5LzEvMjAyNiAxNzoyOSxTUEVDVFJFMiwxLTUwOXRoLFRlYWwgMy9CbGFjayBXaWRvdyxPOCwiWyIiTzYiIiwiIk85IiIsIiJPNSIiXSIsTG93IDUwMCwxLDMNCkNsb3NlZCw5LzEvMjAyNiAxMzowMCw5LzEvMjAyNiAxNzozMCxCQU5TSEVFMiwxLTUwOXRoLEZQViAxMCxPOCwiWyIiTzUvNi85IiJdIixMb3cgNTAwLDAsMA0KQ2xvc2VkLDkvMS8yMDI2IDEyOjU0LDkvMS8yMDI2IDEyOjA4LEFCTEUgMzcsMS01MDl0aCxESkkgTUFWSUssUDgsIlsiIlA4IiJdIixMb3cgNTAwLDEsMjANCkNsb3NlZCw5LzEvMjAyNiAxNToxMiw5LzEvMjAyNiAxNjoyMixzcGVjdHJlMSwxLTUwOXRoLEZQViAxMCxBRzksIlsiIkFHNiIiLCIiQUc4IiIsIiJBQjIiIiwiIkFCMyIiLCIiQUg0IiIsIiJBSDciIiwiIkFDMSIiXSIsTG93IDUwMCw1LDQ1DQpDbG9zZWQsOS8xLzIwMjYgMjA6MTYsOS8xLzIwMjYgMTk6MzYsR0hPU1QgMiwxLTUwOXRoLERKSSBNQVZJSyxRNCwiWyIiUTQsIFE3LCBQNiIiXSIsTG93IDUwMCwxLDEwDQpDbG9zZWQsOS8xLzIwMjYgMjE6NDMsLFBhdGhmaW5kZXIgMjQsMS01MDl0aCxESkkgTUFWSUssSjksIlsiIko5IiJdIixMb3cgNTAwLDIsNDANCkNsb3NlZCw5LzEvMjAyNiAyMzo1NSw5LzIvMjAyNiAxNzoxNSxET0cxMiwxLTUwOXRoLERKSSBNQVZJSyxPOSwiWyIiTzkiIl0iLExvdyA1MDAsMTIsMTA1DQpDbG9zZWQsOS8yLzIwMjYgMTA6NDMsOS8yLzIwMjYgMTA6MTksQkFLRVIgMzEsMS01MDl0aCxESkkgTUFWSUssTzYsIlsiIk85IiJdIixMb3cgNTAwLDEsMzANCkNsb3NlZCw5LzIvMjAyNiAxNjoxNSw5LzIvMjAyNiAxNTozMCxHSE9TVCAyLDEtNTA5dGgsREpJIE1BVklLLFE4LCJbIiJROCIiLCIiUTQiIl0iLExvdyA1MDAsMSwxNQ0KQ2xvc2VkLDkvMi8yMDI2IDIzOjIxLCxTT0ZELDEtNTA5dGgsREpJIE1BVklLLEFMNywiWyIiQUcxICwgQUc0IiJdIixMb3cgNTAwLDIsNjANCkNsb3NlZCw5LzMvMjAyNiAzOjI4LCxBYmxlMTMsMS01MDl0aCxESkkgTUFWSUssUDQsIlsiIlA1IiJdIixMb3cgNTAwLDEsMzANCkNsb3NlZCw5LzMvMjAyNiA5OjM1LDkvMy8yMDI2IDE5OjA3LEJBS0VSIDI2LDEtNTA5dGgsQXJjaGVyLE82LCJbIiJPOSIiLCIiUDQiIiwiIlA3IiJdIixMb3cgNTAwLCwNCkNsb3NlZCw5LzMvMjAyNiAxMDozOCw5LzMvMjAyNiAxOTo1NSxCQUtFUiAyNywxLTUwOXRoLERKSSBNQVZJSyxQNCwiWyIiUDciIl0iLExvdyA1MDAsLA0KQ2xvc2VkLDkvMy8yMDI2IDEwOjMwLDkvMy8yMDI2IDIyOjU0LERSQVVHUjEsMS01MDl0aCxHaG9zdCBYLE81LCJbIiJPNiIiLCIiTzUiIiwiIlAxLTkiIiwiIkoxLTkiIl0iLEhpZ2ggMTUwMC0zMDAwLDYsMzAwDQpDbG9zZWQsOS8zLzIwMjYgMTA6MzAsOS8zLzIwMjYgMjI6NTQsRFJBVUdSMiwxLTUwOXRoLEhFTEVOLE81LCJbIiJPNSIiLCIiTzYiIiwiInA0LTYiIl0iLExvdyA1MDAsMSwxMg0KQ2xvc2VkLDkvMy8yMDI2IDExOjMwLCxTUEVDVFJFMSwxLTUwOXRoLFRTVE9STSxPNiwiWyIiTzYiIiwiIk81IiIsIiJQMS05IiIsIiJKMS05IiJdIixMb3cgNTAwLCwNCkNsb3NlZCw5LzMvMjAyNiAxMTowMyw5LzMvMjAyNiAyMDo1NSxTUEVDVFJFMiwxLTUwOXRoLFRTVE9STSxPNiwiWyIiTzYiIiwiIk81IiIsIiJQMS05IiIsIiJKMS05IiJdIixMb3cgNTAwLDcsMTIwDQpDbG9zZWQsOS8zLzIwMjYgMTE6MDQsOS8zLzIwMjYgMjE6MDksQkFOU0hFRTEsMS01MDl0aCxGUFYgMTAsUDQsIlsiIlAxLTkiIl0iLExvdyA1MDAsNyw4MA0KQ2xvc2VkLDkvMy8yMDI2IDExOjA1LDkvMy8yMDI2IDE5OjU0LEJBTlNIRUUyLDEtNTA5dGgsRlBWIDEwLFA0LCJbIiJQMS05IiJdIixMb3cgNTAwLDIwLDEyMA0KQ2xvc2VkLDkvMy8yMDI2IDExOjA3LDkvMy8yMDI2IDIwOjQ4LFRBTE9TLDEtNTA5dGgsT1JDSElELEczLCJbIiJONy05IiIsIiJPNy05IiIsIiJQMS05IiIsIiJKMS05IiIsIiJJMS05IiIsIiJIMS02IiIsIiJJMSIiLCIiSTIiIiwiIkk0IiIsIiJJNSIiLCIiSTciIiwiIkk4IiIsIiJJOSIiLCIiSTYiIiwiIkMzIiIsIiJKNy05IiIsIiJEMS0zIiIsIiJKNSIiLCIiSjYiIiwiIks0IiIsIiJLNyIiXSIsSGlnaCAxNTAwLTMwMDAsLA0KQ2xvc2VkLDkvMy8yMDI2IDE0OjE1LDkvMy8yMDI2IDEzOjM3LEExMiwxLTUwOXRoLERKSSBNQVZJSyxQNCwiWyIicDQsIHA1IiJdIixMb3cgNTAwLDEsMjUNCkNsb3NlZCw5LzMvMjAyNiAyMToyMyw5LzMvMjAyNiAyMDoyOSxHSE9TVCA2LDEtNTA5dGgsREpJIE1BVklLLEUyLCJbIiJFMiIiLCIiRTMiIiwiIkw3IiJdIixMb3cgNTAwLDEsOA0KQ2xvc2VkLDkvMy8yMDI2IDIzOjM1LDkvMy8yMDI2IDIzOjA5LFRBTE9TLDEtNTA5dGgsT1JDSElELEczLCJbIiJPNy05IiIsIiJONy05IiIsIiJQMS05IiIsIiJKMS05IiJdIixIaWdoIDE1MDAtMzAwMCwxLDIwDQpDbG9zZWQsOS80LzIwMjYgOTo0Niw5LzQvMjAyNiAxMzoyOSxPVVRMQVcgMTYsMS01MDl0aCxNUU0gMTcwRSxBMSwiWyIiRmlnaHRlciBRdWFkIE5FIiIsIiJGaWdodGVyIFF1YWQgTlciIiwiIkZpZ2h0ZXIgUXVhZCBTRSIiLCIiRmlnaHRlciBRdWFkIFNXIiJdIixISUdIIDQwMDAsLA0KQ2xvc2VkLDkvNC8yMDI2IDExOjI2LCxQQVRIRklORkVSIDI0LDEtNTA5dGgsREpJIE1BVklLLEo2LCJbIiJKNiIiXSIsTG93IDUwMCw0LDUwDQpDbG9zZWQsOS80LzIwMjYgMTI6NTksOS80LzIwMjYgMTg6MjIsU3BlY3RyZSAyLDEtNTA5dGgsQnVtYmxlYmVlLEczLCJbIiJIMS05IiJdIixMb3cgNTAwLCwNCkNsb3NlZCw5LzQvMjAyNiAyMTozNSw5LzQvMjAyNiAyMTowOCxET0cgMzYsMS01MDl0aCxESkkgTUFWSUssTzYsIlsiIk82IiIsIiJPOSIiLCIiUDQiIl0iLExvdyA1MDAsMSwyOA0KQ2xvc2VkLDkvNS8yMDI2IDk6MDAsOS81LzIwMjYgMTQ6MTQsU1BFQ1RSRTIsMS01MDl0aCxCdW1ibGViZWUsRzMsIlsiIkczIiIsIiJIMS05IiJdIixMb3cgNTAwLDUsMTIwDQpDbG9zZWQsOS81LzIwMjYgMTU6MDAsOS81LzIwMjYgMTg6NTQsU1BFQ1RSRTIsMS01MDl0aCxCdW1ibGViZWUsRjEsIlsiIkw3IiIsIiJFMyIiLCIiSzkiIiwiIkYxIiJdIixMb3cgNTAwLDcsMTgwDQpDbG9zZWQsOS81LzIwMjYgMTI6MTEsOS81LzIwMjYgMTE6NDgsRE9HMzYsMS01MDl0aCxESkkgTUFWSUssTzYsIlsiIlA0IiJdIixMb3cgNTAwLDEsMjUNCkNsb3NlZCw5LzUvMjAyNiAxNDozMiw5LzUvMjAyNiAxNDowMCxEb2czNiwxLTUwOXRoLERKSSBNQVZJSyxQNCwiWyIiUDcsIEoxIiJdIixMb3cgNTAwLDEsMjINCkNsb3NlZCw5LzUvMjAyNiAxOToxMiw5LzUvMjAyNiAyMzozNCxTaXJlbiA3LDEtNTA5dGgsUlEtMjhCLE81LCJbIiJPNiIiLCIiTzgiIiwiIk85IiIsIiJQNCIiLCIiUDciIl0iLExvdyA1MDAsMiw2MA0KQ2xvc2VkLDkvNS8yMDI2IDE5OjE0LDkvNS8yMDI2IDE5OjQ0LEJBS0VSNiwxLTUwOXRoLERKSSBNQVZJSyxPNiwiWyIiUDQiIl0iLExvdyA1MDAsMSwzMA0KQ2xvc2VkLDkvNi8yMDI2IDk6MTEsOS82LzIwMjYgMTY6MzMsU1BFQ1RFUiAyLDEtNTA5dGgsQnVtYmVsYmVlLEczLCJbIiJIMS05IiIsIiJJMSIiLCIiSTIiIiwiIkk0IiIsIiJJNSIiLCIiSTcsIEk4IiJdIixMb3cgNTAwLDIsNDANCkNsb3NlZCw5LzYvMjAyNiA5OjE2LDkvNi8yMDI2IDE5OjE1LFNQRUNURVIgMSwxLTUwOXRoLFRTVE9STSxPNCwiWyIiTzQiIiwiIk81IiIsIiJPNyIiLCIiTzgiIiwiIk45IiJdIixMb3cgNTAwLDUsMzANCkNsb3NlZCw5LzYvMjAyNiA5OjIyLDkvNi8yMDI2IDE5OjE1LEJBTlNIRUUgMSwxLTUwOXRoLEZQViAxMCxPNywiWyIiTzQiIiwiIk81IiIsIiJPOCIiLCIiSTEiIiwiIkkyIiIsIiJQNCIiLCIiTjYsIE45IiJdIixMb3cgNTAwLDE1LDIyMA0KQ2xvc2VkLDkvNi8yMDI2IDk6MjQsOS82LzIwMjYgMTk6MjYsRFJBVUdSIDEsMS01MDl0aCxIT1JORVQsTTksIlsiIk44IiIsIiJOOSIiLCIiUDQtOSIiLCIiTzQtOSIiLCIiTjciIl0iLExvdyA1MDAsMCwwDQpDbG9zZWQsOS82LzIwMjYgOToyNiw5LzYvMjAyNiAxOToyNixEUkFVR1IgMiwxLTUwOXRoLEdob3N0IFgsTjYsIlsiIk43LTkiIiwiIk80LTkiIiwiIlAxLTkiIiwiIkkxIiIsIiJJMiIiLCIiSTQiIiwiIkk1IiIsIiJJNyIiLCIiSTgiIiwiIkk2IiIsIiJIMS0zIiIsIiJINiIiXSIsSGlnaCAxNTAwLTMwMDAsMywxNTANCkNsb3NlZCw5LzYvMjAyNiAxMDozOSw5LzYvMjAyNiA5OjE2LEJBS0VSIDIzLDEtNTA5dGgsREpJIE1BVklLLE80LCJbIiJPNSIiLCIiTzYiIiwiIk83IiIsIiJPOCIiXSIsTG93IDUwMCwxLDMwDQpDbG9zZWQsOS82LzIwMjYgMTA6MzksLEJBTlNIRUUgMiwxLTUwOXRoLEZQViAxMCxIMiwiWyIiSDMiIiwiIkg0IiIsIiJINSIiLCIiSDYiIiwiIkk0IiIsIiJJNSIiLCIiSTciIiwiIkk4IiJdIixMb3cgNTAwLCwNCkNsb3NlZCw5LzYvMjAyNiAxMjowOCw5LzYvMjAyNiAxMTo1OCxBQkxFIDExQSwxLTUwOXRoLERKSSBNQVZJSyxPNCwiWyIiTzUiIl0iLExvdyA1MDAsMSwzMA0KQ2xvc2VkLDkvNi8yMDI2IDEyOjE1LDkvNi8yMDI2IDE2OjIyLERPRzEyLDEtNTA5dGgsREpJIE1BVklLLEk4LCJbIiJJOSIiXSIsTG93IDUwMCwyLDEyMA0KQ2xvc2VkLDkvNi8yMDI2IDEzOjUzLDkvNi8yMDI2IDEzOjE4LEdIT1NUIDIsMS01MDl0aCxESkkgTUFWSUssUTQsIlsiIlA2IiIsIiJRNCIiXSIsTG93IDUwMCwxLA0KQ2xvc2VkLDkvNi8yMDI2IDE0OjU1LDkvNi8yMDI2IDE0OjIzLGJha2VyIDEwLDEtNTA5dGgsREpJIE1BVklLLE84LCJbIiJPOCIiLCIiTzciIl0iLExvdyA1MDAsMSw0NQ0KQ2xvc2VkLDkvNy8yMDI2IDE5OjMzLDkvNi8yMDI2IDE5OjI3LGRyYXVnciAxLDEtNTA5dGgsR2hvc3QgWCxHMywiWyIiSDEtOSIiLCIiTjEtOSIiLCIiSTEtOSIiLCIiTzEtOSIiLCIiTTUiIiwiIk02IiIsIiJNOCIiLCIiTTkiIl0iLEhpZ2ggMTUwMC0zMDAwLDgsNDAwDQpDbG9zZWQsOS82LzIwMjYgMTc6NTQsOS82LzIwMjYgMTc6MDcsR2hvc3QgMiwxLTUwOXRoLERKSSBNQVZJSyxQOCwiWyIiUDgsIFA3LCBQNiIiXSIsSGlnaCAxNTAwLTMwMDAsMSwyMA0KQ2xvc2VkLDkvNy8yMDI2IDg6MDAsLFBBVEhGSU5ERVIyNCwxLTUwOXRoLERKSSBNQVZJSyxJNSwiWyIiSTUiIl0iLExvdyA1MDAsMTIsMzAwDQpDbG9zZWQsOS82LzIwMjYgMjA6MTMsOS82LzIwMjYgMjA6NDksQTExQSwxLTUwOXRoLERKSSBNQVZJSyxIMSwiWyIiSDEiIiwiIkgyIiJdIixMb3cgNTAwLDIsNTUNCkNsb3NlZCw5LzcvMjAyNiA4OjI3LDkvNy8yMDI2IDE3OjU4LEJBTlNIRUUxLDEtNTA5dGgsRlBWIDEwLEgyLCJbIiJIMS05IiIsIiJJMS05IiIsIiJONC05IiJdIixMb3cgNTAwLDEwLDIwMA0KQ2xvc2VkLDkvNi8yMDI2IDIyOjMwLDkvNy8yMDI2IDE4OjAwLFNQRUNUUkUxLDEtNTA5dGgsVFNUT1JNLEgyLCJbIiJIMS05IiIsIiJJMS05IiIsIiJONC05IiJdIixMb3cgNTAwLDUsMzANCkNsb3NlZCw5LzYvMjAyNiAyMjozMCw5LzcvMjAyNiAxMzoxNCxEb2cgNDYsMS01MDl0aCxESkkgTUFWSUssTzcsIlsiIk80IiJdIixMb3cgNTAwLDQsMTIwDQpDbG9zZWQsOS82LzIwMjYgMjI6MzMsOS84LzIwMjYgMTo1NyxCQU5TSEVFMiwxLTUwOXRoLFRlYWwgMy9CbGFjayBXaWRvdyxIMiwiWyIiSDEtOSIiLCIiSTEtOSIiLCIiTjQtOSIiXSIsTG93IDUwMCw0MywyMzANCkNsb3NlZCw5LzYvMjAyNiAyMzoxNSw5LzcvMjAyNiAxNzoxMSxTUEVDVFJFMiwxLTUwOXRoLEJ1bWJsZWJlZSxHMywiWyIiRzYiIiwiIkgxLTYiIiwiIk40LTkiIiwiIkkxLTkiIl0iLExvdyA1MDAsMSwxNw0KQ2xvc2VkLDkvNi8yMDI2IDIzOjEzLDkvNi8yMDI2IDIzOjU4LEFibGUxMUEsMS01MDl0aCxESkkgTUFWSUssSDEsIlsiIkgyIiJdIixMb3cgNTAwLDIsNDENCkNsb3NlZCw5LzcvMjAyNiA5OjIyLDkvNy8yMDI2IDg6NDAsRE9HIDM2LDEtNTA5dGgsREpJIE1BVklLLEgzLCJbIiJIOSxPNyIiXSIsTG93IDUwMCwxLDE3DQpDbG9zZWQsOS83LzIwMjYgMTE6MzYsOS83LzIwMjYgMTc6MDAsQUJMRSAxMUEsMS01MDl0aCxESkkgTUFWSUssTzQsIlsiIk81IiJdIixMb3cgNTAwLDEsMzANCkNsb3NlZCw5LzcvMjAyNiAxMjo0MCw5LzcvMjAyNiAxMjowNCxCQUtFUiAzMSwxLTUwOXRoLERKSSBNQVZJSyxOOCwiWyIiTjkiIiwiIk83IiIsIiJIMiIiLCIiSDMiIiwiIkkxIiJdIixMb3cgNTAwLDEsMjUNCkNsb3NlZCw5LzcvMjAyNiAxMzowMyw5LzcvMjAyNiAxNzowMCxET0cgMTIsMS01MDl0aCxESkkgTUFWSUssSDYsIlsiIkk0IiJdIixMb3cgNTAwLDIsNjANCkNsb3NlZCw5LzcvMjAyNiAxNDoxNSw5LzcvMjAyNiAyMDowOCxET0cgNDYsMS01MDl0aCxESkkgTUFWSUssTjYsIlsiIk45IiJdIixMb3cgNTAwLCwNCkNsb3NlZCw5LzcvMjAyNiAxNzo0MCw5LzcvMjAyNiAxNzoyMSxCQUtFUjMxLDEtNTA5dGgsREpJIE1BVklLLE42LCJbIiJONSIiLCIiTjYiIiwiIk44IiIsIiJOOSIiLCIiTzQiIiwiIk83IiJdIixMb3cgNTAwLDEsMzANCkNsb3NlZCw5LzcvMjAyNiAxODoyNiw5LzcvMjAyNiAxNzo1MixET0cgMTQsMS01MDl0aCxESkkgTUFWSUssSDYsIlsiIkg2LCBJNCIiXSIsTG93IDUwMCwxLDI1DQpDbG9zZWQsOS83LzIwMjYgMTg6NDUsOS84LzIwMjYgMTk6NDUsR0hPU1QgMiwxLTUwOXRoLERKSSBNQVZJSyxEMSwiWyIiRDEiIiwiIkMzIiIsIiJJOSIiXSIsTG93IDUwMCwxLDMwDQpDbG9zZWQsOS83LzIwMjYgMjA6MjUsOS83LzIwMjYgMTk6MzQsQmFrZXIgMzEsMS01MDl0aCxESkkgTUFWSUssSDIsIlsiIkgyLCBIMywgSDUsIEg2LCBIOSIiXSIsTG93IDUwMCwxLDUNCkNsb3NlZCw5LzcvMjAyNiAyMjoxNSwsc3BlY3RyZTEsMS01MDl0aCxIRUxJT1MsRzMsIlsiIkgxLTkiIiwiIkc2IiJdIixMb3cgNTAwLDYsMzUNCkNsb3NlZCw4LzI2LzIwMjYgMTM6NDAsLEU3MSwxOCBFT0QsUlEtMjhCLEFEMiwiWyIiQUQyIiJdIixMb3cgNTAwLCwNCkNsb3NlZCw4LzI3LzIwMjYgMjI6MTEsLEs0MUEsMiBGLFJRLTI4QixBRDMsIlsiIkFEMyIiXSIsTG93IDUwMCwxLDEyDQpDbG9zZWQsOS83LzIwMjYgMTg6NTIsOS84LzIwMjYgMToyMixZMzJBLDItMzI1LFRlYWwgMy9CbGFjayBXaWRvdyxIMywiWyIiSDMiIiwiIkgyIiJdIixMb3cgNTAwLDEsMzANCkNsb3NlZCw4LzI1LzIwMjYgMTc6MDIsOC8yNS8yMDI2IDE5OjU1LEY1MiwyLTUwOCxDMTAwLEFINiwiWyIiQUg2LDkgQUk0LDUsOSIiXSIsSGlnaCAxNTAwLTMwMDAsLA0KQ2xvc2VkLDgvMjUvMjAyNiAyMjoyMyw4LzI2LzIwMjYgNToyNyxXNjNBIC8gRjU5LDItNTA4LEMxMDAsQUg2LCJbIiJBSTQtOSIiXSIsSGlnaCAxNTAwLTMwMDAsOCwyNDMNCkNsb3NlZCw4LzI2LzIwMjYgNzoxMiwsVzYzQSwyLTUwOCxDMTAwLEFINiwiWyIiQUkgNCw1LDYsOCw5IiJdIixIaWdoIDE1MDAtMzAwMCwsDQpDbG9zZWQsOC8yNi8yMDI2IDIwOjU3LDgvMjcvMjAyNiAxNTo0NyxGNTIsMi01MDgsQzEwMCxBSTUsIlsiIkFJNCwgNSwgNiwgNyIiXSIsTG93IDUwMCwyLDcyMA0KQ2xvc2VkLDgvMjcvMjAyNiA5OjU2LCxXNjMsMi01MDgsQzEwMCxBSTgsIlsiIkFJNC81LzcvOCIiXSIsSGlnaCAxNTAwLTMwMDAsLA0KQ2xvc2VkLDkvMS8yMDI2IDEyOjA3LCxLNjYsMi01MDgsVGVhbCAzL0JsYWNrIFdpZG93LEo4LCJbIiJKNyIiXSIsTG93IDUwMCwsDQpDbG9zZWQsOS8xLzIwMjYgMTI6MTAsLEs2NiwyLTUwOCxUZWFsIDMvQmxhY2sgV2lkb3csSjgsIlsiIko3IiJdIixMb3cgNTAwLCwNCkNsb3NlZCw5LzEvMjAyNiAxMjoxMywsSzY2LDItNTA4LFRlYWwgMy9CbGFjayBXaWRvdyxKOCwiWyIiSjciIl0iLExvdyA1MDAsLA0KQ2xvc2VkLDkvMy8yMDI2IDExOjU4LCxLNjZBLDItNTA4LFRlYWwgMy9CbGFjayBXaWRvdyxKOCwiWyIiSjciIiwiIko5LCBKNSIiXSIsTG93IDUwMCwsDQpDbG9zZWQsOS8zLzIwMjYgMTE6NTgsLEs2NkEsMi01MDgsQXJjaGVyLEo4LCJbIiJKNyIiLCIiSjUsIEo5IiJdIixMb3cgNTAwLCwNCkNsb3NlZCw5LzMvMjAyNiAyMjo0NSwsSzQyLDItNTA4LFRlYWwgMy9CbGFjayBXaWRvdyxKNiwiWyIiSjYiIl0iLExvdyA1MDAsLA0KQ2xvc2VkLDkvNS8yMDI2IDEwOjA3LDkvNS8yMDI2IDIyOjMwLEM2NkIsMi01MDgsVGVhbCAzL0JsYWNrIFdpZG93LEo0LCJbIiJKNSIiLCIiSjciIiwiIko4IiJdIixMb3cgNTAwLCwNCkNsb3NlZCw5LzYvMjAyNiA3OjAwLDkvNi8yMDI2IDEwOjI1LEsyMywyLTUwOCxUZWFsIDMvQmxhY2sgV2lkb3csSjgsIlsiIko3IiIsIiJJOSwgSTgiIl0iLExvdyA1MDAsMSwxMjANCkNsb3NlZCw5LzYvMjAyNiA3OjAwLDkvNi8yMDI2IDEwOjI1LEsyMywyLTUwOCxBcmNoZXIsSjgsIlsiIko3LCBJOSwgSTgiIl0iLExvdyA1MDAsMSwxMjANCkNsb3NlZCw5LzYvMjAyNiAyMzozMyw5LzcvMjAyNiAxNzowOSxLMjJBLDItNTA4IEIgQ08sQXJjaGVyLEk5LCJbIiJKNyIiLCIiSjgiIiwiIko5IiIsIiJJOCIiXSIsTG93IDUwMCw4LDI0MA0KQ2xvc2VkLDkvNi8yMDI2IDIzOjMzLDkvNy8yMDI2IDE3OjEwLEsyMkEsMi01MDggQiBDTyxUZWFsIDMvQmxhY2sgV2lkb3csSTksIlsiIko3IiIsIiJKOCIiLCIiSjkiIiwiIkk4IiJdIixMb3cgNTAwLDgsMjQwDQpDbG9zZWQsOS8zLzIwMjYgMDowNCw5LzMvMjAyNiAxMDo1OCxLNjZBLDItNTA4dGgsUlEtMjhCLEo1LCJbIiJKNSIiXSIsTG93IDUwMCwxLDYwDQpDbG9zZWQsOS8yLzIwMjYgMjI6MTgsOS8zLzIwMjYgMTA6MjUsSzMwQSwyRixSUS0yOEIsSjgsIlsiIko4IiJdIixMb3cgNTAwLDUsNTUNCkNsb3NlZCw4LzI3LzIwMjYgMTc6NDcsLEY1OSwyRiBVQVMgc2VjdGlvbixDMTAwLEFJOCwiWyIiQUk4LCBBSTksIEFEMiwgQUQzIiJdIixIaWdoIDE1MDAtMzAwMCwsDQpDbG9zZWQsOS81LzIwMjYgMjE6MDgsOS81LzIwMjYgMjM6MDksSzQyQSwyRlVSWSAyLTUwOSxUZWFsIDMvQmxhY2sgV2lkb3csQzMsIlsiIkMzIiJdIixMb3cgNTAwLDQsMTIwDQpDbG9zZWQsOS8zLzIwMjYgMjI6NDQsOS8zLzIwMjYgMjI6MTcsUzJDLDMtMjM0LFJRLTI4QixBSTcsIlsiIkFJNCw3IiJdIixMb3cgNTAwLDEsMzANCkNsb3NlZCw4LzI3LzIwMjYgODo1NSw4LzI3LzIwMjYgMTA6MTAsQjkxLDMtMjUgTUZSQyxDMTAwLEFHNSwiWyIiQUcxLTYiIiwiIkFLMy82IiIsIiJBTDQvNS83LzgiIl0iLEhpZ2ggMTUwMC0zMDAwLDIsODANCkNsb3NlZCw5LzcvMjAyNiAyMDozNiw5LzcvMjAyNiAyMDoyNixMM0EsNDA3IExTQixKVEFBUlMsSTQsIlsiIkkxLCBPNyIiXSIsSGlnaCAxNTAwLTMwMDAsLA0KQ2xvc2VkLDkvMy8yMDI2IDExOjAwLDkvMy8yMDI2IDE0OjQyLEsxMixBIDItNTA4LFJRLTI4QixKNSwiWyIiSjUsOCw5LGs3IiJdIixMb3cgNTAwLCwNCkNsb3NlZCw5LzEvMjAyNiAxMTowMCw5LzEvMjAyNiAxMjo1NixDMTIsQSBDTyAxLTMyNSxDMTAwLFA3LCJbIiJQNCIiXSIsSGlnaCAxNTAwLTMwMDAsMSw2MA0KQ2xvc2VkLDgvMjUvMjAyNiAxNzoxNSw4LzI1LzIwMjYgMTc6NTQsWTEzLEEgQ08gMi0gMzI1LFRlYWwgMy9CbGFjayBXaWRvdyxBRzMsIlsiIkFHMyIiXSIsTG93IDUwMCw0LDM1DQpDbG9zZWQsOC8yNS8yMDI2IDE1OjQ3LDgvMjUvMjAyNiAxNzoxMCxZMTMsQSBDbyAyLTMyNSxUZWFsIDMvQmxhY2sgV2lkb3csQUczLCJbIiJBSDEsIEFHMywgQUc2IiJdIixMb3cgNTAwLDIsMjANCkNsb3NlZCw4LzI1LzIwMjYgMTY6MTgsOC8yNS8yMDI2IDE3OjEyLFkxMyxBIENvIDItMzI1LFRlYWwgMy9CbGFjayBXaWRvdyxBRzMsIlsiIkFHMyIiXSIsTG93IDUwMCw0LDMwDQpDbG9zZWQsOC8yNi8yMDI2IDc6MDMsOC8yNi8yMDI2IDE3OjUwLFkxM0EsQSBDbyAyLTMyNSxUZWFsIDMvQmxhY2sgV2lkb3csQUczLCJbIiJBRzMsIEFMOSwgQUgxLEFNNyIiXSIsTG93IDUwMCwsDQpDbG9zZWQsOC8yNi8yMDI2IDc6MDgsLFkxMSxBIENvIDItMzI1LFRlYWwgMy9CbGFjayBXaWRvdyxBRzMsIlsiIkFHMywgQUw5LCBBSDEsQU03IiJdIixMb3cgNTAwLDEsMjMNCkNsb3NlZCw5LzMvMjAyNiAwOjM4LDkvMy8yMDI2IDY6MjksWTEzLEEgY28gMi0zMjUsVGVhbCAzL0JsYWNrIFdpZG93LFA1LCJbIiJQNCIiXSIsTG93IDUwMCwxLDIwDQpDbG9zZWQsOS8zLzIwMjYgMTY6NDUsOS8zLzIwMjYgODozOSxZMTNBLEEgQ28gMi0zMjUsVGVhbCAzL0JsYWNrIFdpZG93LFA1LCJbIiJQNCIiXSIsTG93IDUwMCwsDQpDbG9zZWQsOS8zLzIwMjYgMTk6MzQsOS8zLzIwMjYgMjI6MDQsSzEzQixBIGNvIDItNTA4LFJRLTI4QixKNSwiWyIiSjUsNiIiXSIsTG93IDUwMCw1LDExMA0KQ2xvc2VkLDgvMjYvMjAyNiAxNjozMyw4LzI2LzIwMjYgMTc6MDYsQzEwQSwiQSBDbywgMS0zMjUgUElSIixUZWFsIDMvQmxhY2sgV2lkb3csQUcxLCJbIiJBRzEiIl0iLExvdyA1MDAsMSw0NQ0KQ2xvc2VkLDgvMjYvMjAyNiAxNzo0NSw4LzI2LzIwMjYgMTk6MjEsQzY2QSwiQSBDbywgMS0zMjUgUElSIixUZWFsIDMvQmxhY2sgV2lkb3csQUw3LCJbIiJBSzkiIl0iLExvdyA1MDAsMSwxODANCkNsb3NlZCw4LzI3LzIwMjYgODoyNCwsQzEwQSwiQSBjbywgMS0zMjUgUElSIixUZWFsIDMvQmxhY2sgV2lkb3csQUc0LCJbIiJBRzEsQUw3IiJdIixMb3cgNTAwLCwNCkNsb3NlZCw5LzYvMjAyNiA3OjMyLDkvNi8yMDI2IDg6MjgsQzIxQSxCIENPIDEtMjM1LFJRLTI4QixQNCwiWyIiUDQiIl0iLExvdyA1MDAsMSwyMA0KQ2xvc2VkLDgvMjcvMjAyNiAxNjoyMiw4LzI3LzIwMjYgMjA6MDUsQzIwLEIgQ28tIDEtMzI1LFRlYWwgMy9CbGFjayBXaWRvdyxBSzksIlsiIkFMNyIiXSIsTG93IDUwMCwyLDM3DQpDbG9zZWQsOS8zLzIwMjYgMTk6MDUsOS8zLzIwMjYgMjE6MzEsQzIyQSxCIGNvIDEtMzI1LFJRLTI4QixQNywiWyIiTzkiIl0iLExvdyA1MDAsLA0KQ2xvc2VkLDgvMjUvMjAyNiAxNTowNiw4LzI1LzIwMjYgMTY6NTYsWTIxLEIgQ28gMi0zMjUsVGVhbCAzL0JsYWNrIFdpZG93LEFIMiwiWyIiQUgxLCAyLCBBTTgiIl0iLEhpZ2ggMTUwMC0zMDAwLDEsMjUNCkNsb3NlZCw4LzI1LzIwMjYgMTU6MDYsOC8yNS8yMDI2IDE4OjU2LFkyMSxCIENvIDItMzI1LFRlYWwgMy9CbGFjayBXaWRvdyxBSDIsIlsiIkFIMSwgMiwgQU04IiJdIixIaWdoIDE1MDAtMzAwMCwxLDMNCkNsb3NlZCw4LzI1LzIwMjYgMTU6MDYsOC8yNi8yMDI2IDE4OjU2LFkyMSxCIENvIDItMzI1LFRlYWwgMy9CbGFjayBXaWRvdyxBSDIsIlsiIkFIMSwgMiwgQU04IiJdIixIaWdoIDE1MDAtMzAwMCwxLDI1DQpDbG9zZWQsOC8yNS8yMDI2IDE1OjA2LDgvMjYvMjAyNiAxODo1NixZMjEsQiBDbyAyLTMyNSxUZWFsIDMvQmxhY2sgV2lkb3csQUgyLCJbIiJBSDEsIDIsIEFNOCIiXSIsSGlnaCAxNTAwLTMwMDAsMSwyNQ0KQ2xvc2VkLDgvMjUvMjAyNiAxNTowNiw4LzI1LzIwMjYgMTg6NTQsWTIxLEIgQ28gMi0zMjUsVGVhbCAzL0JsYWNrIFdpZG93LEFIMiwiWyIiQUgxLCAyLCBBTTgiIl0iLEhpZ2ggMTUwMC0zMDAwLDQsNjMNCkNsb3NlZCw4LzI2LzIwMjYgNzoxNiw4LzI2LzIwMjYgMTk6NTMsWTIwQSxCIENvIDItMzI1LFRlYWwgMy9CbGFjayBXaWRvdyxBSDEsIlsiIkFIMSwgMiwgQU00LCA1LCA3LCA4IiJdIixMb3cgNTAwLDEsMTUNCkNsb3NlZCw4LzI3LzIwMjYgMTA6MDQsOC8yNy8yMDI2IDE3OjA5LFkyMyxCIENvIDItMzI1LFRlYWwgMy9CbGFjayBXaWRvdyxBTTcsIlsiIkFNMSw0LDciIl0iLExvdyA1MDAsMSwNCkNsb3NlZCw4LzI3LzIwMjYgMTg6MTEsOC8yNy8yMDI2IDIwOjUwLFkyMyxCIENPIDItMzI1LFRlYWwgMy9CbGFjayBXaWRvdyxBTTQsIlsiIkFNMSwgQU00LCBBTTciIl0iLExvdyA1MDAsMyw1Nw0KQ2xvc2VkLDkvMy8yMDI2IDI6MTYsOS8zLzIwMjYgNzoxMCxZMjAsQiBjbyAyLTMyNSxUZWFsIDMvQmxhY2sgV2lkb3csUDUsIlsiIlA0LCA1IiJdIixMb3cgNTAwLDAsDQpDbG9zZWQsOC8yNy8yMDI2IDk6MzcsOC8yNy8yMDI2IDEwOjQ4LEsyMEEsQiBDTyAyNTAsUlEtMjhCLEFJOCwiWyIiQUk5IiJdIixMb3cgNTAwLDEsNDUNCkNsb3NlZCw4LzI2LzIwMjYgODowMiwsSzIwLEIgQ28gMjUwIDgsUlEtMjhCLEFJNywiWyIiQUg2LTksIEFJNy04IiJdIixMb3cgNTAwLCwNCkNsb3NlZCw4LzI3LzIwMjYgMjA6MjcsOC8yNy8yMDI2IDExOjEzLEsyMixCIGNvIDI1MDgsVGVhbCAzL0JsYWNrIFdpZG93LEFEMywiWyIiQUQzLCBBRDYiIl0iLExvdyA1MDAsMSwxMDANCkNsb3NlZCw5LzcvMjAyNiAyMDoyNyw5LzgvMjAyNiAyOjEwLEsyMCxCIENPIDItNTA4LFRlYWwgMy9CbGFjayBXaWRvdyxIMiwiWyIiTjciIiwiIk44IiIsIiJOOSIiLCIiSDEiIiwiIkgyIiIsIiJIMyIiXSIsTG93IDUwMCwxLDEwDQpDbG9zZWQsOS83LzIwMjYgMjA6MzIsLEsyMCxCIENPIDItNTA4LEFyY2hlcixIMiwiWyIiTjciIiwiIk44IiIsIiJOOSIiLCIiSDEiIiwiIkgyIiIsIiJIMyIiXSIsTG93IDUwMCwxLDEwDQpDbG9zZWQsOS8zLzIwMjYgMjE6MzMsOS80LzIwMjYgMTI6MTMsWTIyQiwiQiBjbywgMi0zMjUiLFRlYWwgMy9CbGFjayBXaWRvdyxQNiwiWyIiUDUiIl0iLExvdyA1MDAsMSwzMA0KQ2xvc2VkLDkvNi8yMDI2IDExOjI2LDkvNi8yMDI2IDE5OjI1LFkyMCwiQiBDbywgMi0zMjUiLFJRLTI4QixPNSwiWyIiTzUiIiwiIk80IiIsIiJONyIiXSIsTG93IDUwMCwyLDQwDQpDbG9zZWQsOS82LzIwMjYgMTU6MTgsOS82LzIwMjYgMTU6MTEsWTIxLCJCIENvLCAyLTMyNSIsUlEtMjhCLE81LCJbIiJPNSwgTzQsIE42IiJdIixMb3cgNTAwLDEsNDANCkNsb3NlZCw5LzYvMjAyNiAxNjo1Nyw5LzYvMjAyNiAxOTozNixZMjMsIkIgQ28sIDItMzI1IixSUS0yOEIsTzUsIlsiIk81IiIsIiJPNCwgTzcsIE43LCBOOSwgSDMiIiwiIk44IiJdIixMb3cgNTAwLDEsMjANCkNsb3NlZCw5LzcvMjAyNiA4OjM0LDkvOC8yMDI2IDI6MDYsWTIwQSwiQiBDbywgMi0zMjUiLFJRLTI4QixOOSwiWyIiSDMiIiwiIkg2IiIsIiJINSIiLCIiSDIiIl0iLExvdyA1MDAsMCwwDQpDbG9zZWQsOC8xMi8yMDI2IDE1OjEyLDgvMTMvMjAyNiAwOjAwLEIwMyxCLzEtMjMsUlEtMjhCLFA0LCJbIiJQNCIiLCIiUDUiIl0iLExvdyA1MDAsOCwyMDMNCkNsb3NlZCw4LzI3LzIwMjYgMjI6MDcsOC8yNy8yMDI2IDIyOjQyLEMyM0EsQmNvIDEtMzI1LEdob3N0IFgsQUw4LCJbIiJBTDkiIl0iLEhpZ2ggMTUwMC0zMDAwLDEsMjcNCkNsb3NlZCw4LzI1LzIwMjYgMjE6MjAsOC8yNS8yMDI2IDIwOjUyLEsyMCxCY28gMi01MDgsVGVhbCAzL0JsYWNrIFdpZG93LEFINiwiWyIiQUg2LCBBSTQiIl0iLExvdyA1MDAsMSwyMw0KQ2xvc2VkLDkvNS8yMDI2IDExOjQ3LDkvNS8yMDI2IDIyOjI0LFkyM0EsIkJjbywgMi0zMjUiLFRlYWwgMy9CbGFjayBXaWRvdyxQNiwiWyIiUDYiIl0iLExvdyA1MDAsLA0KQ2xvc2VkLDkvNS8yMDI2IDE2OjI4LDkvNi8yMDI2IDU6NDQsWTIwQSxCcmF2byAyLTMyNSxUZWFsIDMvQmxhY2sgV2lkb3csUDQsIlsiIk81LCBPNiIiXSIsTG93IDUwMCwzLDMwDQpDbG9zZWQsOC8yNi8yMDI2IDg6MzQsOC8yNi8yMDI2IDE2OjAwLEszMEEsQyAyLTUwOCxSUS0yOEIsQUg2LCJbIiJBTDEsIEFMNCIiXSIsTG93IDUwMCwwLDANCkNsb3NlZCw5LzIvMjAyNiAxNjoyNSwsSzMzLEMgMi01MDgsVGVhbCAzL0JsYWNrIFdpZG93LEo3LCJbIiJKNyIiXSIsTG93IDUwMCwxLDYwDQpDbG9zZWQsOC8yNy8yMDI2IDEwOjU1LDgvMjcvMjAyNiAxMTo0MSxZMzIsQyBDbyAyLTMyNSxUZWFsIDMvQmxhY2sgV2lkb3csQU00LCJbIiJBTTEvNC83IiJdIixMb3cgNTAwLDEsMzcNCkNsb3NlZCw4LzI2LzIwMjYgMTE6NTYsLEsxM0EsQyBDTyAyLTUwOCxUZWFsIDMvQmxhY2sgV2lkb3csQUk1LCJbIiJBSTUsNiw4IiJdIixMb3cgNTAwLCwNCkNsb3NlZCw4LzI2LzIwMjYgMTE6NTYsLEsxM0EsQyBDTyAyLTUwOCxUZWFsIDMvQmxhY2sgV2lkb3csQUk1LCJbIiJBSTUsNiw4IiJdIixMb3cgNTAwLCwNCkNsb3NlZCw4LzI3LzIwMjYgMTA6NDEsOC8yNy8yMDI2IDE4OjE1LEszMyxDIENPIDItNTA4LFRlYWwgMy9CbGFjayBXaWRvdyxBTDgsIlsiIkFHMiIiXSIsTG93IDUwMCwxLDI0DQpDbG9zZWQsOS8zLzIwMjYgMTY6MDUsOS8zLzIwMjYgMTY6MDIsWTMzQSwiQywgMi0zMjUgQUlSIixUZWFsIDMvQmxhY2sgV2lkb3csUDQsIlsiIlA0IiIsIiJQNSIiXSIsTG93IDUwMCwxLDIwDQpDbG9zZWQsOS81LzIwMjYgMTc6MjEsOS81LzIwMjYgMjI6MzQsWTMwQSwiQywgMi0zMjUgQUlSIixUZWFsIDMvQmxhY2sgV2lkb3csUDQsIlsiIlA0IiIsIiJPNiIiXSIsTG93IDUwMCw5LDUwDQpDbG9zZWQsOS81LzIwMjYgMjE6MjAsOS81LzIwMjYgMjM6MDcsSzMxLENPQlJBIDItNTA4LFRlYWwgMy9CbGFjayBXaWRvdyxKNywiWyIiRDEiIl0iLExvdyA1MDAsMCwwDQpDbG9zZWQsOS81LzIwMjYgMjA6NTMsLFNJUkVONyxISEMgMS01MDksVGVhbCAzL0JsYWNrIFdpZG93LE81LCJbIiJPNSIiLCIiTzYiIiwiIk84IiIsIiJPOSIiLCIiUDQiIiwiIlA3IiJdIixMb3cgNTAwLDIsNjANCkNsb3NlZCw4LzI3LzIwMjYgMjA6MzAsOC8yNy8yMDI2IDIwOjUzLFc2MixISEMgMi0zMjUgQUlSLEMxMDAsQUw2LCJbIiJBTDMsIEFMNiwgQU0xLCBBTTIsIEFNNCwgQU01IiJdIixIaWdoIDE1MDAtMzAwMCwxLDM0DQpDbG9zZWQsOS81LzIwMjYgNzo1MCw5LzUvMjAyNiAyMjozMCxDNjZCLCJISEMgU2NvdXRzLCAxLTMyNSIsVGVhbCAzL0JsYWNrIFdpZG93LE81LCJbIiJPNiIiLCIiTzgiIiwiIk85IiJdIixIaWdoIDE1MDAtMzAwMCwxLDE1DQpDbG9zZWQsOC8yNi8yMDI2IDI6NTIsOC8yNi8yMDI2IDU6NTMsQzY2QixISEMgU0NUIDEtMzI1LFJRLTI4QixBRjMsIlsiIkFGNiIiLCIiQUc0IiIsIiJBRzEiIl0iLExvdyA1MDAsMSwzMA0KQ2xvc2VkLDgvMzEvMjAyNiA2OjI3LDgvMzEvMjAyNiA5OjAzLFkwM0EsIkhIQywgMi0zMjUgQUlSIixDMTAwLFA5LCJbIiJQNSwgUDYsIFA4LCxQOSIiXSIsSGlnaCAxNTAwLTMwMDAsLA0KQ2xvc2VkLDkvNS8yMDI2IDExOjEyLDkvNS8yMDI2IDIyOjQ0LFkwMiwiTUNQLCAyLTMyNSIsQzEwMCxQNCwiWyIiTzMiIiwiIk82IiIsIiJPOSIiLCIiUDEiIiwiIlAyIiIsIiJQNCIiLCIiUDUiIiwiIlA3IiIsIiJQOCIiXSIsSGlnaCAxNTAwLTMwMDAsLA0KQ2xvc2VkLDgvMjQvMjAyNiAxODo1Miw4LzI0LzIwMjYgMjE6MDcsRUFHTEUgMjBCLE1GUkMsU0tZTE9SRCxBSDksIlsiIkFJNC05IiIsIiJBSCA2LTkiIl0iLEhpZ2ggMTUwMC0zMDAwLDEsMTINCkNsb3NlZCw4LzI2LzIwMjYgMToxNSw4LzI2LzIwMjYgODowMCxFQUdMRSAyOCxNRlJDLFNLWUxPUkQsQUg5LCJbIiJBSTQtOSIiLCIiQUUxIiIsIiJBSjQiIiwiIkFKNyIiLCIiQUo1IiIsIiJBSjgiIiwiIkFEMSxBRDIiIl0iLEhpZ2ggMTUwMC0zMDAwLDIsOTY3DQpDbG9zZWQsOC8yNS8yMDI2IDY6NDAsOC8yNS8yMDI2IDY6MjEsRUFHTEUgMjBCLE1GUkMsR2hvc3QgWCxBSDksIlsiIkFJNC05IiIsIiJBSDYiIiwiIkFEMS0zIiIsIiJBRTEiIiwiIkFKNCIiLCIiQUo3IiJdIixIaWdoIDE1MDAtMzAwMCw0LDIxNw0KQ2xvc2VkLDgvMjUvMjAyNiA2OjQ2LDgvMjUvMjAyNiA2OjIxLEVBR0xFIDIwQixNRlJDLEdob3N0IFgsQUg5LCJbIiJBSTQtOSIiLCIiQUg2IiIsIiJBRDEtMyIiLCIiQUUxIiIsIiJBSjQiIiwiIkFKNyIiXSIsSGlnaCAxNTAwLTMwMDAsMSwzMg0KQ2xvc2VkLDgvMjYvMjAyNiAxMjo0MCwsRUFHTEUgMjAsTUZSQyxHaG9zdCBYLEFIOSwiWyIiQUk3LzgvOSBBSjciIl0iLEhpZ2ggMTUwMC0zMDAwLCwNCkNsb3NlZCw4LzI2LzIwMjYgMjA6MzksLEI4OEgsTUZSQyxUZWFsIDMvQmxhY2sgV2lkb3csQUMzLCJbIiJBSDksIEFJNywiIiwiIkFEMSIiXSIsTG93IDUwMCw0LDQxDQpDbG9zZWQsOC8yNi8yMDI2IDIyOjA1LCxBMTBOLE1GUkMsR2hvc3QgWCxBRDEsIlsiIkFJNyIiLCIiQUg5IiIsIiJBQzMiIl0iLEhpZ2ggMTUwMC0zMDAwLDQsMjQwDQpDbG9zZWQsOS8xLzIwMjYgMTA6NDksLEVBR0xFIDIwLE1GUkMsR2hvc3QgWCxQOSwiWyIiUTciIiwiIlE4IiIsIiJLMS05IiIsIiJFMS05IiJdIixIaWdoIDE1MDAtMzAwMCwsDQpDbG9zZWQsOS8xLzIwMjYgMTM6MDEsLEI4OEgsTUZSQyxUZWFsIDMvQmxhY2sgV2lkb3csTzYsIlsiIk82IiJdIixMb3cgNTAwLCwNCkNsb3NlZCw5LzIvMjAyNiAxNDoxMywsQjg4RSxNZnJjLFRlYWwgMy9CbGFjayBXaWRvdyxPNiwiWyIiTzYiIl0iLExvdyA1MDAsLA0KQ2xvc2VkLDkvMi8yMDI2IDIyOjMyLCxBMTQsTUZSQyxHaG9zdCBYLFA2LCJbIiJQMS05IiIsIiJPNC04IiJdIixIaWdoIDE1MDAtMzAwMCw2LDM2NQ0KQ2xvc2VkLDkvMy8yMDI2IDEyOjIwLDkvMy8yMDI2IDEyOjUyLEVBR0xFIDIwLE1GUkMsU0tZTE9SRCxQNiwiWyIiUDQiIiwiIlA1IiIsIiJQNyIiLCIiUDgiIiwiIlA5IiIsIiJPNCIiLCIiTzUiIiwiIk82IiIsIiJPNyIiLCIiTzgiIiwiIk85IiJdIixIaWdoIDE1MDAtMzAwMCwxLDY4DQpDbG9zZWQsOS8zLzIwMjYgMTM6NDksOS8zLzIwMjYgMTQ6MTQsRUFHTEUgMjAsTUZSQyxHaG9zdCBYLFA2LCJbIiJPNCIiLCIiTzUiIiwiIk82IiIsIiJPNyIiLCIiTzgiIiwiIk85IiIsIiJQNCIiLCIiUDUiIiwiIlA2IiIsIiJQNyIiLCIiUDgiIiwiIlA5IiJdIixIaWdoIDE1MDAtMzAwMCwsNzANCkNsb3NlZCw5LzMvMjAyNiAxNToxNCwsRUFHTEUgMjAsTUZSQyxHaG9zdCBYLFA2LCJbIiJwNSwgcDQsIG80LCBvNSwgbzYsIG42LCBuOSIiLCIicDksIGozLCBqNiwgajcsIGo4LCBqOSIiLCIiUDgsIEo1LCBKMiIiXSIsSGlnaCAxNTAwLTMwMDAsMywxODANCkNsb3NlZCw5LzUvMjAyNiA1OjAwLDkvNS8yMDI2IDE4OjU2LEVBR0xFIDIwLE1GUkMsR2hvc3QgWCxQNywiWyIiUDQgLCBPNC05IiIsIiJONiw5IiJdIixIaWdoIDE1MDAtMzAwMCw4LDQ4Ng0KQ2xvc2VkLDkvNS8yMDI2IDExOjMwLDkvNS8yMDI2IDE5OjAxLEVBR0xFIDIwLE1GUkMsU0tZTE9SRCxQNywiWyIiUDctOSIiLCIiSTEtOSIiLCIiSDEiIiwiIkgyIiIsIiJIMyIiLCIiSjciIiwiIko4IiJdIixIaWdoIDE1MDAtMzAwMCw4LDQ4Ng0KQ2xvc2VkLDkvNi8yMDI2IDc6MDAsLEExME4sTUZSQyxHaG9zdCBYLEo5LCJbIiJKNyIiLCIiSjgiIiwiIkk4IiIsIiJJOSIiLCIiRDEiIiwiIkQyIiIsIiJEMyIiLCIiQzIiIiwiIkMzIiIsIiJJMS0yIDQ1NiIiXSIsSGlnaCAxNTAwLTMwMDAsOSw1NDANCkNsb3NlZCw5LzYvMjAyNiA3OjAwLDkvNi8yMDI2IDc6NTMsQTEwTixNRlJDLFNLWUxPUkQsSjksIlsiIko3LCBKOCwgSTgsIEk5LCBEMSwgRDIsIEQzLCBDMiwgQzMiIiwiIkkxLTIgNDU2IiJdIixIaWdoIDE1MDAtMzAwMCwxLDMwDQpDbG9zZWQsOS82LzIwMjYgMTE6MzIsOS82LzIwMjYgMTk6MDMsRTI4LE1GUkMsU0tZTE9SRCxPNSwiWyIiTzQiIiwiIk83IiIsIiJPOCIiLCIiTjUiIiwiIk42IiIsIiJOOCIiLCIiTjkiIiwiIkgyIiIsIiJIMyIiLCIiSDYiIiwiIkkxIiIsIiJJNCIiLCIiSTUiIl0iLEhpZ2ggMTUwMC0zMDAwLDYsMjQwDQpDbG9zZWQsOS82LzIwMjYgMTE6MzIsOS82LzIwMjYgMTk6MDMsRTI4LE1GUkMsR2hvc3QgWCxPNSwiWyIiTzQiIiwiIk83IiIsIiJPOCIiLCIiTjUiIiwiIk42IiIsIiJOOCIiLCIiTjkiIiwiIkgyIiIsIiJIMyIiLCIiSDYiIiwiIkkxIiIsIiJJNCIiLCIiSTUiIl0iLEhpZ2ggMTUwMC0zMDAwLDYsMjQwDQpDbG9zZWQsOS82LzIwMjYgMjI6MjUsOS83LzIwMjYgMTg6MzEsQTE0LE1GUkMsR2hvc3QgWCxPOCwiWyIiTjctOSIiLCIiTzgsIE80IiIsIiJPNyIiLCIiSDEtNiIiXSIsSGlnaCAxNTAwLTMwMDAsNSwyODkNCkNsb3NlZCw5LzcvMjAyNiAxMToxMyw5LzcvMjAyNiAxNjo0NSxFQUdMRSAyMCxNRlJDLEdob3N0IFgsTzgsIlsiIk80IiIsIiJPNyIiLCIiTjQiIiwiIk41IiIsIiJONiIiLCIiTjciIiwiIk44IiIsIiJOOSIiLCIiSDEiIiwiIkgyIiIsIiJIMyIiLCIiSDQiIiwiIkg1IiIsIiJINiIiXSIsSGlnaCAxNTAwLTMwMDAsNCwyNDANCkNsb3NlZCw5LzcvMjAyNiAxMjoyOCw5LzcvMjAyNiAxNzoyNCxCOTEsTUZSQyxDMTAwLE42LCJbIiJONSIiLCIiTjYiIiwiIk44IiIsIiJOOSIiLCIiTjQsIE43IiIsIiJIMS0zIiJdIixIaWdoIDE1MDAtMzAwMCwzLDEyMA0KQ2xvc2VkLDkvNy8yMDI2IDE5OjE0LDkvOC8yMDI2IDI6MTAsQTEwTixNRlJDLEdob3N0IFgsTjYsIlsiIk40IiIsIiJONSIiLCIiTjYiIiwiIk43IiIsIiJOOCIiLCIiTjkiIiwiIkgxIiIsIiJIMiIiLCIiSDMiIiwiIkg0IiIsIiJINSIiLCIiSDYiIl0iLEhpZ2ggMTUwMC0zMDAwLDgsNTIyDQpDbG9zZWQsOS83LzIwMjYgMjA6NTksOS84LzIwMjYgMTo1MixCOTEsTUZSQyxDMTAwLEgyLCJbIiJIMSIiLCIiSDIiIiwiIk43IiIsIiJOOCIiXSIsSGlnaCAxNTAwLTMwMDAsNCwxNTINCkNsb3NlZCw4LzI3LzIwMjYgMTc6MzIsOC8yNy8yMDI2IDIyOjM1LEMyLE1GUkMgMS0zMjUsQzEwMCxBRjMsIlsiIkFLNiwgQUs5LCBBSzMsIEFMNywgQUw0LCBBTDUsIEFMOCwgQUcxLCBBRzIgICIiXSIsSGlnaCAxNTAwLTMwMDAsNCwxMjANCkNsb3NlZCw5LzYvMjAyNiAxNDo1Nyw5LzYvMjAyNiAxODo1MyxDMixNRlJDIDEtMzI1LEMxMDAsTzUsIlsiIk81LCBPNCwgTzgsIE83IiJdIixIaWdoIDE1MDAtMzAwMCwzLDYwDQpDbG9zZWQsOC8yNi8yMDI2IDI6NTYsOC8yNi8yMDI2IDg6NTMsSzY2LE1GUkMgMi84MixUZWFsIDMvQmxhY2sgV2lkb3csQUg2LCJbIiJBSTciIiwiIkFJNCIiLCIiQUg0LTkiIl0iLExvdyA1MDAsMSw5MA0KQ2xvc2VkLDgvMjcvMjAyNiAxMjo0Nyw4LzI3LzIwMjYgMjA6MjksSzY2LE1GUkMgMi84MixUZWFsIDMvQmxhY2sgV2lkb3csQUUxLCJbIiJBRDMiIiwiIkFJOSIiLCIiQUUxIiIsIiJBSjciIl0iLExvdyA1MDAsLA0KQ2xvc2VkLDgvMjcvMjAyNiAxMjo0NywsSzY2LE1GUkMgMi84MixUZWFsIDMvQmxhY2sgV2lkb3csQUUxLCJbIiJBRDMiIiwiIkFJOSIiLCIiQUUxIiIsIiJBSjciIl0iLExvdyA1MDAsNCwxMjANCkNsb3NlZCw4LzI3LzIwMjYgMjA6MjAsLEs2NixNRlJDIDIvODIsQXJjaGVyLEFFMSwiWyIiQUQzIiJdIixMb3cgNTAwLDQsMTIwDQpDbG9zZWQsOS8yLzIwMjYgMTA6MTksOS8yLzIwMjYgMjM6MTAsSzY2LE1GUkMgMi84MixUZWFsIDMvQmxhY2sgV2lkb3csSjksIlsiIko1LzgiIl0iLExvdyA1MDAsMSwzMA0KQ2xvc2VkLDkvMi8yMDI2IDEwOjE5LDkvMi8yMDI2IDIzOjEwLEs2NixNRlJDIDIvODIsVGVhbCAzL0JsYWNrIFdpZG93LEo5LCJbIiJKNS84IiJdIixMb3cgNTAwLDEsMzANCkNsb3NlZCw5LzIvMjAyNiAxMjo1MCw5LzIvMjAyNiAyMzoxMCxLNjYsTUZSQyAyLzgyLFRlYWwgMy9CbGFjayBXaWRvdyxKNiwiWyIiSjUiIiwiIko4IiIsIiJKOSIiXSIsTG93IDUwMCwxLDMwDQpDbG9zZWQsOS80LzIwMjYgMTE6MDksOS80LzIwMjYgODoyMSxLNjYsTUZSQyAyLzgyLEFyY2hlcixKNiwiWyIiSjYiIl0iLExvdyA1MDAsMywzMA0KQ2xvc2VkLDkvNi8yMDI2IDEyOjAzLDkvNi8yMDI2IDE3OjMwLEs2NixNRlJDIDIvODIsVGVhbCAzL0JsYWNrIFdpZG93LEg5LCJbIiJIMiIiLCIiSDMiIiwiIkg2IiIsIiJIOSIiXSIsTG93IDUwMCwwLDANCkNsb3NlZCw5LzYvMjAyNiAxOjI2LDkvNi8yMDI2IDE6MjAsWTQxLE1GUkMgMjMyNSxBcmNoZXIsTzYsIlsiIk80LDUiIiwiIk42IiJdIixMb3cgNTAwLDAsMA0KQ2xvc2VkLDgvMjYvMjAyNiA5OjAwLDgvMjUvMjAyNiAxODowOCxZNDBBLE1GUkMgMi0zMjUsQzEwMCxBSDQsIlsiIkFHMywgQUc2LCBBRzksIEFIMSwgQUgyLCBBSDQsIEFINSwgQUg3LCBBSDgiIl0iLEhpZ2ggMTUwMC0zMDAwLDEwLA0KQ2xvc2VkLDgvMjcvMjAyNiAxNDo1OCw4LzI3LzIwMjYgMTk6MzAsWTQwLE1GUkMgMi0zMjUsQXJjaGVyLEFMNSwiWyIiQUw2IiJdIixMb3cgNTAwLCwNCkNsb3NlZCw5LzUvMjAyNiAyMTo1MSw5LzYvMjAyNiAwOjIwLFk0MSxNRlJDIDItMzI1LFRlYWwgMy9CbGFjayBXaWRvdyxQNCwiWyIiTzUiIiwiIk82IiJdIixMb3cgNTAwLDAsMA0KQ2xvc2VkLDkvNi8yMDI2IDE6MjcsOS82LzIwMjYgMzoxMCxZNDBBLE1GUkMgMi0zMjUsQzEwMCxPNiwiWyIiTzUsIE84LCBPOSIiLCIiUDEsUDQsUDciIl0iLEhpZ2ggMTUwMC0zMDAwLDIsODENCkNsb3NlZCw5LzYvMjAyNiAxOjMwLDkvNi8yMDI2IDE6MjAsWTQxLE1GUkMgMi0zMjUsVGVhbCAzL0JsYWNrIFdpZG93LE82LCJbIiJPNCw1IiIsIiJONyIiXSIsTG93IDUwMCwxLDIwDQpDbG9zZWQsOS8zLzIwMjYgMTE6MTcsOS8zLzIwMjYgMjA6MjgsWTQyQiwiTUZSQywgMi0zMjUiLFJRLTI4QixQNSwiWyIiUDYsUDgiIl0iLExvdyA1MDAsLA0KQ2xvc2VkLDkvNS8yMDI2IDIyOjQ3LDkvNS8yMDI2IDIyOjQyLEM2NEEsTVBDIDEzMjUsUlEtMjhCLFA3LCJbIiJQNyIiXSIsTG93IDUwMCwxLDE1DQpDbG9zZWQsOS8zLzIwMjYgMTA6MDAsOS8zLzIwMjYgMjA6NDQsQzQxLE1QQyAxLTMyNSxDMTAwLFA3LCJbIiJQNywgUDQsIE82LCBPOSIiXSIsSGlnaCAxNTAwLTMwMDAsLA0KQ2xvc2VkLDkvNS8yMDI2IDI6MDIsOS81LzIwMjYgMTU6MzksQzQwQSxNUEMgMS0zMjUsQzEwMCxQNywiWyIiUDQsIE82LCBPOSIiXSIsSGlnaCAxNTAwLTMwMDAsMywxODANCkNsb3NlZCw5LzUvMjAyNiAxODo0OSw5LzYvMjAyNiA1OjQ3LEM0MSxNUEMgMS0zMjUsQzEwMCxQOCwiWyIiUDQiIiwiIlA1IiIsIiJQNyIiLCIiTzYiIiwiIk85IiIsIiJPNSwgTzgiIl0iLEhpZ2ggMTUwMC0zMDAwLDIsMTIwDQpDbG9zZWQsOS81LzIwMjYgMTg6NTYsOS82LzIwMjYgNTo0MyxDNDEsTVBDIDEtMzI1LEFyY2hlcixQOCwiWyIiUDQiIiwiIlA1IiIsIiJQNyIiLCIiTzYiIiwiIk85IiJdIixMb3cgNTAwLDIsMTIzDQpDbG9zZWQsOS82LzIwMjYgMjo0OSw5LzYvMjAyNiAyOjI1LEM2NEEsTVBDIDEtMzI1LFJRLTI4QixPOSwiWyIiTzkiIl0iLExvdyA1MDAsMCwwDQpDbG9zZWQsOS84LzIwMjYgMDoyMSw5LzgvMjAyNiAyOjEzLFk2NixNUEMgMi0zMjUsQzEwMCxOOSwiWyIiTjgiIiwiIk45IiIsIiJIMiIiLCIiSDMiIl0iLEhpZ2ggMTUwMC0zMDAwLDAsMA0KQ2xvc2VkLDkvOC8yMDI2IDA6NTYsOS84LzIwMjYgMjoxMyxZNjYsTVBDIDItMzI1LFRlYWwgMy9CbGFjayBXaWRvdyxOOSwiWyIiTjgiIiwiIk45IiIsIiJIMiIiLCIiSDMiIl0iLExvdyA1MDAsMCwwDQpDbG9zZWQsOS84LzIwMjYgMTowMSw5LzgvMjAyNiAyOjEzLFk2NixNUEMgMi0zMjUsQXJjaGVyLE45LCJbIiJOOSIiLCIiTjgiIiwiIkgyIiIsIiJIMyIiXSIsTG93IDUwMCwwLDANCkNsb3NlZCw5LzMvMjAyNiAwOjE2LDkvMy8yMDI2IDk6MTUsVzYzQSxNUEMgMi01MDgsQzEwMCxKNiwiWyIiSjctOC05IiJdIixIaWdoIDE1MDAtMzAwMCw1LDE1OA0KQ2xvc2VkLDkvMy8yMDI2IDE0OjQ5LDkvMy8yMDI2IDIwOjM5LFc2MyxNUEMgMi01MDgsQzEwMCxKNiwiWyIiSjUsIEo2LCBKNywgSjgsIEo5IiJdIixIaWdoIDE1MDAtMzAwMCwsDQpDbG9zZWQsOS81LzIwMjYgMDo1Miw5LzYvMjAyNiA1OjQ1LFc2MyxNUEMgMi01MDgsQzEwMCxKOCwiWyIiSjcsIEo4LCBEMSwgRDIiIl0iLEhpZ2ggMTUwMC0zMDAwLDIsMTIwDQpDbG9zZWQsOC8yNS8yMDI2IDE2OjE0LDgvMjUvMjAyNiAyMToyOCxZNDAsTVBDIFN0cmlrZSBQTFQgMi0zMjUsVGVhbCAzL0JsYWNrIFdpZG93LEFINCwiWyIiQUg0IiJdIixMb3cgNTAwLDEsMjUNCkNsb3NlZCw4LzI1LzIwMjYgMjE6MjIsOC8yNS8yMDI2IDIxOjM0LFk0MCxNUEMgU3RyaWtlIFBMVCAyLTMyNSxUZWFsIDMvQmxhY2sgV2lkb3csQUg0LCJbIiJBSDQiIl0iLExvdyA1MDAsMSwxOA0KQ2xvc2VkLDgvMjcvMjAyNiAxNDo0Myw4LzI3LzIwMjYgMTk6MzUsWTQwLE1QQyBTdHJpa2UgUExUIDItMzI1LFRlYWwgMy9CbGFjayBXaWRvdyxBTTcsIlsiIkFMIDEsIEFMMiwgQUwzLCBBTDQsIEFMNSwgQUw2LCBBTTEsIEFNNCwgQU03IiJdIixMb3cgNTAwLDMsMTAwDQpDbG9zZWQsOC8yNy8yMDI2IDE0OjU1LDgvMjcvMjAyNiAxOTozMCxZNDAsTVBDIFN0cmlrZSBQTFQgMi0zMjUsQXJjaGVyLEFMNSwiWyIiQUw2IiJdIixMb3cgNTAwLCwNCkNsb3NlZCw5LzMvMjAyNiAxMzozOSw5LzMvMjAyNiAxMzo0MixDNjZBLE1UUiAxLTMyNSxSUS0yOEIsUDgsIlsiIlA4IiJdIixMb3cgNTAwLDEsMTUNCkNsb3NlZCw5LzMvMjAyNiAxODo0OCw5LzMvMjAyNiAxODoyMixDNjRBLE1UUiAxLTMyNSxSUS0yOEIsUDgsIlsiIlA4IiJdIixMb3cgNTAwLDIsMTUNCkNsb3NlZCw4LzI1LzIwMjYgMjE6MDQsOC8yNS8yMDI2IDIwOjUzLEM2NCxNVFIgTVBDIDEtMzI1LFRlYWwgMy9CbGFjayBXaWRvdyxBRzUsIlsiIkFHNSIiXSIsTG93IDUwMCwxLDIzDQpDbG9zZWQsOS81LzIwMjYgMTc6NDksOS81LzIwMjYgMTc6MzMsQzY0QSwiTVRSIFBMVCwgTVBDLCAxLTMyNSIsUlEtMjhCLFA4LCJbIiJQOCIiXSIsTG93IDUwMCwxLDE1DQpDbG9zZWQsOS82LzIwMjYgODoxOCw5LzYvMjAyNiA3OjM0LEM2NEEsIk1UUiBQTFQsIE1QQywgMS0zMjUiLFJRLTI4QixPOSwiWyIiTzkiIl0iLExvdyA1MDAsMSwxNw0KQ2xvc2VkLDkvNy8yMDI2IDExOjEwLDkvNy8yMDI2IDEwOjI1LEM2NEEsIk1UUiBQTFQsIE1QQywgMS0zMjUiLFJRLTI4QixPNCwiWyIiTzQiIl0iLExvdyA1MDAsMSwxNQ0KQ2xvc2VkLDgvMjcvMjAyNiA4OjI3LDgvMjcvMjAyNiAxNjowNCxDNjRBLCJNVFIsIE1QQywgMS0zMjUiLFRlYWwgMy9CbGFjayBXaWRvdyxBRzQsIlsiIkFHNCIiXSIsTG93IDUwMCwxLDMxDQpDbG9zZWQsOS80LzIwMjYgMTg6MTIsOS81LzIwMjYgMDoyNixFNzEsT1BTIEdST1VQIFRGUyxSUS0yOEIsUDgsIlsiIlA4IiIsIiJQOSIiLCIiSjIiIiwiIkozIiJdIixMb3cgNTAwLDQsMTIwDQpDbG9zZWQsOS8zLzIwMjYgODozNiw5LzMvMjAyNiAxMjo1NSxFNzEsT1NDQVIgVEYgNSxSUS0yOEIsUDgsIlsiIkoyLzMiIl0iLExvdyA1MDAsMSwzNw0KQ2xvc2VkLDkvNi8yMDI2IDk6NDAsOS82LzIwMjYgMTE6MjcsQzY2QyxTQ09VVFMgMS0zMjUsVGVhbCAzL0JsYWNrIFdpZG93LE83LCJbIiJPNyIiXSIsTG93IDUwMCwxLDEyMA0KQ2xvc2VkLDgvMjYvMjAyNiA0OjU3LDgvMjYvMjAyNiA0OjE5LFk2NkEsU2NvdXRzIDItMzI1LFJRLTI4QixBTDksIlsiIkFMOSIiXSIsTG93IDUwMCwxLDIwDQpDbG9zZWQsOC8yNy8yMDI2IDEwOjAwLDgvMjcvMjAyNiAxMDo0MCxZNjZDLFNjb3V0cyAyLTMyNSxSUS0yOEIsQU00LCJbIiJBTTQiIl0iLExvdyA1MDAsMSwzMA0KQ2xvc2VkLDgvMjYvMjAyNiA1OjAzLDgvMjYvMjAyNiA4OjAwLEM2NixTQ1QgMS0zMjUsUlEtMjhCLEFGMywiWyIiQUs5IiIsIiJBTDQiIiwiIkFMNSIiLCIiQUw3IiIsIiJBTDgiIl0iLExvdyA1MDAsMiw2MA0KQ2xvc2VkLDkvMi8yMDI2IDIzOjA4LDkvMy8yMDI2IDEwOjE2LFk2NkEsU0NUIDItMzI1LEMxMDAsUDUsIlsiIlA0LDUiIl0iLEhpZ2ggMTUwMC0zMDAwLDEsMzAwDQpDbG9zZWQsOS8zLzIwMjYgMDo1Niw5LzMvMjAyNiA2OjU1LFk2NkEsU0NUIDItMzI1LFJRLTI4QixQNSwiWyIiUDQsNSIiXSIsTG93IDUwMCwzLDc1DQpDbG9zZWQsOC8yNy8yMDI2IDEyOjE4LCxZNjZBLFNDVFMgMi0zMjUsUlEtMjhCLEFNMiwiWyIiQU01IiJdIixMb3cgNTAwLDgsOTANCkNsb3NlZCw4LzI3LzIwMjYgMTU6MTksOC8yNy8yMDI2IDE3OjQ3LFk2NkEsU0NUcyAyLTMyNSxSUS0yOEIsQUw2LCJbIiJBTDIsIDMsIDUsIDYiIl0iLExvdyA1MDAsLA0KQ2xvc2VkLDkvMy8yMDI2IDEyOjI0LDkvMy8yMDI2IDE1OjA3LFk2NixTQ1RzIDItMzI1LFJRLTI4QixQNSwiWyIiUDQvNSIiXSIsTG93IDUwMCwyLDEyMA0KQ2xvc2VkLDkvMy8yMDI2IDE4OjU0LCxZNjYsU0NUcyAyLTMyNSxSUS0yOEIsUDUsIlsiIlA0IFA1IiJdIixMb3cgNTAwLDMsMTA2DQpDbG9zZWQsOS81LzIwMjYgMTA6MTksOS82LzIwMjYgNTo1MCxZNjYsU0NUcyAyLTMyNSxUZWFsIDMvQmxhY2sgV2lkb3csUDQsIlsiIlA0IiIsIiJQNSIiLCIiTzQiIiwiIk81IiIsIiJPNiIiLCIiTzciIiwiIk84IiIsIiJPOSIiXSIsTG93IDUwMCwxNCw0MjANCkNsb3NlZCw5LzYvMjAyNiA1OjM5LDkvNi8yMDI2IDY6NTEsWTY2LFNDVHMgMi0zMjUsVGVhbCAzL0JsYWNrIFdpZG93LE82LCJbIiIwNC05IiJdIixMb3cgNTAwLDEsMzANCkNsb3NlZCw5LzMvMjAyNiAxMzoxNCw5LzMvMjAyNiAyMToxMSxDNjZCLCJTQ1RzLCAxLTMyNSIsUlEtMjhCLE82LCJbIiJPOSIiLCIiUDQiIiwiIlA3IiJdIixMb3cgNTAwLCwNCkNsb3NlZCw4LzI3LzIwMjYgMTU6MDgsOC8yNy8yMDI2IDE1OjAzLFMzMEQsU0YsRlBWIDcsSTcsIlsiIkk3IiJdIixMb3cgNTAwLDEsMjgNCkNsb3NlZCw4LzI3LzIwMjYgMTo1NCwsUzRSLFNPRkQsRlBWIDUsSTYsIlsiIkk5IiJdIixMb3cgNTAwLDIsMzANCkNsb3NlZCw4LzI3LzIwMjYgMjA6NDksOC8yNy8yMDI2IDIwOjM1LFM0UixTT0ZELEZQViAzLEk0LCJbIiJJNCwgSTUsIEk3LCBJOCIiXSIsTG93IDUwMCwyLDIwDQpDbG9zZWQsOC8zMS8yMDI2IDE4OjU4LDgvMzEvMjAyNiAyMDo0NyxTT0ZELFNPRkQsRlBWIDUsQUw4LCJbIiJBTDkiIiwiIkFNNyIiLCIiQUcyLTMiIiwiIkFIMSIiXSIsTG93IDUwMCwyLDMwDQpDbG9zZWQsOS8xLzIwMjYgMTU6MzQsOS8xLzIwMjYgMTY6NDEsUzIyRyxTT0ZELEZQViAzLEFHNSwiWyIiQUc1IiJdIixMb3cgNTAwLDEsMQ0KQ2xvc2VkLDkvMi8yMDI2IDE4OjUzLDkvMi8yMDI2IDIwOjM5LFM0UixTT0ZELEZQViA1LE40LCJbIiJONCwgTjciIl0iLExvdyA1MDAsMiwzMA0KQ2xvc2VkLDkvMi8yMDI2IDE4OjU2LDkvMi8yMDI2IDIwOjQwLFM0UixTT0ZELERKSSBNQVZJSyxONCwiWyIiTjQsIE43IiJdIixMb3cgNTAwLDIsMzANCkNsb3NlZCw5LzUvMjAyNiAyMToyNiw5LzYvMjAyNiAwOjMzLFM0UixTT0ZELERKSSBNQVZJSyxBSTksIlsiIkFJOSIiLCIiQUo3IiIsIiJBRDMiIiwiIkFFMSIiXSIsTG93IDUwMCw4LDI0MA0KQ2xvc2VkLDkvNC8yMDI2IDE5OjA1LDkvNC8yMDI2IDIxOjQ1LFM0UixTT0ZELERKSSBNQVZJSyxBSTksIlsiIkFJOSIiLCIiQUo3IiIsIiJBRDMiIiwiIkFFMSIiXSIsTG93IDUwMCw0LDEyMA0KQ2xvc2VkLDkvNC8yMDI2IDE5OjAzLCxTNFIsU09GRCxGUFYgNSxBSTksIlsiIkFJOSIiLCIiQUo3IiIsIiJBRDMiIiwiIkFFMSIiXSIsTG93IDUwMCw0LDEyMA0KQ2xvc2VkLDkvNS8yMDI2IDIxOjI2LDkvNi8yMDI2IDA6MzMsUzRSLFNPRkQsRlBWIDUsQUk5LCJbIiJBSTkiIiwiIkFKNyIiLCIiQUQzIiIsIiJBRTEiIl0iLExvdyA1MDAsOCwyNDANCkNsb3NlZCw5LzUvMjAyNiAyMToyNiw5LzYvMjAyNiAwOjM0LFM0UixTT0ZELEZQViA3LEFJOSwiWyIiQUk5IiIsIiJBSjciIiwiIkFEMyIiLCIiQUUxIiJdIixMb3cgNTAwLDgsMjQwDQpDbG9zZWQsOS83LzIwMjYgMTA6NTUsOS83LzIwMjYgMTc6MTcsU09GLVAsU1BFQ0lBTCBGT1JDRVMsSE9STkVULEFNNCwiWyIiQU00IiJdIixMb3cgNTAwLCwNCkNsb3NlZCw5LzcvMjAyNiAxODoxNiwsU09GLVAsU1BFQ0lBTCBGT1JDRVMsSE9STkVULEFNNCwiWyIiQU00IiJdIixMb3cgNTAwLDMsMzMNCkNsb3NlZCw5LzYvMjAyNiAxNjoxOCw5LzYvMjAyNiAyMjo0MSxFNzEsVDUgT1BTIEdST1VQLFJRLTI4QixJOSwiWyIiSTkiIiwiIko3IiIsIiJDMyIiLCIiRDEiIl0iLExvdyA1MDAsNCwxMjANCkNsb3NlZCw4LzI1LzIwMjYgMTk6NDYsOC8yNS8yMDI2IDIzOjQxLEU3MSxUQVNLIEZvcmNlIDUsUlEtMjhCLEFINCwiWyIiQUg0IiJdIixMb3cgNTAwLCwNCkNsb3NlZCw4LzI3LzIwMjYgMjA6MjQsOC8yNy8yMDI2IDIyOjE1LEU3MSxURiA0NSxSUS0yOEIsQUg2LCJbIiJBSDYiIl0iLExvdyA1MDAsNCwxMjANCkNsb3NlZCw5LzMvMjAyNiAwOjAwLCxFNzEsVEY1LFRlYWwgMy9CbGFjayBXaWRvdyxQOCwiWyIiSjIsMyIiXSIsTG93IDUwMCwxLDMwDQpDbG9zZWQsOS81LzIwMjYgMTM6MTMsOS81LzIwMjYgMTM6NDUsRTcxLFRGNSBPU0NBUixSUS0yOEIsSjMsIlsiIkozIiJdIixMb3cgNTAwLDEsMzANCkNsb3NlZCw5LzMvMjAyNiAxNDoxNyw5LzMvMjAyNiAxNDozNCxGNDksIndoaXRlIGZhbGNvbiBNQ1AsIDItMzI1IEFJUiIsQzEwMCxQNSwiWyIicDEtOSwgTzQtOSIiXSIsSGlnaCAxNTAwLTMwMDAsNCwyMTANCg==", BinaryEncoding.Base64),
		        [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]
		    ),
		    Promoted = Table.PromoteHeaders(RawCsv, [PromoteAllScalars=true]),
		    Normalized = fn_NormalizeRotationList(Promoted, "26-10")
		in
		    Normalized
	lineageTag: b728451c-7a2e-5986-8fa2-f05e4dc94a67

	annotation PBI_NavigationStepName = Navigation

	annotation PBI_ResultType = Table

/// Cloud-native SharePoint.Files connector to PlansEMC -> AVIATION/Archive/Achive Keypad Trackers (zero local paths, 100% Service refreshable).
expression SRC_Archive_Folder_Raw =
		let
		    IsEnabled = Text.Upper(Text.Trim(if p_Enable_Archive_Folder = null then "YES" else p_Enable_Archive_Folder)) = "YES",
		    HubUrl = fn_CleanSharePointUrl(p_Archive_Hub_Site_URL),
		    EmptyFiles = #table({"Content", "Name", "Extension", "Folder Path"}, {}),
		    Files =
		        if (not IsEnabled) or HubUrl = "" then EmptyFiles
		        else
		            let
		                AllSiteFiles = SharePoint.Files(HubUrl, [ApiVersion = 15]),
		                InArchiveFolder = Table.SelectRows(
		                    AllSiteFiles,
		                    each
		                        let
		                            fp = Text.Lower(if [Folder Path] = null then "" else [Folder Path]),
		                            nm = if [Name] = null then "" else [Name],
		                            ext = Text.Lower(if [Extension] = null then "" else [Extension])
		                        in
		                            (
		                                Text.Contains(fp, "achive keypad trackers")
		                                or Text.Contains(fp, "achive%20keypad%20trackers")
		                                or Text.Contains(fp, "archive keypad trackers")
		                                or Text.Contains(fp, "archive%20keypad%20trackers")
		                            )
		                            and (not Text.StartsWith(nm, "~$"))
		                            and List.Contains({".csv", ".xlsx", ".xls"}, ext)
		                )
		            in
		                Table.SelectColumns(InArchiveFolder, {"Content", "Name", "Extension", "Folder Path"})
		in
		    Files
	lineageTag: a216bae2-55b0-5ed1-b65d-bf33c207a2ad

	annotation PBI_NavigationStepName = Navigation

	annotation PBI_ResultType = Table

/// Optional Rotation_Calendar.csv / .xlsx reader inside Achive Keypad Trackers to pin exact T-1 dates for archived rotations.
expression SRC_Archive_Calendar =
		let
		    EmptyCal = #table(
		        type table [Rotation = text, MBCT_Unit = text, T1_Start_Date = date, RSOI_Days = Int64.Type, FOF_Days = Int64.Type],
		        {}
		    ),
		    CalFiles = Table.SelectRows(SRC_Archive_Folder_Raw, each Text.Contains(Text.Lower([Name]), "rotation_calendar")),
		    Result =
		        if Table.RowCount(CalFiles) = 0 then EmptyCal
		        else
		            let
		                Row0 = CalFiles{0},
		                Ext = Text.Lower(Row0[Extension]),
		                RawTbl =
		                    try (
		                        if Ext = ".csv" then
		                            Table.PromoteHeaders(
		                                Csv.Document(Row0[Content], [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
		                                [PromoteAllScalars=true]
		                            )
		                        else
		                            let
		                                Wb = Excel.Workbook(Row0[Content], true),
		                                Sheets = Table.SelectRows(Wb, each [Kind] = "Sheet" or [Kind] = "Table")
		                            in
		                                if Table.RowCount(Sheets) > 0 then Sheets{0}[Data] else EmptyCal
		                    ) otherwise EmptyCal,
		                Normalized = Table.TransformRows(
		                    RawTbl,
		                    (r) =>
		                        let
		                            rot = Text.Trim(try Text.From(Record.FieldOrDefault(r, "Rotation", "")) otherwise ""),
		                            mbct = Text.Trim(try Text.From(Record.FieldOrDefault(r, "MBCT_Unit", "Archived RTU")) otherwise "Archived RTU"),
		                            t1Raw = Record.FieldOrDefault(r, "T1_Start_Date", null),
		                            t1 = try Date.From(t1Raw) otherwise try Date.FromText(Text.Trim(Text.From(t1Raw))) otherwise null,
		                            rsoi = try Int64.From(Record.FieldOrDefault(r, "RSOI_Days", 10)) otherwise 10,
		                            fof = try Int64.From(Record.FieldOrDefault(r, "FOF_Days", 14)) otherwise 14
		                        in
		                            {rot, if mbct = "" then "Archived RTU" else mbct, t1, rsoi, fof}
		                ),
		                ValidRows = List.Select(Normalized, each _{0} <> ""),
		                Out = #table(
		                    type table [Rotation = text, MBCT_Unit = text, T1_Start_Date = date, RSOI_Days = Int64.Type, FOF_Days = Int64.Type],
		                    ValidRows
		                )
		            in
		                Out
		in
		    Result
	lineageTag: 27ac0766-a6f3-52e5-b7cb-c7b0e65b06ec

	annotation PBI_NavigationStepName = Navigation

	annotation PBI_ResultType = Table

/// Automatically ingests and normalizes every CSV/Excel rotation tracker dropped into PlansEMC -> AVIATION/Archive/Achive Keypad Trackers.
expression SRC_Archive_Missions =
		let
		    EmptySchema = #table(
		        {
		            "Mission_Key", "Rotation", "MSN_Status", "Flight_Status", "Report_Time", "Report_Date",
		            "Mission_Closed", "EST_MSN_Duration", "OC_T_Callsign", "Unit_Raw", "Unit_Clean",
		            "Force", "Aircraft_Raw", "Aircraft_Clean", "Launch_Keypad", "MSN_Keypad_Raw",
		            "MSN_Altitude_Raw", "Alt_Min", "Alt_Max", "Altitude_Band", "In_Admin_Buffer",
		            "Total_Flights", "Total_Flight_Minutes", "Minutes_Outlier_Flag", "Flight_Hours", "Monitoring_Net",
		            "UAS_Tracker_Num", "SM_Rank_Name", "SM_Battle_Roster", "Emergency_Contact", "Notes", "Lost_Crashed",
		            "_Archive_FileName"
		        },
		        {}
		    ),
		    DataFiles = Table.SelectRows(SRC_Archive_Folder_Raw, each not Text.Contains(Text.Lower([Name]), "rotation_calendar")),
		    ParsedList =
		        if Table.RowCount(DataFiles) = 0 then {}
		        else List.Transform(
		            Table.ToRecords(DataFiles),
		            (f) =>
		                let
		                    ext = Text.Lower(f[Extension]),
		                    rotCode = fn_ExtractRotationCode(f[Name]),
		                    rawTbl =
		                        try (
		                            if ext = ".csv" then
		                                Table.PromoteHeaders(
		                                    Csv.Document(f[Content], [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
		                                    [PromoteAllScalars=true]
		                                )
		                            else
		                                let
		                                    wb = Excel.Workbook(f[Content], true),
		                                    sheets = Table.SelectRows(wb, each [Kind] = "Sheet" or [Kind] = "Table")
		                                in
		                                    if Table.RowCount(sheets) > 0 then sheets{0}[Data] else #table({}, {})
		                        ) otherwise #table({}, {}),
		                    norm =
		                        if Table.RowCount(rawTbl) = 0 then EmptySchema
		                        else Table.AddColumn(fn_NormalizeRotationList(rawTbl, rotCode), "_Archive_FileName", each f[Name], type text)
		                in
		                    norm
		        ),
		    Combined = if List.Count(ParsedList) = 0 then EmptySchema else Table.Combine(ParsedList)
		in
		    Combined
	lineageTag: 00f5e3b1-cc8e-53b9-a946-6121203547ec

	annotation PBI_NavigationStepName = Navigation

	annotation PBI_ResultType = Table

/// Live SharePoint List Slot 1 (configure via Edit Parameters in Power BI Service or Desktop — STOP URL at Team name).
expression SRC_Live_Slot_1 =
		let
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
		    IsEnabled = Text.Upper(Text.Trim(if p_Live1_Enable = null then "NO" else p_Live1_Enable)) = "YES",
		    RotCode = Text.Trim(if p_Live1_Rotation = null then "27-03" else p_Live1_Rotation),
		    CleanSiteUrl = fn_CleanSharePointUrl(p_Live1_Site_URL),
		    ListTitle = Text.Trim(if p_Live1_List_Name = null then "" else p_Live1_List_Name),
		    Result =
		        if (not IsEnabled) or CleanSiteUrl = "" then EmptySchema
		        else
		            let
		                SiteTables = SharePoint.Tables(CleanSiteUrl, [Implementation="2.0", ViewMode="All"]),
		                Matched = Table.SelectRows(SiteTables, each Text.Upper(Text.Trim([Title])) = Text.Upper(ListTitle)),
		                RawList =
		                    if Table.RowCount(Matched) > 0 then Matched{0}[Items]
		                    else error "Live Slot 1: SharePoint list '" & ListTitle & "' not found at " & CleanSiteUrl & ". Available lists: " & Text.Combine(List.FirstN(SiteTables[Title], 25), ", ")
		            in
		                fn_NormalizeRotationList(RawList, RotCode)
		in
		    Result
	lineageTag: f2fc6af5-1357-5655-94d2-fd6f3fc41cae

	annotation PBI_NavigationStepName = Navigation

	annotation PBI_ResultType = Table

/// Live SharePoint List Slot 2 for simultaneous overlapping rotations.
expression SRC_Live_Slot_2 =
		let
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
		    IsEnabled = Text.Upper(Text.Trim(if p_Live2_Enable = null then "NO" else p_Live2_Enable)) = "YES",
		    RotCode = Text.Trim(if p_Live2_Rotation = null then "27-04" else p_Live2_Rotation),
		    CleanSiteUrl = fn_CleanSharePointUrl(p_Live2_Site_URL),
		    ListTitle = Text.Trim(if p_Live2_List_Name = null then "" else p_Live2_List_Name),
		    Result =
		        if (not IsEnabled) or CleanSiteUrl = "" then EmptySchema
		        else
		            let
		                SiteTables = SharePoint.Tables(CleanSiteUrl, [Implementation="2.0", ViewMode="All"]),
		                Matched = Table.SelectRows(SiteTables, each Text.Upper(Text.Trim([Title])) = Text.Upper(ListTitle)),
		                RawList =
		                    if Table.RowCount(Matched) > 0 then Matched{0}[Items]
		                    else error "Live Slot 2: SharePoint list '" & ListTitle & "' not found at " & CleanSiteUrl & ". Available lists: " & Text.Combine(List.FirstN(SiteTables[Title], 25), ", ")
		            in
		                fn_NormalizeRotationList(RawList, RotCode)
		in
		    Result
	lineageTag: 64c5d60d-2925-5da4-941a-87384de54a43

	annotation PBI_NavigationStepName = Navigation

	annotation PBI_ResultType = Table

/// Live SharePoint List Slot 3 for simultaneous overlapping rotations.
expression SRC_Live_Slot_3 =
		let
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
		    IsEnabled = Text.Upper(Text.Trim(if p_Live3_Enable = null then "NO" else p_Live3_Enable)) = "YES",
		    RotCode = Text.Trim(if p_Live3_Rotation = null then "27-05" else p_Live3_Rotation),
		    CleanSiteUrl = fn_CleanSharePointUrl(p_Live3_Site_URL),
		    ListTitle = Text.Trim(if p_Live3_List_Name = null then "" else p_Live3_List_Name),
		    Result =
		        if (not IsEnabled) or CleanSiteUrl = "" then EmptySchema
		        else
		            let
		                SiteTables = SharePoint.Tables(CleanSiteUrl, [Implementation="2.0", ViewMode="All"]),
		                Matched = Table.SelectRows(SiteTables, each Text.Upper(Text.Trim([Title])) = Text.Upper(ListTitle)),
		                RawList =
		                    if Table.RowCount(Matched) > 0 then Matched{0}[Items]
		                    else error "Live Slot 3: SharePoint list '" & ListTitle & "' not found at " & CleanSiteUrl & ". Available lists: " & Text.Combine(List.FirstN(SiteTables[Title], 25), ", ")
		            in
		                fn_NormalizeRotationList(RawList, RotCode)
		in
		    Result
	lineageTag: feae4b46-6842-5116-a83b-7b2b3dfe95bc

	annotation PBI_NavigationStepName = Navigation

	annotation PBI_ResultType = Table

/// Offline embedded FY26 Fort Polk (31.045N, -93.192W) daily weather baseline (Mar-Sep 2026, knots & inches) for instant zero-credential refresh.
expression SRC_Weather_Embedded_FY26 =
		let
		    RawCsv = Csv.Document(
		        Binary.FromText("V2VhdGhlcl9EYXRlLFByZWNpcF9JbixSYWluX0luLFdpbmRfTWF4X2t0LFdpbmRfR3VzdF9rdCxUZW1wX01heF9GLFRlbXBfTWluX0YsV01PX0NvZGUsV2VhdGhlcl9EZXNjDQoyMDI2LTAzLTAxLDAuMDAwLDAuMDAwLDcuOSwxNi45LDc5LjEsNTMuNywzLFBhcnRseSBDbG91ZHkgLyBPdmVyY2FzdA0KMjAyNi0wMy0wMiwwLjAwMCwwLjAwMCw2LjgsMTQuMCw3OS40LDUzLjAsMyxQYXJ0bHkgQ2xvdWR5IC8gT3ZlcmNhc3QNCjIwMjYtMDMtMDMsMC4wMTIsMC4wMTIsMTAuNSwyMy4zLDgxLjMsNjAuMSw1MSxEcml6emxlDQoyMDI2LTAzLTA0LDAuMDEyLDAuMDEyLDguNiwxOC45LDgzLjAsNjUuMCw1MSxEcml6emxlDQoyMDI2LTAzLTA1LDAuMDAwLDAuMDAwLDkuMiwyMC44LDgxLjcsNjYuNCwzLFBhcnRseSBDbG91ZHkgLyBPdmVyY2FzdA0KMjAyNi0wMy0wNiwwLjE3MywwLjE3MywxMi4wLDI5LjcsODAuMyw2Ni4zLDYzLFJhaW4NCjIwMjYtMDMtMDcsMS4wODMsMS4wODMsMTAuMSwyOC4yLDgwLjEsNjMuMyw2NSxSYWluDQoyMDI2LTAzLTA4LDAuNjEwLDAuNjEwLDUuNSwxMy40LDcyLjAsNjMuMyw2MyxSYWluDQoyMDI2LTAzLTA5LDAuNTkxLDAuNTkxLDkuOSwyMC40LDc1LjEsNjUuOCw2MyxSYWluDQoyMDI2LTAzLTEwLDAuMDM1LDAuMDM1LDExLjksMjUuMSw4Mi4yLDcwLjEsNTEsRHJpenpsZQ0KMjAyNi0wMy0xMSwwLjc5OSwwLjc5OSwxMS44LDI3LjYsODAuNyw1Ny4wLDY1LFJhaW4NCjIwMjYtMDMtMTIsMC4wMDgsMC4wMDgsMTMuMiwyOS45LDYyLjUsNDUuMCw1MSxEcml6emxlDQoyMDI2LTAzLTEzLDAuMDAwLDAuMDAwLDYuNywxNC40LDcyLjIsNDEuNiwwLENsZWFyIFNreQ0KMjAyNi0wMy0xNCwwLjAwMCwwLjAwMCw5LjQsMjAuNCw3NS4wLDUxLjEsMyxQYXJ0bHkgQ2xvdWR5IC8gT3ZlcmNhc3QNCjIwMjYtMDMtMTUsMC4zMjcsMC4zMjcsMTYuNywzNS4yLDgwLjMsNTUuMiw2MyxSYWluDQoyMDI2LTAzLTE2LDAuMDAwLDAuMDAwLDE1LjMsMzIuNSw1NS4yLDM2LjgsMyxQYXJ0bHkgQ2xvdWR5IC8gT3ZlcmNhc3QNCjIwMjYtMDMtMTcsMC4wMDAsMC4wMDAsNi4yLDE0LjQsNTUuNywzMC43LDMsUGFydGx5IENsb3VkeSAvIE92ZXJjYXN0DQoyMDI2LTAzLTE4LDAuMDAwLDAuMDAwLDguMiwxNi43LDY3LjksMzkuNCwzLFBhcnRseSBDbG91ZHkgLyBPdmVyY2FzdA0KMjAyNi0wMy0xOSwwLjAwMCwwLjAwMCw4LjIsMTYuMSw3Ni45LDQ2LjgsMyxQYXJ0bHkgQ2xvdWR5IC8gT3ZlcmNhc3QNCjIwMjYtMDMtMjAsMC4wMDAsMC4wMDAsOC44LDE4LjcsNzkuMyw1NC40LDMsUGFydGx5IENsb3VkeSAvIE92ZXJjYXN0DQoyMDI2LTAzLTIxLDAuMDAwLDAuMDAwLDkuNiwyMS4wLDgxLjYsNTguNSwzLFBhcnRseSBDbG91ZHkgLyBPdmVyY2FzdA0KMjAyNi0wMy0yMiwwLjAwMCwwLjAwMCwxMS4xLDI0LjEsODIuMSw2MS4yLDMsUGFydGx5IENsb3VkeSAvIE92ZXJjYXN0DQoyMDI2LTAzLTIzLDAuMDAwLDAuMDAwLDcuMSwxNS43LDgyLjAsNTkuMywzLFBhcnRseSBDbG91ZHkgLyBPdmVyY2FzdA0KMjAyNi0wMy0yNCwwLjAwMCwwLjAwMCw1LjQsMTEuMSw4MC4xLDU1LjIsMyxQYXJ0bHkgQ2xvdWR5IC8gT3ZlcmNhc3QNCjIwMjYtMDMtMjUsMC4wMDAsMC4wMDAsNy40LDE1LjQsODEuNCw1OC4wLDMsUGFydGx5IENsb3VkeSAvIE92ZXJjYXN0DQoyMDI2LTAzLTI2LDAuMDAwLDAuMDAwLDkuMywyMC42LDgwLjQsNTguNiwzLFBhcnRseSBDbG91ZHkgLyBPdmVyY2FzdA0KMjAyNi0wMy0yNywwLjAwNCwwLjAwNCwxMy44LDI5LjQsODMuOSw2MC41LDUxLERyaXp6bGUNCjIwMjYtMDMtMjgsMC4wMDAsMC4wMDAsMTEuNiwyNS4zLDcwLjMsNTIuNywyLFBhcnRseSBDbG91ZHkgLyBPdmVyY2FzdA0KMjAyNi0wMy0yOSwwLjAwMCwwLjAwMCw2LjksMTUuOSw3OS45LDUwLjQsMSxQYXJ0bHkgQ2xvdWR5IC8gT3ZlcmNhc3QNCjIwMjYtMDMtMzAsMC4wMTIsMC4wMTIsOC42LDE5LjIsODMuMiw2MS4yLDUxLERyaXp6bGUNCjIwMjYtMDMtMzEsMC4wMzksMC4wMzksMTAuNCwyNC4xLDgxLjYsNjMuNSw1MyxEcml6emxlDQoyMDI2LTA0LTAxLDAuMDQzLDAuMDQzLDExLjcsMjUuMSw4My4wLDY2LjIsNTMsRHJpenpsZQ0KMjAyNi0wNC0wMiwwLjAzMSwwLjAzMSwxMS4zLDI2LjYsODEuMCw2OC40LDUxLERyaXp6bGUNCjIwMjYtMDQtMDMsMC4xMDYsMC4xMDYsMTEuNiwyNy4wLDgyLjksNjkuMiw2MSxSYWluDQoyMDI2LTA0LTA0LDAuNjY1LDAuNjY1LDkuNCwyMy41LDgzLjUsNjMuMCw2MyxSYWluDQoyMDI2LTA0LTA1LDAuMDIwLDAuMDIwLDExLjAsMjMuNyw2OS4wLDU2LjYsNTEsRHJpenpsZQ0KMjAyNi0wNC0wNiwwLjAwMCwwLjAwMCwxMC4zLDIzLjcsNzEuMSw1MS40LDMsUGFydGx5IENsb3VkeSAvIE92ZXJjYXN0DQoyMDI2LTA0LTA3LDAuMDAwLDAuMDAwLDcuOSwxOS4wLDc1LjQsNDcuNiwzLFBhcnRseSBDbG91ZHkgLyBPdmVyY2FzdA0KMjAyNi0wNC0wOCwwLjAwMCwwLjAwMCw3LjEsMTcuNSw4MS4xLDUyLjUsMyxQYXJ0bHkgQ2xvdWR5IC8gT3ZlcmNhc3QNCjIwMjYtMDQtMDksMC4wMjAsMC4wMjAsOC4wLDIwLjQsODAuOSw1Ny42LDUxLERyaXp6bGUNCjIwMjYtMDQtMTAsMC4wNTEsMC4wNTEsOC4wLDE4LjUsODIuMyw1OC42LDUzLERyaXp6bGUNCjIwMjYtMDQtMTEsMC4wMDAsMC4wMDAsOC4xLDE4LjUsODQuNSw2Mi41LDMsUGFydGx5IENsb3VkeSAvIE92ZXJjYXN0DQoyMDI2LTA0LTEyLDAuMDU1LDAuMDU1LDExLjAsMjIuNSw4MS41LDYyLjcsNTEsRHJpenpsZQ0KMjAyNi0wNC0xMywwLjAwNCwwLjAwNCwxMC43LDIyLjcsODIuNyw2Ni4yLDUxLERyaXp6bGUNCjIwMjYtMDQtMTQsMC4wMDAsMC4wMDAsOS45LDIyLjQsODIuNyw2NC43LDMsUGFydGx5IENsb3VkeSAvIE92ZXJjYXN0DQoyMDI2LTA0LTE1LDAuMDA4LDAuMDA4LDEwLjAsMjIuNyw4My45LDYzLjMsNTEsRHJpenpsZQ0KMjAyNi0wNC0xNiwwLjAwOCwwLjAwOCw5LjEsMjAuMiw4NC4zLDY1LjMsNTEsRHJpenpsZQ0KMjAyNi0wNC0xNywwLjAwMCwwLjAwMCwxMS4yLDI0LjUsODMuMiw2Mi42LDMsUGFydGx5IENsb3VkeSAvIE92ZXJjYXN0DQoyMDI2LTA0LTE4LDAuNDUzLDAuNDUzLDExLjUsMjMuNyw4My4wLDUyLjgsNjEsUmFpbg0KMjAyNi0wNC0xOSwwLjExMCwwLjExMCwxMS42LDIzLjUsNzAuMiw0OS44LDYzLFJhaW4NCjIwMjYtMDQtMjAsMC4wMDAsMC4wMDAsNy43LDE3LjksNzMuNiw0OC45LDMsUGFydGx5IENsb3VkeSAvIE92ZXJjYXN0DQoyMDI2LTA0LTIxLDAuMDQ3LDAuMDQ3LDUuNCwxMi44LDcwLjMsNTUuMSw1MyxEcml6emxlDQoyMDI2LTA0LTIyLDAuMzk0LDAuMzk0LDEwLjEsMjEuMCw4MC42LDU5LjcsNjMsUmFpbg0KMjAyNi0wNC0yMywwLjA0NywwLjA0Nyw5LjUsMjIuOSw4MS4yLDYzLjMsNTMsRHJpenpsZQ0KMjAyNi0wNC0yNCwwLjA2NywwLjA2NywxMS4xLDIzLjksODMuNCw2Ny41LDUxLERyaXp6bGUNCjIwMjYtMDQtMjUsMC4wNDcsMC4wNDcsOC4zLDE2LjksODcuNiw2Ni41LDUxLERyaXp6bGUNCjIwMjYtMDQtMjYsMC4xMjIsMC4xMjIsOS44LDIyLjIsODcuNCw3MS4wLDYxLFJhaW4NCjIwMjYtMDQtMjcsMC4wMTIsMC4wMTIsMTMuNiwzMC41LDg4LjUsNzMuNSw1MSxEcml6emxlDQoyMDI2LTA0LTI4LDAuMDEyLDAuMDEyLDEzLjQsMjkuMCw4OS4xLDcyLjgsNTEsRHJpenpsZQ0KMjAyNi0wNC0yOSwxLjExMCwxLjExMCwxMS40LDIyLjksODQuOCw2OS4wLDY1LFJhaW4NCjIwMjYtMDQtMzAsMS4wNDMsMS4wNDMsOC41LDE3LjMsNjkuMSw2MS40LDY1LFJhaW4NCjIwMjYtMDUtMDEsMS45NjUsMS45NjUsMTEuMCwyMy45LDYxLjUsNTEuNSw2MyxSYWluDQoyMDI2LTA1LTAyLDAuMDEyLDAuMDEyLDkuMSwyMS4wLDcyLjEsNTEuMSw1MSxEcml6emxlDQoyMDI2LTA1LTAzLDAuMDAwLDAuMDAwLDYuMywxMS4xLDc3LjksNTEuMiwzLFBhcnRseSBDbG91ZHkgLyBPdmVyY2FzdA0KMjAyNi0wNS0wNCwwLjAwMCwwLjAwMCwxMC40LDI1LjUsODAuNSw1NC40LDMsUGFydGx5IENsb3VkeSAvIE92ZXJjYXN0DQoyMDI2LTA1LTA1LDAuMDIwLDAuMDIwLDEzLjQsMjcuNiw3OC4xLDY0LjEsNTEsRHJpenpsZQ0KMjAyNi0wNS0wNiwwLjIzNiwwLjIzNiw5LjUsMjAuOCw4NC4wLDYwLjYsNjEsUmFpbg0KMjAyNi0wNS0wNywwLjAwMCwwLjAwMCw3LjksMTkuNCw3NS45LDU3LjAsMyxQYXJ0bHkgQ2xvdWR5IC8gT3ZlcmNhc3QNCjIwMjYtMDUtMDgsMi40NzIsMi40NzIsNy4xLDE1LjksNzMuMSw2MS4zLDY1LFJhaW4NCjIwMjYtMDUtMDksMC45NzYsMC45NzYsNy4xLDE1LjYsNzcuNiw2NS41LDY1LFJhaW4NCjIwMjYtMDUtMTAsMC4xNDYsMC4xNDYsNS41LDEzLjQsODQuMCw2NS4xLDYzLFJhaW4NCjIwMjYtMDUtMTEsMC4xMTgsMC4xMTgsOS40LDIwLjgsNzYuNSw2NC4wLDU1LERyaXp6bGUNCjIwMjYtMDUtMTIsMC4wMDAsMC4wMDAsNi43LDE0LjAsODIuNiw2MC4yLDAsQ2xlYXIgU2t5DQoyMDI2LTA1LTEzLDAuMDAwLDAuMDAwLDUuMywxMy42LDg2LjAsNTkuMywwLENsZWFyIFNreQ0KMjAyNi0wNS0xNCwwLjAwMCwwLjAwMCw3LjEsMTIuNiw4OC42LDYyLjgsMyxQYXJ0bHkgQ2xvdWR5IC8gT3ZlcmNhc3QNCjIwMjYtMDUtMTUsMC4wMDAsMC4wMDAsMTAuMywyMi40LDg3LjEsNjYuNiwzLFBhcnRseSBDbG91ZHkgLyBPdmVyY2FzdA0KMjAyNi0wNS0xNiwwLjAwNCwwLjAwNCw5LjUsMjEuMCw4NC40LDY4LjAsNTEsRHJpenpsZQ0KMjAyNi0wNS0xNywwLjAzNSwwLjAzNSwxMi41LDI3LjIsODYuMyw3MS42LDUxLERyaXp6bGUNCjIwMjYtMDUtMTgsMC4wNzksMC4wNzksMTIuNSwyNi44LDg2LjMsNzQuMSw1NSxEcml6emxlDQoyMDI2LTA1LTE5LDAuMjMyLDAuMjMyLDExLjgsMjUuMyw4Ni41LDY1LjIsNjEsUmFpbg0KMjAyNi0wNS0yMCwwLjA0MywwLjA0Myw2LjgsMTMuMCw4MC4zLDY1LjEsNTEsRHJpenpsZQ0KMjAyNi0wNS0yMSwwLjMyMywwLjMyMyw0LjUsMTEuOSw4MS4yLDY2LjMsNjMsUmFpbg0KMjAyNi0wNS0yMiwwLjEzOCwwLjEzOCw2LjksMTguNyw4NC43LDY4LjQsNTMsRHJpenpsZQ0KMjAyNi0wNS0yMywwLjA3NSwwLjA3NSw3LjgsMjAuMCw4My4zLDY4LjAsNTMsRHJpenpsZQ0KMjAyNi0wNS0yNCwwLjAzOSwwLjAzOSw0LjIsMTAuMSw4NC44LDY2LjYsNTEsRHJpenpsZQ0KMjAyNi0wNS0yNSwwLjA3NSwwLjA3NSw0LjYsMTEuOSw4Ny40LDY2LjMsNTUsRHJpenpsZQ0KMjAyNi0wNS0yNiwwLjEwMiwwLjEwMiw2LjgsMTcuOSw4NC41LDY3LjcsNTUsRHJpenpsZQ0KMjAyNi0wNS0yNywwLjQ2OSwwLjQ2OSw4LjQsMjAuOCw4Mi42LDY5LjQsNjMsUmFpbg0KMjAyNi0wNS0yOCwxLjAyMCwxLjAyMCw3LjMsMTcuMyw4NC44LDY4LjIsNjMsUmFpbg0KMjAyNi0wNS0yOSwwLjQxNywwLjQxNyw1LjUsMTQuNCw4OC44LDY5LjUsNjUsUmFpbg0KMjAyNi0wNS0zMCwwLjAxNiwwLjAxNiw1LjAsMTAuNSw5MC42LDcwLjgsNTEsRHJpenpsZQ0KMjAyNi0wNS0zMSwwLjAwOCwwLjAwOCw0LjQsMTMuMiw5MS45LDcxLjYsNTEsRHJpenpsZQ0KMjAyNi0wNi0wMSwwLjE2OSwwLjE2OSw1LjgsMTcuMSw5MC44LDcyLjcsNjEsUmFpbg0KMjAyNi0wNi0wMiwwLjQ2MSwwLjQ2MSw3LjMsMTQuMiw5MS4xLDcwLjIsNjMsUmFpbg0KMjAyNi0wNi0wMywwLjI1MiwwLjI1Miw2LjIsMTMuOCw4Ni45LDY5LjUsNjMsUmFpbg0KMjAyNi0wNi0wNCwwLjU3MSwwLjU3MSwxMS41LDI2LjAsODMuMyw3MS4zLDYzLFJhaW4NCjIwMjYtMDYtMDUsMC40ODQsMC40ODQsNy4yLDE4LjcsODcuNSw2Ny4yLDYzLFJhaW4NCjIwMjYtMDYtMDYsMC4xOTcsMC4xOTcsNy4wLDEzLjQsODYuMCw3My4wLDYxLFJhaW4NCjIwMjYtMDYtMDcsMC4wMjQsMC4wMjQsMTAuMSwyMi45LDg3LjAsNzQuMiw1MSxEcml6emxlDQoyMDI2LTA2LTA4LDAuNDgwLDAuNDgwLDguMCwxNy45LDg3LjcsNzEuOSw2MyxSYWluDQoyMDI2LTA2LTA5LDAuMTMwLDAuMTMwLDYuMSwxNS4wLDg5LjAsNzIuOSw2MSxSYWluDQoyMDI2LTA2LTEwLDAuMTI2LDAuMTI2LDguNiwyMC40LDkwLjQsNzMuNyw1NSxEcml6emxlDQoyMDI2LTA2LTExLDAuMDM1LDAuMDM1LDguOSwxOS4wLDkxLjMsNzQuMSw1MSxEcml6emxlDQoyMDI2LTA2LTEyLDAuMDMxLDAuMDMxLDcuNSwxNC4yLDkzLjQsNzQuNiw1MSxEcml6emxlDQoyMDI2LTA2LTEzLDAuMDIwLDAuMDIwLDkuMSwxOS42LDkyLjAsNzMuNSw1MSxEcml6emxlDQoyMDI2LTA2LTE0LDAuNDI1LDAuNDI1LDguMCwxNi45LDg5LjgsNzQuNiw2MyxSYWluDQoyMDI2LTA2LTE1LDEuMzk4LDEuMzk4LDUuNiwxOC45LDg3LjMsNzIuMyw2NSxSYWluDQoyMDI2LTA2LTE2LDAuOTg4LDAuOTg4LDYuNCwxNy4xLDc5LjksNzIuNyw2MyxSYWluDQoyMDI2LTA2LTE3LDAuMDkxLDAuMDkxLDEyLjMsMjcuOCw4Ny44LDc0LjAsNTMsRHJpenpsZQ0KMjAyNi0wNi0xOCwwLjIwOSwwLjIwOSw3LjksMTcuNSw5Mi40LDc2LjMsNjEsUmFpbg0KMjAyNi0wNi0xOSwwLjExOCwwLjExOCwxMC42LDIyLjIsOTAuOCw3NC42LDYxLFJhaW4NCjIwMjYtMDYtMjAsMC41NzEsMC41NzEsNy4yLDIyLjksODMuMiw3MS40LDYzLFJhaW4NCjIwMjYtMDYtMjEsMC4yMjgsMC4yMjgsMTEuMCwyNS4xLDg4LjUsNzMuMiw2MyxSYWluDQoyMDI2LTA2LTIyLDAuMDYzLDAuMDYzLDkuOCwyMS40LDkxLjUsNzcuMSw1MSxEcml6emxlDQoyMDI2LTA2LTIzLDAuMDIwLDAuMDIwLDguMiwxNi43LDkzLjcsNzUuNyw1MSxEcml6emxlDQoyMDI2LTA2LTI0LDAuMDA4LDAuMDA4LDYuOCwxNS42LDkzLjcsNzUuNyw1MSxEcml6emxlDQoyMDI2LTA2LTI1LDAuMDAwLDAuMDAwLDcuMiwxNi4xLDkyLjUsNzMuNiwyLFBhcnRseSBDbG91ZHkgLyBPdmVyY2FzdA0KMjAyNi0wNi0yNiwwLjAwMCwwLjAwMCwxMC4wLDIyLjcsOTIuOSw3My40LDMsUGFydGx5IENsb3VkeSAvIE92ZXJjYXN0DQoyMDI2LTA2LTI3LDAuMDIwLDAuMDIwLDkuNSwyMC44LDkyLjUsNzYuNyw1MSxEcml6emxlDQoyMDI2LTA2LTI4LDAuMDEyLDAuMDEyLDguOCwxOS42LDkzLjksNzYuOSw1MSxEcml6emxlDQoyMDI2LTA2LTI5LDAuMDgzLDAuMDgzLDYuNSwxNS4yLDkzLjMsNzQuNyw1MyxEcml6emxlDQoyMDI2LTA2LTMwLDAuMDI4LDAuMDI4LDYuMiwxNC40LDk0LjMsNzMuNyw1MSxEcml6emxlDQoyMDI2LTA3LTAxLDAuMTE4LDAuMTE4LDcuOSwyMC40LDk1LjEsNzMuMiw1NSxEcml6emxlDQoyMDI2LTA3LTAyLDAuMDk4LDAuMDk4LDUuOSwxMi4xLDkyLjIsNzIuMCw2MSxSYWluDQoyMDI2LTA3LTAzLDAuMDc1LDAuMDc1LDUuNiwxMS43LDkzLjEsNzMuMiw1MyxEcml6emxlDQoyMDI2LTA3LTA0LDAuMDM1LDAuMDM1LDYuMiwxMi44LDk1LjIsNzUuMyw1MSxEcml6emxlDQoyMDI2LTA3LTA1LDAuMDkxLDAuMDkxLDcuMiwxNi4zLDkyLjAsNzQuNiw2MSxSYWluDQoyMDI2LTA3LTA2LDAuODU4LDAuODU4LDExLjAsMzMuNiw5NS4yLDcxLjIsNjMsUmFpbg0KMjAyNi0wNy0wNywwLjM3NCwwLjM3NCw3LjUsMTcuMyw4OS40LDcwLjYsNjMsUmFpbg0KMjAyNi0wNy0wOCwwLjA1NSwwLjA1NSw3LjgsMTUuMCw5MS4zLDcwLjksNTMsRHJpenpsZQ0KMjAyNi0wNy0wOSwwLjA1NSwwLjA1NSw4LjgsMTkuNiw5NC4xLDczLjcsNTMsRHJpenpsZQ0KMjAyNi0wNy0xMCwwLjEyNiwwLjEyNiw4LjcsMTkuNCw5My4xLDczLjcsNTUsRHJpenpsZQ0KMjAyNi0wNy0xMSwwLjcwNSwwLjcwNSw0LjUsMTAuNSw4MS4yLDczLjgsNjMsUmFpbg0KMjAyNi0wNy0xMiwwLjE1NCwwLjE1NCw3LjUsMTUuNyw4OS42LDczLjgsNjEsUmFpbg0KMjAyNi0wNy0xMywwLjgzOSwwLjgzOSw2LjIsMTYuMyw4MS42LDcyLjgsNjMsUmFpbg0KMjAyNi0wNy0xNCwwLjM5OCwwLjM5OCw3LjMsMTkuNCw4Mi4zLDcwLjAsNjMsUmFpbg0KMjAyNi0wNy0xNSwwLjI0MCwwLjI0MCw1LjUsMTcuNyw4OC42LDcyLjcsNjMsUmFpbg0KMjAyNi0wNy0xNiwwLjAyNCwwLjAyNCw1LjEsMTIuNiw5My40LDczLjEsNTEsRHJpenpsZQ0KMjAyNi0wNy0xNywwLjA4NywwLjA4Nyw1LjgsMTkuNiw5My45LDc0LjEsNjEsUmFpbg0KMjAyNi0wNy0xOCwwLjAwMCwwLjAwMCw1LjcsMTQuMCw5MC4yLDc1LjcsMyxQYXJ0bHkgQ2xvdWR5IC8gT3ZlcmNhc3QNCjIwMjYtMDctMTksMC4wMDAsMC4wMDAsNS4zLDEyLjIsOTUuNiw3NS4wLDMsUGFydGx5IENsb3VkeSAvIE92ZXJjYXN0DQoyMDI2LTA3LTIwLDAuMDAwLDAuMDAwLDUuNCwxMi44LDk2LjgsNzUuOCwyLFBhcnRseSBDbG91ZHkgLyBPdmVyY2FzdA0KMjAyNi0wNy0yMSwwLjAyNCwwLjAyNCw2LjgsMTYuMyw5Ni42LDc1LjQsNTEsRHJpenpsZQ0KMjAyNi0wNy0yMiwwLjAzOSwwLjAzOSwxMC42LDIwLjYsOTkuMCw3OC40LDUxLERyaXp6bGUNCjIwMjYtMDctMjMsMC4wODMsMC4wODMsMTIuOSwyOC40LDkwLjcsNzYuOSw1MyxEcml6emxlDQoyMDI2LTA3LTI0LDAuMDQzLDAuMDQzLDcuNSwxNy45LDk0LjYsNzUuNyw1MSxEcml6emxlDQoyMDI2LTA3LTI1LDAuMDAwLDAuMDAwLDUuNywxMi40LDkzLjgsNzUuMCwzLFBhcnRseSBDbG91ZHkgLyBPdmVyY2FzdA0KMjAyNi0wNy0yNiwwLjAwMCwwLjAwMCw4LjIsMTUuNiw5Ni4yLDczLjksMSxQYXJ0bHkgQ2xvdWR5IC8gT3ZlcmNhc3QNCjIwMjYtMDctMjcsMC4wMDAsMC4wMDAsNi42LDEyLjQsOTUuNSw3NS45LDMsUGFydGx5IENsb3VkeSAvIE92ZXJjYXN0DQoyMDI2LTA3LTI4LDAuMDAwLDAuMDAwLDYuNSwxNC4yLDk1LjcsNzUuNywzLFBhcnRseSBDbG91ZHkgLyBPdmVyY2FzdA0KMjAyNi0wNy0yOSwwLjA1MSwwLjA1MSw1LjksMTIuOCw5NC4yLDc1LjUsNTEsRHJpenpsZQ0KMjAyNi0wNy0zMCwwLjAxMiwwLjAxMiw2LjcsMTUuMiw5NS43LDc3LjMsNTEsRHJpenpsZQ0KMjAyNi0wNy0zMSwwLjAwMCwwLjAwMCw4LjUsMTYuNyw5Ni42LDc1LjgsMyxQYXJ0bHkgQ2xvdWR5IC8gT3ZlcmNhc3QNCjIwMjYtMDgtMDEsMC4wMzEsMC4wMzEsMTAuMywyNC41LDk0LjksNzYuNyw1MyxEcml6emxlDQoyMDI2LTA4LTAyLDAuMDAwLDAuMDAwLDcuMSwxNi4zLDkxLjYsNzMuMiwzLFBhcnRseSBDbG91ZHkgLyBPdmVyY2FzdA0KMjAyNi0wOC0wMywwLjAwMCwwLjAwMCw2LjYsMTIuOCw5NC42LDcxLjgsMixQYXJ0bHkgQ2xvdWR5IC8gT3ZlcmNhc3QNCjIwMjYtMDgtMDQsMC4wMjAsMC4wMjAsNi4zLDEyLjIsOTMuOCw3NC41LDUxLERyaXp6bGUNCjIwMjYtMDgtMDUsMC4wNDMsMC4wNDMsNy4wLDE5LjIsOTIuMiw3NC42LDUzLERyaXp6bGUNCjIwMjYtMDgtMDYsMC4wOTQsMC4wOTQsNS42LDE2LjUsOTIuOSw3NC44LDU1LERyaXp6bGUNCjIwMjYtMDgtMDcsMC4wNTEsMC4wNTEsNi4wLDEzLjgsODkuOCw3My4zLDUzLERyaXp6bGUNCjIwMjYtMDgtMDgsMC4wNTUsMC4wNTUsNS4wLDE1LjAsOTAuMSw3Mi41LDUzLERyaXp6bGUNCjIwMjYtMDgtMDksMC4wNzksMC4wNzksNy4wLDE3LjUsODkuNyw3Mi40LDUzLERyaXp6bGUNCjIwMjYtMDgtMTAsMC4xNDYsMC4xNDYsNy44LDE2LjksODYuMyw3My4xLDYxLFJhaW4NCjIwMjYtMDgtMTEsMC4wNDMsMC4wNDMsNi40LDE0LjQsOTQuMCw3Mi44LDUxLERyaXp6bGUNCjIwMjYtMDgtMTIsMC4wMTIsMC4wMTIsOS4yLDIwLjAsOTUuNyw3My42LDUxLERyaXp6bGUNCjIwMjYtMDgtMTMsMC4wMDQsMC4wMDQsNy40LDE3LjEsOTUuOSw3Ni4yLDUxLERyaXp6bGUNCjIwMjYtMDgtMTQsMC4wMDgsMC4wMDgsOC42LDIwLjgsOTYuMSw3My42LDUxLERyaXp6bGUNCjIwMjYtMDgtMTUsMC4wMDAsMC4wMDAsNi40LDExLjksOTcuMyw3NC44LDAsQ2xlYXIgU2t5DQoyMDI2LTA4LTE2LDAuMDAwLDAuMDAwLDYuMSwxMS45LDk2LjQsNzUuMSwwLENsZWFyIFNreQ0KMjAyNi0wOC0xNywwLjAwMCwwLjAwMCw3LjYsMTUuMiw5Ny4zLDczLjcsMSxQYXJ0bHkgQ2xvdWR5IC8gT3ZlcmNhc3QNCjIwMjYtMDgtMTgsMC4wMDAsMC4wMDAsNy4wLDEzLjQsOTcuMyw3NC41LDMsUGFydGx5IENsb3VkeSAvIE92ZXJjYXN0DQoyMDI2LTA4LTE5LDAuMDAwLDAuMDAwLDguMCwxNS43LDk2LjIsNzUuOSwzLFBhcnRseSBDbG91ZHkgLyBPdmVyY2FzdA0KMjAyNi0wOC0yMCwwLjAwMCwwLjAwMCw3LjEsMTMuOCw5Ny43LDc0LjcsMSxQYXJ0bHkgQ2xvdWR5IC8gT3ZlcmNhc3QNCjIwMjYtMDgtMjEsMC4wNTEsMC4wNTEsOC40LDIxLjgsOTcuNiw3Ni4zLDUzLERyaXp6bGUNCjIwMjYtMDgtMjIsMC4wMDQsMC4wMDQsOS4zLDE4LjcsMTAxLjMsNzYuNSw1MSxEcml6emxlDQoyMDI2LTA4LTIzLDAuMDIwLDAuMDIwLDYuMCwxMS41LDk4LjgsNzcuNiw1MSxEcml6emxlDQoyMDI2LTA4LTI0LDAuMTE0LDAuMTE0LDguNCwyMC42LDk2LjMsNzYuNCw2MSxSYWluDQoyMDI2LTA4LTI1LDAuMDIwLDAuMDIwLDcuMiwxMi42LDk0LjYsNzUuNCw1MSxEcml6emxlDQoyMDI2LTA4LTI2LDAuMDA0LDAuMDA0LDcuNSwxMy42LDk4LjYsNzUuNCw1MSxEcml6emxlDQoyMDI2LTA4LTI3LDAuNjg5LDAuNjg5LDcuNCwxNy4xLDg5LjksNzMuMSw2MyxSYWluDQoyMDI2LTA4LTI4LDAuMDAwLDAuMDAwLDUuMiwxMy4wLDk1LjksNzMuOCwzLFBhcnRseSBDbG91ZHkgLyBPdmVyY2FzdA0KMjAyNi0wOC0yOSwwLjAyMCwwLjAyMCw1LjEsMTIuNCw5NC44LDczLjksNTEsRHJpenpsZQ0KMjAyNi0wOC0zMCwwLjAwMCwwLjAwMCw3LjgsMTQuNCw5Ni41LDczLjUsMixQYXJ0bHkgQ2xvdWR5IC8gT3ZlcmNhc3QNCjIwMjYtMDgtMzEsMC4wMjAsMC4wMjAsNy4wLDE1LjksOTUuMiw3Mi44LDUzLERyaXp6bGUNCjIwMjYtMDktMDEsMC4zMTUsMC4zMTUsMTAuMywyNS41LDg5LjUsNzQuNiw2MyxSYWluDQoyMDI2LTA5LTAyLDAuMDY3LDAuMDY3LDcuOSwxNi43LDg1LjQsNzYuMCw1MyxEcml6emxlDQoyMDI2LTA5LTAzLDAuMTE0LDAuMTE0LDUuMCwxMi44LDg5LjcsNzQuOCw1MyxEcml6emxlDQoyMDI2LTA5LTA0LDAuMTE4LDAuMTE4LDUuMywxMC45LDk1LjAsNzIuMiw2MSxSYWluDQoyMDI2LTA5LTA1LDAuNTM5LDAuNTM5LDYuMywxNS45LDkwLjcsNzQuNCw2MyxSYWluDQoyMDI2LTA5LTA2LDAuMDI0LDAuMDI0LDUuOSwxMC41LDkzLjIsNzEuMyw1MSxEcml6emxlDQoyMDI2LTA5LTA3LDAuMDk0LDAuMDk0LDQuNywxNi41LDk0LjUsNzMuOCw2MSxSYWluDQoyMDI2LTA5LTA4LDAuMDg3LDAuMDg3LDUuMywxMi44LDkyLjksNzMuMSw2MSxSYWluDQoyMDI2LTA5LTA5LDAuMDA4LDAuMDA4LDYuMiwxNC40LDkzLjYsNzMuNCw1MSxEcml6emxlDQoyMDI2LTA5LTEwLDAuMDc5LDAuMDc5LDguMCwxNC44LDkzLjAsNzIuNCw1NSxEcml6emxlDQoyMDI2LTA5LTExLDAuMDgzLDAuMDgzLDYuNywxMy42LDkyLjUsNzIuNiw1MyxEcml6emxlDQoyMDI2LTA5LTEyLDAuMDY3LDAuMDY3LDguMSwxOC41LDk0LjUsNzMuOSw1MyxEcml6emxlDQoyMDI2LTA5LTEzLDAuMDIwLDAuMDIwLDcuNywxNS4wLDkxLjIsNzQuNiw1MSxEcml6emxlDQoyMDI2LTA5LTE0LDAuMDYzLDAuMDYzLDcuMCwxNS40LDkzLjUsNzIuOCw1MyxEcml6emxlDQoyMDI2LTA5LTE1LDAuMDE2LDAuMDE2LDcuMSwxNS4yLDk1LjEsNzMuMiw1MSxEcml6emxlDQoyMDI2LTA5LTE2LDAuMDI0LDAuMDI0LDcuNCwxNi43LDk2LjEsNzQuNSw1MSxEcml6emxlDQoyMDI2LTA5LTE3LDAuMDM5LDAuMDM5LDcuNCwxNy4zLDkyLjcsNzMuNSw1MSxEcml6emxlDQoyMDI2LTA5LTE4LDAuMDAwLDAuMDAwLDUuMSwxMS43LDkyLjYsNjguMywwLENsZWFyIFNreQ0KMjAyNi0wOS0xOSwwLjAwMCwwLjAwMCw2LjMsMTUuMiw5NC43LDY4LjMsMCxDbGVhciBTa3kNCjIwMjYtMDktMjAsMC4wMDAsMC4wMDAsNi4yLDEyLjgsOTMuOSw3MS4wLDEsUGFydGx5IENsb3VkeSAvIE92ZXJjYXN0DQoyMDI2LTA5LTIxLDAuNDI1LDAuNDI1LDcuNSwxMy4wLDk1LjAsNzEuNyw2NSxSYWluDQoyMDI2LTA5LTIyLDAuMDc5LDAuMDc5LDUuNiwxNC42LDk0LjYsNzEuNiw1NSxEcml6emxlDQoyMDI2LTA5LTIzLDAuMDMxLDAuMDMxLDYuOSwxNS40LDk0LjQsNzEuMiw1MyxEcml6emxlDQoyMDI2LTA5LTI0LDAuMDAwLDAuMDAwLDcuMywxNS43LDg4LjksNjguMiwzLFBhcnRseSBDbG91ZHkgLyBPdmVyY2FzdA0KMjAyNi0wOS0yNSwwLjAwMCwwLjAwMCw2LjAsMTQuMiw4OC44LDYzLjYsMyxQYXJ0bHkgQ2xvdWR5IC8gT3ZlcmNhc3QNCjIwMjYtMDktMjYsMC4wMDAsMC4wMDAsNS40LDEwLjksODguOSw2NS41LDMsUGFydGx5IENsb3VkeSAvIE92ZXJjYXN0DQoyMDI2LTA5LTI3LDAuMDAwLDAuMDAwLDUuOSwxMC4xLDkxLjEsNjUuNSwzLFBhcnRseSBDbG91ZHkgLyBPdmVyY2FzdA0KMjAyNi0wOS0yOCwwLjAwMCwwLjAwMCw1LjksMTAuMyw5Mi4xLDY4LjUsMyxQYXJ0bHkgQ2xvdWR5IC8gT3ZlcmNhc3QNCjIwMjYtMDktMjksMC4wNDMsMC4wNDMsNi4yLDEyLjYsOTEuNSw2OC40LDUzLERyaXp6bGUNCjIwMjYtMDktMzAsMC4wNzUsMC4wNzUsOS44LDIxLjIsOTEuNSw3MC40LDU1LERyaXp6bGUNCg==", BinaryEncoding.Base64),
		        [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]
		    ),
		    Promoted = Table.PromoteHeaders(RawCsv, [PromoteAllScalars=true]),
		    Typed = Table.TransformColumnTypes(
		        Promoted,
		        {
		            {"Weather_Date", type date},
		            {"Precip_In", type number},
		            {"Rain_In", type number},
		            {"Wind_Max_kt", type number},
		            {"Wind_Gust_kt", type number},
		            {"Temp_Max_F", type number},
		            {"Temp_Min_F", type number},
		            {"WMO_Code", Int64.Type},
		            {"Weather_Desc", type text}
		        }
		    ),
		    WithSource = Table.AddColumn(Typed, "Weather_Source", each "Embedded FY26 Baseline (Fort Polk)", type text)
		in
		    WithSource
	lineageTag: a8fe2599-125f-5ba4-8e82-d5a51d970264

	annotation PBI_NavigationStepName = Navigation

	annotation PBI_ResultType = Table

/// Standalone live public Open-Meteo Archive loader for Fort Polk (31.045N, -93.192W, knots & inches, Accept-Encoding: identity). Activate via p_Weather_Source_Mode = Live_OpenMeteo.
expression SRC_Weather_Live_OpenMeteo =
		let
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
		    Result
	lineageTag: 79905453-4bc3-5e7d-9b6d-7d1ed1571f77

	annotation PBI_NavigationStepName = Navigation

	annotation PBI_ResultType = Table

/// Reference template for native SharePoint.Tables connection on Army EITaaS.
expression SRC_SharePoint_TEMPLATE =
		let
		    RotationCode = "27-03",
		    SharePointSiteURL = fn_CleanSharePointUrl("https://armyeitaas.sharepoint-mil.us/teams/JRTCRTN27-03110MBCT"),
		    ListName = "Keypad Tracker",
		    Source = SharePoint.Tables(SharePointSiteURL, [Implementation="2.0", ViewMode="All"]),
		    ListRow = Table.SelectRows(Source, each Text.Upper(Text.Trim([Title])) = Text.Upper(ListName)),
		    RawList = ListRow{0}[Items],
		    Normalized = fn_NormalizeRotationList(RawList, RotationCode)
		in
		    Normalized
	lineageTag: ae7905cd-28e6-55d4-9737-c79d7b0aa489

	annotation PBI_NavigationStepName = Navigation

	annotation PBI_ResultType = Table

// --- TABLE PARTITIONS ---

// === TABLE: Bridge_Mission_Keypads ===
let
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
    Typed


// === TABLE: Dim_Altitude_Band ===
let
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
    Result


// === TABLE: Dim_Battle_Period ===
let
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
    Result


// === TABLE: Dim_Keypad_Coords ===
let
    MainBlocks = {
        {"A", 0, 0}, {"B", 1, 0}, {"C", 2, 0}, {"D", 3, 0}, {"E", 4, 0}, {"F", 5, 0},
        {"G", 0, 1}, {"H", 1, 1}, {"I", 2, 1}, {"J", 3, 1}, {"K", 4, 1}, {"L", 5, 1},
        {"M", 0, 2}, {"N", 1, 2}, {"O", 2, 2}, {"P", 3, 2}, {"Q", 4, 2}, {"R", 5, 2}
    },
    ASeriesBlocks = {
        {"AA", 0, 0}, {"AB", 1, 0}, {"AC", 2, 0}, {"AD", 3, 0}, {"AE", 4, 0},
        {"AF", 0, 1}, {"AG", 1, 1}, {"AH", 2, 1}, {"AI", 3, 1}, {"AJ", 4, 1},
        {"AK", 0, 2}, {"AL", 1, 2}, {"AM", 2, 2}, {"AN", 3, 2}, {"AO", 4, 2},
        {"AP", 0, 3}, {"AQ", 1, 3}, {"AR", 2, 3}, {"AS", 3, 3}, {"AT", 4, 3}
    },
    BuildZone = (blocks as list, zoneName as text, maxRows as number) as list =>
        List.Combine(
            List.Transform(
                blocks,
                (b) =>
                    let
                        blk = b{0},
                        bCol = b{1},
                        bRow = b{2}
                    in
                        List.Transform(
                            {1..9},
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
                                    {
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
                                    }
                        )
            )
        ),
    FighterQuadRows = {
        {"FQ-NW", "FQ", 1, "Fighter Quad", 1, 2, 0.5, 1.5, "C01", "R02", 1},
        {"FQ-NE", "FQ", 2, "Fighter Quad", 2, 2, 1.5, 1.5, "C02", "R02", 1},
        {"FQ-SW", "FQ", 3, "Fighter Quad", 1, 1, 0.5, 0.5, "C01", "R01", 2},
        {"FQ-SE", "FQ", 4, "Fighter Quad", 2, 1, 1.5, 0.5, "C02", "R01", 2}
    },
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
        List.Combine({
            BuildZone(MainBlocks, "Main Box (A-R)", 9),
            BuildZone(ASeriesBlocks, "A-Series (AA-AT)", 12),
            FighterQuadRows
        })
    ),
    SurveyedGeo = #table(
        type table [Keypad_ID = text, Map_X = number, Map_Y = number, Lat = number, Lon = number, Is_On_Map = text],
        {
        {"A1", 33.314, 14.241, 31.046746, -93.201216, "Yes"},
        {"A2", 36.397, 14.248, 31.046777, -93.180256, "Yes"},
        {"A3", 39.479, 14.254, 31.046805, -93.159297, "Yes"},
        {"A4", 33.32, 10.214, 31.028699, -93.201178, "Yes"},
        {"A5", 36.402, 10.221, 31.02873, -93.180222, "Yes"},
        {"A6", 39.484, 10.227, 31.028758, -93.159266, "Yes"},
        {"A7", 33.325, 6.188, 31.010653, -93.201141, "Yes"},
        {"A8", 36.407, 6.195, 31.010684, -93.180188, "Yes"},
        {"A9", 39.488, 6.201, 31.010712, -93.159236, "Yes"},
        {"AA1", 13.16, 64.574, 31.272032, -93.338255, "Yes"},
        {"AA2", 16.249, 64.586, 31.272086, -93.317246, "Yes"},
        {"AA3", 19.339, 64.597, 31.272136, -93.296237, "Yes"},
        {"AA4", 13.169, 60.538, 31.253987, -93.338191, "Yes"},
        {"AA5", 16.258, 60.55, 31.254041, -93.317186, "Yes"},
        {"AA6", 19.347, 60.561, 31.254091, -93.296181, "Yes"},
        {"AA7", 13.179, 56.503, 31.235942, -93.338127, "Yes"},
        {"AA8", 16.267, 56.515, 31.235995, -93.317126, "Yes"},
        {"AA9", 19.356, 56.526, 31.236045, -93.296124, "Yes"},
        {"AB1", 22.429, 64.608, 31.272183, -93.275228, "Yes"},
        {"AB2", 25.519, 64.617, 31.272226, -93.254218, "Yes"},
        {"AB3", 28.609, 64.626, 31.272266, -93.233208, "Yes"},
        {"AB4", 22.437, 60.572, 31.254137, -93.275175, "Yes"},
        {"AB5", 25.526, 60.581, 31.254181, -93.25417, "Yes"},
        {"AB6", 28.615, 60.59, 31.254221, -93.233164, "Yes"},
        {"AB7", 22.444, 56.536, 31.236092, -93.275123, "Yes"},
        {"AB8", 25.533, 56.546, 31.236135, -93.254121, "Yes"},
        {"AB9", 28.622, 56.555, 31.236175, -93.23312, "Yes"},
        {"AC1", 31.699, 64.635, 31.272303, -93.212199, "Yes"},
        {"AC2", 34.789, 64.642, 31.272336, -93.191189, "Yes"},
        {"AC3", 37.879, 64.648, 31.272365, -93.170179, "Yes"},
        {"AC4", 31.705, 60.598, 31.254257, -93.212158, "Yes"},
        {"AC5", 34.794, 60.606, 31.25429, -93.191153, "Yes"},
        {"AC6", 37.883, 60.612, 31.254319, -93.170147, "Yes"},
        {"AC7", 31.711, 56.563, 31.236211, -93.212118, "Yes"},
        {"AC8", 34.799, 56.57, 31.236244, -93.191116, "Yes"},
        {"AC9", 37.888, 56.577, 31.236274, -93.170115, "Yes"},
        {"AD1", 40.968, 64.654, 31.272391, -93.149169, "Yes"},
        {"AD2", 44.058, 64.659, 31.272414, -93.128159, "Yes"},
        {"AD3", 47.148, 64.664, 31.272433, -93.10715, "Yes"},
        {"AD4", 40.973, 60.618, 31.254346, -93.149141, "Yes"},
        {"AD5", 44.062, 60.623, 31.254368, -93.128135, "Yes"},
        {"AD6", 47.151, 60.627, 31.254387, -93.107129, "Yes"},
        {"AD7", 40.977, 56.583, 31.2363, -93.149113, "Yes"},
        {"AD8", 44.065, 56.588, 31.236322, -93.128111, "Yes"},
        {"AD9", 47.154, 56.592, 31.236341, -93.107109, "Yes"},
        {"AE1", 50.238, 64.667, 31.272449, -93.08614, "Yes"},
        {"AE2", 53.328, 64.67, 31.272461, -93.065131, "Yes"},
        {"AE3", 56.418, 64.672, 31.27247, -93.044121, "Yes"},
        {"AE4", 50.24, 60.631, 31.254403, -93.086124, "Yes"},
        {"AE5", 53.33, 60.634, 31.254416, -93.065118, "Yes"},
        {"AE6", 56.419, 60.636, 31.254425, -93.044112, "Yes"},
        {"AE7", 50.243, 56.596, 31.236357, -93.086107, "Yes"},
        {"AE8", 53.332, 56.598, 31.23637, -93.065106, "Yes"},
        {"AE9", 56.42, 56.6, 31.236379, -93.044104, "Yes"},
        {"AF1", 13.131, 76.687, 31.326168, -93.338449, "Yes"},
        {"AF2", 16.223, 76.699, 31.326222, -93.317428, "Yes"},
        {"AF3", 19.314, 76.71, 31.326272, -93.296406, "Yes"},
        {"AF4", 13.141, 72.648, 31.308123, -93.338384, "Yes"},
        {"AF5", 16.232, 72.661, 31.308177, -93.317367, "Yes"},
        {"AF6", 19.323, 72.672, 31.308227, -93.29635, "Yes"},
        {"AF7", 13.15, 68.611, 31.290078, -93.33832, "Yes"},
        {"AF8", 16.24, 68.623, 31.290132, -93.317307, "Yes"},
        {"AF9", 19.331, 68.634, 31.290182, -93.296294, "Yes"},
        {"AG1", 22.406, 76.721, 31.326319, -93.275385, "Yes"},
        {"AG2", 25.498, 76.73, 31.326363, -93.254363, "Yes"},
        {"AG3", 28.589, 76.739, 31.326403, -93.233342, "Yes"},
        {"AG4", 22.414, 72.682, 31.308274, -93.275332, "Yes"},
        {"AG5", 25.505, 72.692, 31.308317, -93.254315, "Yes"},
        {"AG6", 28.596, 72.701, 31.308357, -93.233297, "Yes"},
        {"AG7", 22.421, 68.644, 31.290228, -93.27528, "Yes"},
        {"AG8", 25.512, 68.654, 31.290272, -93.254266, "Yes"},
        {"AG9", 28.602, 68.663, 31.290312, -93.233253, "Yes"},
        {"AH1", 31.681, 76.747, 31.326439, -93.21232, "Yes"},
        {"AH2", 34.773, 76.755, 31.326472, -93.191298, "Yes"},
        {"AH3", 37.864, 76.762, 31.326502, -93.170277, "Yes"},
        {"AH4", 31.687, 72.709, 31.308394, -93.21228, "Yes"},
        {"AH5", 34.778, 72.716, 31.308427, -93.191262, "Yes"},
        {"AH6", 37.869, 72.723, 31.308456, -93.170244, "Yes"},
        {"AH7", 31.693, 68.671, 31.290348, -93.212239, "Yes"},
        {"AH8", 34.783, 68.679, 31.290381, -93.191226, "Yes"},
        {"AH9", 37.874, 68.685, 31.290411, -93.170212, "Yes"},
        {"AI1", 40.956, 76.767, 31.326528, -93.149255, "Yes"},
        {"AI2", 44.048, 76.773, 31.326551, -93.128233, "Yes"},
        {"AI3", 47.139, 76.777, 31.32657, -93.107211, "Yes"},
        {"AI4", 40.96, 72.729, 31.308482, -93.149226, "Yes"},
        {"AI5", 44.051, 72.734, 31.308505, -93.128208, "Yes"},
        {"AI6", 47.142, 72.738, 31.308524, -93.107191, "Yes"},
        {"AI7", 40.964, 68.691, 31.290437, -93.149198, "Yes"},
        {"AI8", 44.055, 68.696, 31.29046, -93.128184, "Yes"},
        {"AI9", 47.145, 68.701, 31.290479, -93.10717, "Yes"},
        {"AJ1", 50.231, 76.78, 31.326586, -93.086189, "Yes"},
        {"AJ2", 53.322, 76.783, 31.326598, -93.065168, "Yes"},
        {"AJ3", 56.414, 76.785, 31.326607, -93.044146, "Yes"},
        {"AJ4", 50.233, 72.742, 31.30854, -93.086173, "Yes"},
        {"AJ5", 53.324, 72.744, 31.308552, -93.065155, "Yes"},
        {"AJ6", 56.415, 72.746, 31.308561, -93.044137, "Yes"},
        {"AJ7", 50.236, 68.704, 31.290495, -93.086157, "Yes"},
        {"AJ8", 53.326, 68.707, 31.290507, -93.065143, "Yes"},
        {"AJ9", 56.417, 68.709, 31.290516, -93.044129, "Yes"},
        {"AK1", 13.103, 88.807, 31.380304, -93.338643, "Yes"},
        {"AK2", 16.196, 88.819, 31.380358, -93.317609, "Yes"},
        {"AK3", 19.289, 88.83, 31.380408, -93.296576, "Yes"},
        {"AK4", 13.112, 84.766, 31.362259, -93.338578, "Yes"},
        {"AK5", 16.205, 84.778, 31.362313, -93.317549, "Yes"},
        {"AK6", 19.298, 84.789, 31.362363, -93.296519, "Yes"},
        {"AK7", 13.122, 80.726, 31.344214, -93.338514, "Yes"},
        {"AK8", 16.214, 80.738, 31.344267, -93.317488, "Yes"},
        {"AK9", 19.306, 80.749, 31.344317, -93.296463, "Yes"},
        {"AL1", 22.383, 88.84, 31.380455, -93.275542, "Yes"},
        {"AL2", 25.476, 88.85, 31.380498, -93.254509, "Yes"},
        {"AL3", 28.57, 88.859, 31.380538, -93.233475, "Yes"},
        {"AL4", 22.391, 84.8, 31.36241, -93.27549, "Yes"},
        {"AL5", 25.483, 84.809, 31.362453, -93.25446, "Yes"},
        {"AL6", 28.576, 84.818, 31.362493, -93.23343, "Yes"},
        {"AL7", 22.398, 80.76, 31.344364, -93.275437, "Yes"},
        {"AL8", 25.49, 80.77, 31.344408, -93.254412, "Yes"},
        {"AL9", 28.583, 80.778, 31.344448, -93.233386, "Yes"},
        {"AM1", 31.663, 88.867, 31.380575, -93.212441, "Yes"},
        {"AM2", 34.756, 88.875, 31.380608, -93.191408, "Yes"},
        {"AM3", 37.85, 88.881, 31.380638, -93.170374, "Yes"},
        {"AM4", 31.669, 84.827, 31.36253, -93.212401, "Yes"},
        {"AM5", 34.762, 84.834, 31.362563, -93.191371, "Yes"},
        {"AM6", 37.855, 84.841, 31.362592, -93.170342, "Yes"},
        {"AM7", 31.675, 80.787, 31.344485, -93.21236, "Yes"},
        {"AM8", 34.767, 80.794, 31.344517, -93.191335, "Yes"},
        {"AM9", 37.859, 80.801, 31.344547, -93.170309, "Yes"},
        {"AN1", 40.943, 88.887, 31.380664, -93.14934, "Yes"},
        {"AN2", 44.037, 88.892, 31.380687, -93.128307, "Yes"},
        {"AN3", 47.13, 88.897, 31.380706, -93.107273, "Yes"},
        {"AN4", 40.947, 84.847, 31.362619, -93.149312, "Yes"},
        {"AN5", 44.04, 84.851, 31.362641, -93.128282, "Yes"},
        {"AN6", 47.133, 84.856, 31.362661, -93.107252, "Yes"},
        {"AN7", 40.952, 80.807, 31.344574, -93.149283, "Yes"},
        {"AN8", 44.044, 80.812, 31.344596, -93.128257, "Yes"},
        {"AN9", 47.136, 80.816, 31.344615, -93.107231, "Yes"},
        {"AO1", 50.224, 88.9, 31.380722, -93.086239, "Yes"},
        {"AO2", 53.317, 88.903, 31.380734, -93.065205, "Yes"},
        {"AO3", 56.41, 88.905, 31.380743, -93.044171, "Yes"},
        {"AO4", 50.226, 84.86, 31.362677, -93.086222, "Yes"},
        {"AO5", 53.319, 84.862, 31.362689, -93.065193, "Yes"},
        {"AO6", 56.412, 84.864, 31.362698, -93.044163, "Yes"},
        {"AO7", 50.228, 80.819, 31.344631, -93.086206, "Yes"},
        {"AO8", 53.321, 80.822, 31.344644, -93.06518, "Yes"},
        {"AO9", 56.413, 80.824, 31.344653, -93.044154, "Yes"},
        {"AP7", 13.093, 92.848, 31.398349, -93.338708, "Yes"},
        {"AP8", 16.187, 92.86, 31.398403, -93.31767, "Yes"},
        {"AP9", 19.281, 92.871, 31.398453, -93.296633, "Yes"},
        {"AQ7", 22.375, 92.882, 31.3985, -93.275595, "Yes"},
        {"AQ8", 25.469, 92.892, 31.398544, -93.254558, "Yes"},
        {"AQ9", 28.563, 92.901, 31.398584, -93.23352, "Yes"},
        {"AR7", 31.657, 92.909, 31.39862, -93.212482, "Yes"},
        {"AR8", 34.751, 92.916, 31.398653, -93.191444, "Yes"},
        {"AR9", 37.845, 92.923, 31.398683, -93.170406, "Yes"},
        {"AS7", 40.939, 92.929, 31.39871, -93.149369, "Yes"},
        {"AS8", 44.033, 92.934, 31.398732, -93.128331, "Yes"},
        {"AS9", 47.127, 92.938, 31.398751, -93.107293, "Yes"},
        {"AT7", 50.221, 92.942, 31.398768, -93.086255, "Yes"},
        {"AT8", 53.315, 92.945, 31.39878, -93.065217, "Yes"},
        {"AT9", 56.409, 92.947, 31.398789, -93.044179, "Yes"},
        {"B1", 42.562, 14.26, 31.046829, -93.138337, "Yes"},
        {"B2", 45.644, 14.264, 31.046849, -93.117376, "Yes"},
        {"B3", 48.727, 14.268, 31.046867, -93.096416, "Yes"},
        {"B4", 42.565, 10.233, 31.028782, -93.13831, "Yes"},
        {"B5", 45.647, 10.237, 31.028803, -93.117354, "Yes"},
        {"B6", 48.729, 10.241, 31.02882, -93.096398, "Yes"},
        {"B7", 42.569, 6.207, 31.010736, -93.138284, "Yes"},
        {"B8", 45.651, 6.211, 31.010757, -93.117332, "Yes"},
        {"B9", 48.732, 6.215, 31.010774, -93.09638, "Yes"},
        {"C1", 51.809, 14.271, 31.046881, -93.075456, "Yes"},
        {"C2", 54.892, 14.273, 31.046891, -93.054496, "Yes"},
        {"C3", 57.975, 14.275, 31.046898, -93.033536, "Yes"},
        {"C4", 51.811, 10.244, 31.028834, -93.075442, "Yes"},
        {"C5", 54.893, 10.247, 31.028845, -93.054486, "Yes"},
        {"C6", 57.975, 10.248, 31.028852, -93.03353, "Yes"},
        {"C7", 51.814, 6.218, 31.010788, -93.075428, "Yes"},
        {"C8", 54.895, 6.221, 31.010799, -93.054476, "Yes"},
        {"C9", 57.976, 6.222, 31.010806, -93.033523, "Yes"},
        {"D1", 61.057, 14.276, 31.046902, -93.012576, "Yes"},
        {"D2", 64.756, 14.276, 31.046902, -92.987424, "Yes"},
        {"D3", 67.839, 14.275, 31.046898, -92.966464, "Yes"},
        {"D4", 61.057, 10.249, 31.028856, -93.012574, "Yes"},
        {"D5", 64.756, 10.249, 31.028856, -92.987426, "Yes"},
        {"D6", 67.838, 10.248, 31.028852, -92.96647, "Yes"},
        {"D7", 61.058, 6.223, 31.010809, -93.012571, "Yes"},
        {"D8", 64.755, 6.223, 31.010809, -92.987429, "Yes"},
        {"D9", 67.837, 6.222, 31.010806, -92.966477, "Yes"},
        {"E1", 70.921, 14.273, 31.046891, -92.945504, "Yes"},
        {"E2", 74.004, 14.271, 31.046881, -92.924544, "Yes"},
        {"E3", 77.087, 14.268, 31.046867, -92.903584, "Yes"},
        {"E4", 70.92, 10.247, 31.028845, -92.945514, "Yes"},
        {"E5", 74.002, 10.244, 31.028834, -92.924558, "Yes"},
        {"E6", 77.084, 10.241, 31.02882, -92.903602, "Yes"},
        {"E7", 70.918, 6.221, 31.010799, -92.945524, "Yes"},
        {"E8", 74.0, 6.218, 31.010788, -92.924572, "Yes"},
        {"E9", 77.081, 6.215, 31.010774, -92.90362, "Yes"},
        {"F1", 80.169, 14.264, 31.046849, -92.882624, "Yes"},
        {"F2", 83.252, 14.26, 31.046829, -92.861663, "Yes"},
        {"F3", 86.334, 14.254, 31.046805, -92.840703, "Yes"},
        {"F4", 80.166, 10.237, 31.028803, -92.882646, "Yes"},
        {"F5", 83.248, 10.233, 31.028782, -92.86169, "Yes"},
        {"F6", 86.33, 10.227, 31.028758, -92.840734, "Yes"},
        {"F7", 80.163, 6.211, 31.010757, -92.882668, "Yes"},
        {"F8", 83.244, 6.207, 31.010736, -92.861716, "Yes"},
        {"F9", 86.325, 6.201, 31.010712, -92.840764, "Yes"},
        {"G1", 33.297, 26.326, 31.100884, -93.201331, "Yes"},
        {"G2", 36.381, 26.332, 31.100915, -93.180359, "Yes"},
        {"G3", 39.466, 26.339, 31.100943, -93.159387, "Yes"},
        {"G4", 33.303, 22.297, 31.082838, -93.201293, "Yes"},
        {"G5", 36.386, 22.303, 31.082869, -93.180325, "Yes"},
        {"G6", 39.47, 22.31, 31.082897, -93.159357, "Yes"},
        {"G7", 33.308, 18.268, 31.064792, -93.201254, "Yes"},
        {"G8", 36.391, 18.275, 31.064823, -93.180291, "Yes"},
        {"G9", 39.475, 18.282, 31.064851, -93.159327, "Yes"},
        {"H1", 42.55, 26.344, 31.100967, -93.138415, "Yes"},
        {"H2", 45.634, 26.349, 31.100988, -93.117443, "Yes"},
        {"H3", 48.719, 26.353, 31.101005, -93.096471, "Yes"},
        {"H4", 42.554, 22.315, 31.082921, -93.138389, "Yes"},
        {"H5", 45.638, 22.32, 31.082942, -93.117421, "Yes"},
        {"H6", 48.721, 22.324, 31.082959, -93.096453, "Yes"},
        {"H7", 42.558, 18.287, 31.064875, -93.138363, "Yes"},
        {"H8", 45.641, 18.292, 31.064896, -93.117399, "Yes"},
        {"H9", 48.724, 18.295, 31.064913, -93.096434, "Yes"},
        {"I1", 51.803, 26.356, 31.101019, -93.075499, "Yes"},
        {"I2", 54.887, 26.358, 31.10103, -93.054527, "Yes"},
        {"I3", 57.972, 26.36, 31.101037, -93.033555, "Yes"},
        {"I4", 51.805, 22.327, 31.082973, -93.075485, "Yes"},
        {"I5", 54.889, 22.329, 31.082984, -93.054517, "Yes"},
        {"I6", 57.973, 22.331, 31.082991, -93.033549, "Yes"},
        {"I7", 51.807, 18.299, 31.064927, -93.075471, "Yes"},
        {"I8", 54.89, 18.301, 31.064938, -93.054507, "Yes"},
        {"I9", 57.974, 18.302, 31.064944, -93.033542, "Yes"},
        {"J1", 61.056, 26.361, 31.101041, -93.012583, "Yes"},
        {"J2", 64.757, 26.361, 31.101041, -92.987417, "Yes"},
        {"J3", 67.842, 26.36, 31.101037, -92.966445, "Yes"},
        {"J4", 61.056, 22.331, 31.082994, -93.012581, "Yes"},
        {"J5", 64.757, 22.331, 31.082994, -92.987419, "Yes"},
        {"J6", 67.841, 22.331, 31.082991, -92.966451, "Yes"},
        {"J7", 61.057, 18.303, 31.064948, -93.012578, "Yes"},
        {"J8", 64.757, 18.303, 31.064948, -92.987422, "Yes"},
        {"J9", 67.84, 18.302, 31.064944, -92.966458, "Yes"},
        {"K1", 70.926, 26.358, 31.10103, -92.945473, "Yes"},
        {"K2", 74.01, 26.356, 31.101019, -92.924501, "Yes"},
        {"K3", 77.095, 26.353, 31.101005, -92.903529, "Yes"},
        {"K4", 70.924, 22.329, 31.082984, -92.945483, "Yes"},
        {"K5", 74.008, 22.327, 31.082973, -92.924515, "Yes"},
        {"K6", 77.092, 22.324, 31.082959, -92.903547, "Yes"},
        {"K7", 70.923, 18.301, 31.064938, -92.945493, "Yes"},
        {"K8", 74.006, 18.299, 31.064927, -92.924529, "Yes"},
        {"K9", 77.089, 18.295, 31.064913, -92.903566, "Yes"},
        {"L1", 80.179, 26.349, 31.100988, -92.882557, "Yes"},
        {"L2", 83.263, 26.344, 31.100967, -92.861585, "Yes"},
        {"L3", 86.348, 26.339, 31.100943, -92.840613, "Yes"},
        {"L4", 80.176, 22.32, 31.082942, -92.882579, "Yes"},
        {"L5", 83.259, 22.315, 31.082921, -92.861611, "Yes"},
        {"L6", 86.343, 22.31, 31.082897, -92.840643, "Yes"},
        {"L7", 80.172, 18.292, 31.064896, -92.882601, "Yes"},
        {"L8", 83.256, 18.287, 31.064875, -92.861637, "Yes"},
        {"L9", 86.339, 18.282, 31.064851, -92.840673, "Yes"},
        {"M1", 33.28, 38.417, 31.155022, -93.201445, "Yes"},
        {"M2", 36.366, 38.424, 31.155053, -93.180461, "Yes"},
        {"M3", 39.452, 38.43, 31.155081, -93.159477, "Yes"},
        {"M4", 33.286, 34.386, 31.136976, -93.201407, "Yes"},
        {"M5", 36.371, 34.393, 31.137007, -93.180427, "Yes"},
        {"M6", 39.457, 34.399, 31.137035, -93.159447, "Yes"},
        {"M7", 33.291, 30.355, 31.11893, -93.201369, "Yes"},
        {"M8", 36.376, 30.362, 31.118961, -93.180393, "Yes"},
        {"M9", 39.461, 30.368, 31.118989, -93.159417, "Yes"},
        {"N1", 42.538, 38.435, 31.155105, -93.138494, "Yes"},
        {"N2", 45.625, 38.44, 31.155126, -93.11751, "Yes"},
        {"N3", 48.711, 38.444, 31.155143, -93.096526, "Yes"},
        {"N4", 42.542, 34.404, 31.137059, -93.138467, "Yes"},
        {"N5", 45.628, 34.409, 31.13708, -93.117488, "Yes"},
        {"N6", 48.713, 34.413, 31.137097, -93.096508, "Yes"},
        {"N7", 42.546, 30.374, 31.119013, -93.138441, "Yes"},
        {"N8", 45.631, 30.378, 31.119034, -93.117465, "Yes"},
        {"N9", 48.716, 30.382, 31.119051, -93.096489, "Yes"},
        {"O1", 51.797, 38.447, 31.155157, -93.075542, "Yes"},
        {"O2", 54.883, 38.449, 31.155168, -93.054558, "Yes"},
        {"O3", 57.969, 38.451, 31.155175, -93.033574, "Yes"},
        {"O4", 51.799, 34.416, 31.137111, -93.075527, "Yes"},
        {"O5", 54.884, 34.418, 31.137122, -93.054548, "Yes"},
        {"O6", 57.97, 34.42, 31.137129, -93.033568, "Yes"},
        {"O7", 51.801, 30.385, 31.119065, -93.075513, "Yes"},
        {"O8", 54.886, 30.388, 31.119076, -93.054537, "Yes"},
        {"O9", 57.971, 30.389, 31.119083, -93.033561, "Yes"},
        {"P1", 61.055, 38.452, 31.155179, -93.01259, "Yes"},
        {"P2", 64.758, 38.452, 31.155179, -92.98741, "Yes"},
        {"P3", 67.844, 38.451, 31.155175, -92.966426, "Yes"},
        {"P4", 61.055, 34.421, 31.137133, -93.012588, "Yes"},
        {"P5", 64.758, 34.421, 31.137133, -92.987412, "Yes"},
        {"P6", 67.844, 34.42, 31.137129, -92.966432, "Yes"},
        {"P7", 61.056, 30.39, 31.119087, -93.012585, "Yes"},
        {"P8", 64.758, 30.39, 31.119087, -92.987415, "Yes"},
        {"P9", 67.842, 30.389, 31.119083, -92.966439, "Yes"},
        {"Q1", 70.93, 38.449, 31.155168, -92.945442, "Yes"},
        {"Q2", 74.017, 38.447, 31.155157, -92.924458, "Yes"},
        {"Q3", 77.103, 38.444, 31.155143, -92.903474, "Yes"},
        {"Q4", 70.929, 34.418, 31.137122, -92.945452, "Yes"},
        {"Q5", 74.014, 34.416, 31.137111, -92.924473, "Yes"},
        {"Q6", 77.1, 34.413, 31.137097, -92.903492, "Yes"},
        {"Q7", 70.927, 30.388, 31.119076, -92.945463, "Yes"},
        {"Q8", 74.012, 30.385, 31.119065, -92.924487, "Yes"},
        {"Q9", 77.097, 30.382, 31.119051, -92.903511, "Yes"},
        {"R1", 80.189, 38.44, 31.155126, -92.88249, "Yes"},
        {"R2", 83.275, 38.435, 31.155105, -92.861506, "Yes"},
        {"R3", 86.361, 38.43, 31.155081, -92.840523, "Yes"},
        {"R4", 80.186, 34.409, 31.13708, -92.882512, "Yes"},
        {"R5", 83.271, 34.404, 31.137059, -92.861533, "Yes"},
        {"R6", 86.356, 34.399, 31.137035, -92.840553, "Yes"},
        {"R7", 80.182, 30.378, 31.119034, -92.882535, "Yes"},
        {"R8", 83.267, 30.374, 31.119013, -92.861559, "Yes"},
        {"R9", 86.352, 30.368, 31.118989, -92.840583, "Yes"}
        }
    ),
    Joined = Table.NestedJoin(LogicalTable, {"Keypad_ID"}, SurveyedGeo, {"Keypad_ID"}, "_G", JoinKind.LeftOuter),
    Expanded = Table.ExpandTableColumn(Joined, "_G", {"Map_X", "Map_Y", "Lat", "Lon", "Is_On_Map"}),
    CleanFlag = Table.ReplaceValue(Expanded, null, "No", Replacer.ReplaceValue, {"Is_On_Map"})
in
    CleanFlag


// === TABLE: Dim_Rotations ===
let
    BaseRows = {
        {"26-05", "3-82 ABN", "26-05 · 3-82 ABN", "FY26", #date(2026, 3, 11), 10, 13, 8, "Historical (Embedded)", "Embedded FY26 Baseline", "Keypad SUAS Tracker 26-05", "FY26 JRTC Rotation 26-05 (238 closed missions)", 2605},
        {"26-06", "3-101 ABN", "26-06 · 3-101 ABN", "FY26", #date(2026, 4, 8), 7, 13, 8, "Historical (Embedded)", "Embedded FY26 Baseline", "Tracker 26-06", "FY26 JRTC Rotation 26-06 (286 closed missions)", 2606},
        {"26-07", "3-10 MTN", "26-07 · 3-10 MTN", "FY26", #date(2026, 5, 9), 8, 13, 8, "Historical (Embedded)", "Embedded FY26 Baseline", "UAS Tracker 26-07", "FY26 JRTC Rotation 26-07 (280 closed missions)", 2607},
        {"26-10", "2-82 ABN", "26-10 · 2-82 ABN", "FY26", #date(2026, 8, 25), 9, 15, 8, "Historical (Embedded)", "Embedded FY26 Baseline", "Keypad Tracker 26-10", "FY26 JRTC Rotation 26-10 (301 closed missions)", 2610}
    },
    BaseByRot = Record.FromList(BaseRows, List.Transform(BaseRows, each _{0})),
    MakeLiveRow = (slotLabel as text, en as nullable text, codeIn as nullable text, mbctIn as nullable text, t1In as nullable text, urlIn as nullable text, listIn as nullable text) as list =>
        let
            isOn = Text.Upper(Text.Trim(if en = null then "NO" else en)) = "YES",
            cleanUrl = fn_CleanSharePointUrl(urlIn),
            code = Text.Trim(if codeIn = null then "" else codeIn),
            mbct = Text.Trim(if mbctIn = null or Text.Trim(mbctIn) = "" then "RTU" else mbctIn),
            fy = if Text.Length(code) >= 2 then "FY" & Text.Start(code, 2) else "FY27",
            t1 = try Date.FromText(Text.Trim(if t1In = null then "" else t1In)) otherwise #date(2026, 11, 15),
            sortNum = try Int64.From(Number.FromText(Text.Select(code, {"0".."9"}))) otherwise 9999,
            lst = Text.Trim(if listIn = null then "" else listIn)
        in
            if isOn and cleanUrl <> "" and code <> "" then
                {{code, mbct, code & " · " & mbct, fy, t1, 10, 14, 8, "Live (" & slotLabel & ")", cleanUrl, lst, "Connected via " & slotLabel, sortNum}}
            else {},
    LiveRowsRaw = List.Combine({
        MakeLiveRow("Slot 1", p_Live1_Enable, p_Live1_Rotation, p_Live1_MBCT, p_Live1_T1_Date, p_Live1_Site_URL, p_Live1_List_Name),
        MakeLiveRow("Slot 2", p_Live2_Enable, p_Live2_Rotation, p_Live2_MBCT, p_Live2_T1_Date, p_Live2_Site_URL, p_Live2_List_Name),
        MakeLiveRow("Slot 3", p_Live3_Enable, p_Live3_Rotation, p_Live3_MBCT, p_Live3_T1_Date, p_Live3_Site_URL, p_Live3_List_Name)
    }),
    LiveCodes = List.Distinct(List.Transform(LiveRowsRaw, each _{0})),
    IsArchEnabled =
        Text.Upper(Text.Trim(if p_Enable_Archive_Folder = null then "YES" else p_Enable_Archive_Folder)) = "YES"
        and fn_CleanSharePointUrl(p_Archive_Hub_Site_URL) <> "",
    ArchiveRows =
        if not IsArchEnabled then {}
        else
            let
                ArchTbl = SRC_Archive_Missions,
                CalTbl = SRC_Archive_Calendar,
                CalRecs = Table.ToRecords(CalTbl),
                CalByRot =
                    if List.Count(CalRecs) = 0 then []
                    else Record.FromList(CalRecs, List.Transform(CalRecs, each [Rotation])),
                Grouped = Table.Group(
                    ArchTbl,
                    {"Rotation"},
                    {
                        {"MinDate", each List.Min(List.RemoveNulls([Report_Date])), type nullable date},
                        {"MaxDate", each List.Max(List.RemoveNulls([Report_Date])), type nullable date},
                        {"FileName", each List.First([_Archive_FileName]), type text}
                    }
                ),
                NotLive = Table.SelectRows(Grouped, each not List.Contains(LiveCodes, [Rotation])),
                Built = Table.TransformRows(
                    NotLive,
                    (r) =>
                        let
                            code = r[Rotation],
                            fname = if r[FileName] = null then code & ".csv" else r[FileName],
                            hasCal = Record.HasFields(CalByRot, code),
                            calRec = if hasCal then Record.Field(CalByRot, code) else null,
                            hasBase = Record.HasFields(BaseByRot, code),
                            baseRow = if hasBase then Record.Field(BaseByRot, code) else null,
                            mbct =
                                if hasCal and calRec[MBCT_Unit] <> null and Text.Trim(calRec[MBCT_Unit]) <> "" then calRec[MBCT_Unit]
                                else if hasBase then baseRow{1}
                                else fn_ExtractMbctFromFilename(fname, code),
                            fy = if Text.Length(code) >= 2 then "FY" & Text.Start(code, 2) else "FY27",
                            spanDays = if r[MinDate] <> null and r[MaxDate] <> null then Duration.Days(r[MaxDate] - r[MinDate]) else 0,
                            autoT1 =
                                if r[MinDate] = null then #date(2026, 10, 1)
                                else if spanDays >= 14 then Date.AddDays(r[MinDate], 10)
                                else r[MinDate],
                            t1 =
                                if hasCal and calRec[T1_Start_Date] <> null then calRec[T1_Start_Date]
                                else if hasBase then baseRow{4}
                                else autoT1,
                            rsoi = if hasCal and calRec[RSOI_Days] <> null then calRec[RSOI_Days] else if hasBase then baseRow{5} else 10,
                            fof = if hasCal and calRec[FOF_Days] <> null then calRec[FOF_Days] else if hasBase then baseRow{6} else 14,
                            sortNum = try Int64.From(Number.FromText(Text.Select(code, {"0".."9"}))) otherwise 9999
                        in
                            {code, mbct, code & " · " & mbct, fy, t1, rsoi, fof, 8, "Archived (PlansEMC)", "PlansEMC / Achive Keypad Trackers", fname, "Auto-loaded from PlansEMC Archive Folder", sortNum}
                )
            in
                Built,
    CoveredCodes = List.Distinct(List.Combine({LiveCodes, List.Transform(ArchiveRows, each _{0})})),
    RemainingBase = List.Select(BaseRows, each not List.Contains(CoveredCodes, _{0})),
    AllRows = List.Combine({RemainingBase, ArchiveRows, LiveRowsRaw}),
    RawTable = #table(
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
    ),
    Source = Table.Distinct(RawTable, {"Rotation"})
in
    Source


// === TABLE: Dim_Weather_Daily ===
let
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
    Sorted


// === TABLE: Fact_Missions ===
let
    IsLive1 = Text.Upper(Text.Trim(if p_Live1_Enable = null then "NO" else p_Live1_Enable)) = "YES" and fn_CleanSharePointUrl(p_Live1_Site_URL) <> "",
    IsLive2 = Text.Upper(Text.Trim(if p_Live2_Enable = null then "NO" else p_Live2_Enable)) = "YES" and fn_CleanSharePointUrl(p_Live2_Site_URL) <> "",
    IsLive3 = Text.Upper(Text.Trim(if p_Live3_Enable = null then "NO" else p_Live3_Enable)) = "YES" and fn_CleanSharePointUrl(p_Live3_Site_URL) <> "",
    IsArchEnabled = Text.Upper(Text.Trim(if p_Enable_Archive_Folder = null then "YES" else p_Enable_Archive_Folder)) = "YES" and fn_CleanSharePointUrl(p_Archive_Hub_Site_URL) <> "",
    LiveTables = List.Combine({
        if IsLive1 then {SRC_Live_Slot_1} else {},
        if IsLive2 then {SRC_Live_Slot_2} else {},
        if IsLive3 then {SRC_Live_Slot_3} else {}
    }),
    LiveCombined = if List.Count(LiveTables) = 0 then null else Table.Combine(LiveTables),
    LiveRotCodes = if LiveCombined = null then {} else List.Distinct(LiveCombined[Rotation]),
    ArchRaw =
        if not IsArchEnabled then null
        else
            let
                NoMeta = Table.RemoveColumns(SRC_Archive_Missions, {"_Archive_FileName"}, MissingField.Ignore),
                Filtered = Table.SelectRows(NoMeta, each not List.Contains(LiveRotCodes, [Rotation]))
            in
                Filtered,
    ArchRotCodes = if ArchRaw = null then {} else List.Distinct(ArchRaw[Rotation]),
    CoveredRotCodes = List.Distinct(List.Combine({LiveRotCodes, ArchRotCodes})),
    BaseAll = Table.Combine({
        SRC_Hist_26_05,
        SRC_Hist_26_06,
        SRC_Hist_26_07,
        SRC_Hist_26_10
    }),
    BaseFiltered =
        if List.Count(CoveredRotCodes) = 0 then BaseAll
        else Table.SelectRows(BaseAll, each not List.Contains(CoveredRotCodes, [Rotation])),
    PartsToCombine = List.Combine({
        {BaseFiltered},
        if ArchRaw <> null then {ArchRaw} else {},
        if LiveCombined <> null then {LiveCombined} else {}
    }),
    Combined = Table.Combine(PartsToCombine),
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
    RemovedHelper


// === TABLE: Refresh_Metadata ===
let
    NowUtc = DateTimeZone.UtcNow(),
    NowLocal = DateTimeZone.LocalNow(),
    Result = #table(
        type table [Last_Refresh_UTC = datetimezone, Last_Refresh_Local = datetimezone, Last_Refresh_Text = text],
        {{NowUtc, NowLocal, DateTimeZone.ToText(NowLocal, "yyyy-MM-dd HH:mm") & " Local"}}
    )
in
    Result


// === TABLE: _Measures ===
let
    Source = #table(type table [_Dummy = Int64.Type], {{1}})
in
    Source

