// =============================================================================
// UAS FY MASTER — STANDALONE POWER QUERY (M) BACKUP PACK
// Auto-extracted from UAS_FY_Master.SemanticModel/definition/
// Use this only if you ever need to rebuild queries manually in a blank PBIX.
// =============================================================================

// --- SHARED FUNCTIONS & SOURCE TEMPLATES (expressions.tmdl) ---
/// Expands JSON MultiChoice arrays, single/range/slash/space/concatenated keypads, 0->O typos, and Fighter Quads.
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

/// Parses altitude text (including SharePoint Admin choice) into Low (SFC-700), MEDEVAC Buffer (701-1299), High (1300-2500), and Above 2500.
expression fn_ParseAltitude =
		let
		    fn = (rawAlt as nullable text) as record =>
		        let
		            Raw = if rawAlt = null then "" else Text.Upper(Text.Trim(rawAlt)),
		            IsAdminText = Text.Contains(Raw, "ADMIN") or Text.Contains(Raw, "MEDEVAC"),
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
		            CrossesMedevac =
		                if IsAdminText or (AltMin <> null and AltMax <> null and AltMin < 1300 and AltMax > 700)
		                then "Yes"
		                else "No",
		            Band =
		                if IsAdminText then "MEDEVAC Buffer (701-1299)"
		                else if AltMax = null then "Unreported"
		                else if AltMax <= 700 then "Low (SFC-700)"
		                else if AltMin < 1300 and AltMax > 700 then "MEDEVAC Buffer (701-1299)"
		                else if AltMin >= 1300 and AltMax <= 2500 then "High (1300-2500)"
		                else "Above 2500 (>2500)"
		        in
		            [
		                Alt_Min = AltMin,
		                Alt_Max = AltMax,
		                Altitude_Band = Band,
		                Crosses_MEDEVAC_Buffer = CrossesMedevac
		            ]
		in
		    fn
	lineageTag: 95a784e1-2160-53ed-afb4-cf8a67ccf1d0

	annotation PBI_NavigationStepName = Navigation

	annotation PBI_ResultType = Function

/// Maps every exact SharePoint Internal Name and Display Name, handles comma-formatted minutes, guards >240h outliers, and tags OPFOR 509th as RED.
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
		                            Crosses_MEDEVAC_Buffer = AltRec[Crosses_MEDEVAC_Buffer],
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
		                    "MSN_Altitude_Raw", "Alt_Min", "Alt_Max", "Altitude_Band", "Crosses_MEDEVAC_Buffer",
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

/// Embedded unclassified synthetic data for Rotation 26-09 (works offline immediately; remove once live lists/CSVs are added).
expression SRC_Demo_26_09 =
		let
		    RawCsv = Csv.Document(
		        Binary.FromText("TVNOIFN0YXR1cyxSZXBvcnQgVGltZSxFU1QgTVNOIER1cmF0aW9uLE1pc3Npb24gQ2xvc2VkLE9DL1QgQ2FsbHNpZ24sQ08gLSBCTixNb25pdG9yaW5nIE5ldCxBaXJjcmFmdCBUeXBlLExhdW5jaCBLZXlwYWQsTVNOIEtleXBhZCxNU04gQWx0aXR1ZGUsVUFTIFRyYWNrZXIgIywiU00gUmFuaywgTmFtZSIsU00gQmF0dGxlIFJvc3RlcixUb3RhbCBGbGlnaHRzLFRvdGFsIGZsaWdodCBtaW51dGVzLEVtZXJnZW5jeSBDb250YWN0IE51bWJlcixOb3Rlcw0KQ2xvc2VkLDA3LzExLzIwMjYgMTA6NTAgUE0sMiBocnMsMDcvMTIvMjAyNiAwMTo0NiBBTSxEUkFVR1IgMiwxLTMyNSBTQ1QsWlVMVSBBSVIsVGVhbCAzL0JsYWNrIFdpZG93LEM1LCJDMS0zLCBJNy05IiwxNTAtNDAwLFNZTi0yNi0wOS0xMDAwLCJTR1QgU1lOVEgsIEFMUEhBIixBQTEwMDEsMiw5MCw1NTUtMDEwLTEwMDAsDQpDbG9zZWQsMDcvMjQvMjAyNiAwODozMCBBTSwxIGhycywwNy8yNC8yMDI2IDEyOjI2IFBNLFZJS0lORyAxMSwyLTUwOCxPUEZPUiBUQUMsU0tZTE9SRCxJNSwiSTIvNS84LCBKNC81IiwxMzAwLTIwMDAsU1lOLTI2LTA5LTEwMDEsIlNQQyBTWU5USCwgR09MRiIsR0cxMDA3LDMsMTU5LDU1NS0wMTAtMTAwMSwNCkNsb3NlZCwwNy8yNy8yMDI2IDEyOjUwIFBNLDQgaHJzLDA3LzI3LzIwMjYgMDQ6NTQgUE0sRFJBVUdSIDIsQi8xLTUwOSxPUEZPUiBUQUMsREpJIE1BVklLLEg1LEg1LDE1MC00MDAsU1lOLTI2LTA5LTEwMDIsIlNHVCBTWU5USCwgS0lMTyIsS0sxMDExLDYsMTMyLDU1NS0wMTAtMTAwMiwNCkNsb3NlZCwwNy8yOS8yMDI2IDEyOjMwIFBNLDMgaHJzLDA3LzI5LzIwMjYgMDM6MDIgUE0sSEFXSyAyMSxNRlJDLE9QUyBHUlAgTkVULFRlYWwgMy9CbGFjayBXaWRvdyxONSxONSwyMDAsU1lOLTI2LTA5LTEwMDMsIlNQQyBTWU5USCwgQlJBVk8iLEJCMTAwMiwzLDcyLDU1NS0wMTAtMTAwMywNCkNsb3NlZCwwNy8yNC8yMDI2IDAzOjUwIFBNLDMgaHJzLDA3LzI0LzIwMjYgMDU6MzMgUE0sRUFHTEUgMjgsMi01MDh0aCxaVUxVIEFJUixSUS0yOEIsTzUsIk80LTYsIE42IiwxNDAwLTIyMDAsU1lOLTI2LTA5LTEwMDQsIlNTRyBTWU5USCwgQ0hBUkxJRSIsQ0MxMDAzLDIsODAsNTU1LTAxMC0xMDA0LA0KQ2xvc2VkLDA3LzE3LzIwMjYgMDc6MjAgQU0sNCBocnMsMDcvMTcvMjAyNiAxMDowNiBBTSxWSUtJTkcgMTEsU0YsQkNUIEFJUiBORVQsU0tZTE9SRCxBSDksIkFIMS05LCBBSTEtNiwgQU03LTkiLDIwMDAtMjUwMCxOL0EsIlNTRyBTWU5USCwgSE9URUwiLEhIMTAwOCwyLDcwLDU1NS0wMTAtMTAwNSwNCkNsb3NlZCwwNy8yMy8yMDI2IDA1OjEwIEFNLDEgaHJzLDA3LzIzLzIwMjYgMDc6MzAgQU0sVklLSU5HIDE0LFNPRkQsT1BGT1IgVEFDLFRlYWwgMy9CbGFjayBXaWRvdyxENSxENSwzMDAsU1lOLTI2LTA5LTEwMDYsIlNQQyBTWU5USCwgQlJBVk8iLEJCMTAwMiwxLDIzLDU1NS0wMTAtMTAwNiwNCkNsb3NlZCwwNy8yNy8yMDI2IDA4OjMwIEFNLDMgaHJzLDA3LzI3LzIwMjYgMDk6NTcgQU0sRUFHTEUgMjgsMS0zMjUsT1BGT1IgVEFDLEZQViAxMCxRNywiUTctOSwgSzEtMyIsMzAwLFNZTi0yNi0wOS0xMDA3LCJTUEMgU1lOVEgsIExJTUEiLExMMTAxMiw2LDY2LDU1NS0wMTAtMTAwNywNCkNsb3NlZCwwNy8xNi8yMDI2IDEyOjAwIFBNLDEgaHJzLDA3LzE2LzIwMjYgMDI6MzIgUE0sSEFXSyAyMSwxLTMyNSBTQ1QsT1BTIEdSUCBORVQsUlEtMjhCLEQ1LCJENC05LCBFNC83IiwzMDAtNjAwLFNZTi0yNi0wOS0xMDA4LCJTUEMgU1lOVEgsIEJSQVZPIixCQjEwMDIsMiw4OCw1NTUtMDEwLTEwMDgsDQpDbG9zZWQsMDcvMTkvMjAyNiAwOTo0MCBQTSwyIGhycywwNy8xOS8yMDI2IDExOjQ3IFBNLEZBTENPTiAwNywxLTUwOXRoLFpVTFUgQUlSLEZQViAxMCxRNyxRNyw1MDAtNzAwLFNZTi0yNi0wOS0xMDA5LCJTUEMgU1lOVEgsIEdPTEYiLEdHMTAwNyw0LDY0LDU1NS0wMTAtMTAwOSwNCkNsb3NlZCwwNy8yNS8yMDI2IDA1OjE1IFBNLDQgaHJzLDA3LzI1LzIwMjYgMDg6NTYgUE0sRUFHTEUgMjgsMTMyNSBTQ1QsT1BTIEdSUCBORVQsQzEwMCxNOCwiTTctOSwgRzEtMyIsNTAwLFNZTi0yNi0wOS0xMDEwLCJTU0cgU1lOVEgsIEhPVEVMIixISDEwMDgsNCwxNjQsNTU1LTAxMC0xMDEwLA0KQ2xvc2VkLDA3LzE5LzIwMjYgMDQ6MTAgUE0sMSBocnMsMDcvMTkvMjAyNiAwNjoxNSBQTSxGQUxDT04gMDcsMi01MDgsT1BGT1IgVEFDLFJRLTI4QixJNSwiSTIvNS84LCBKNC81IiwzMDAtNjAwLFNZTi0yNi0wOS0xMDExLCJTUEMgU1lOVEgsIEJSQVZPIixCQjEwMDIsMyw4MSw1NTUtMDEwLTEwMTEsDQpDbG9zZWQsMDcvMjUvMjAyNiAwMzoxMCBQTSw0IGhycywwNy8yNS8yMDI2IDA1OjA4IFBNLFpVTFUgMDIsU09GRCxBVk4gVEFDIDEsVGVhbCAzL0JsYWNrIFdpZG93LEFGMixBSzIvNS84LDE1MC00MDAsU1lOLTI2LTA5LTEwMTIsIlNQQyBTWU5USCwgQlJBVk8iLEJCMTAwMiwzLDk2LDU1NS0wMTAtMTAxMiwNCkNsb3NlZCwwNy8xMi8yMDI2IDAxOjIwIFBNLDIgaHJzLDA3LzEyLzIwMjYgMDM6NTQgUE0sVklLSU5HIDExLEEvMi0zMjUsT1BGT1IgVEFDLFNLWUxPUkQsTzUsIk8xLTksIEkxLTMiLDEzMDAtMjAwMCxOL0EsIlNQQyBTWU5USCwgQlJBVk8iLEJCMTAwMiwxLDQxLDU1NS0wMTAtMTAxMywNCkNsb3NlZCwwNy8yOC8yMDI2IDA4OjE1IEFNLDIgaHJzLDA3LzI4LzIwMjYgMTE6MjcgQU0sRFJBVUdSIDEsMS01MDl0aCBPUEZPUixCQ1QgQUlSIE5FVCxESkkgTUFWSUssRTQsRTQsMTUwLTQwMCxTWU4tMjYtMDktMTAxNCwiU0dUIFNZTlRILCBLSUxPIixLSzEwMTEsNCwxMDQsNTU1LTAxMC0xMDE0LA0KQ2xvc2VkLDA4LzAxLzIwMjYgMTA6NDUgUE0sNiBocnMsMDgvMDIvMjAyNiAwMjo1OSBBTSxaVUxVIDAyLDEtNTA5dGggT1BGT1IsWlVMVSBBSVIsR2hvc3QgWCxHNiwiRzEtOSwgTTctOSIsMjAwMC0yNTAwLFNZTi0yNi0wOS0xMDE1LCJDUEwgU1lOVEgsIEVDSE8iLEVFMTAwNSw0LDE0NCw1NTUtMDEwLTEwMTUsDQpDbG9zZWQsMDcvMTgvMjAyNiAwNToxNSBBTSwxIGhycywwNy8xOC8yMDI2IDA3OjE2IEFNLEJBTlNIRUUgMSxCLzEtNTA5LFpVTFUgQUlSLFRlYWwgMy9CbGFjayBXaWRvdyxLNCxLNCwyMDAsU1lOLTI2LTA5LTEwMTYsIlNGQyBTWU5USCwgREVMVEEiLEREMTAwNCwxLDM1LDU1NS0wMTAtMTAxNiwNCkNsb3NlZCwwNy8xMi8yMDI2IDA4OjMwIEFNLDYgaHJzLDA3LzEyLzIwMjYgMTA6NDYgQU0sVklLSU5HIDE0LFNPRkQsT1BTIEdSUCBORVQsVGVhbCAzL0JsYWNrIFdpZG93LE04LE04LDIwMCxOL0EsIlNHVCBTWU5USCwgRk9YVFJPVCIsRkYxMDA2LDEsMjEsNTU1LTAxMC0xMDE3LA0KQ2xvc2VkLDA3LzI4LzIwMjYgMTA6NDAgUE0sMiBocnMsMDcvMjkvMjAyNiAwMToyMCBBTSxWSUtJTkcgMTEsMS0zMjUgU0NULFpVTFUgQUlSLEMxMDAsQUYyLCJBRjEtNiwgQUs3LTkiLDEzMDAtMTgwMCxTWU4tMjYtMDktMTAxOCwiU1BDIFNZTlRILCBMSU1BIixMTDEwMTIsMSw0MCw1NTUtMDEwLTEwMTgsDQpDbG9zZWQsMDcvMjYvMjAyNiAwNTozMCBQTSwyIGhycywwNy8yNi8yMDI2IDA2OjQ4IFBNLERSQVVHUiAxLDItNTA4IEIgQ08sT1BTIEdSUCBORVQsUlEtMjhCLFE3LCJRNC83LCBQNi85Iiw1MDAsTi9BLCJDVzIgU1lOVEgsIElORElBIixJSTEwMDksMSwzNyw1NTUtMDEwLTEwMTksDQpDbG9zZWQsMDcvMzEvMjAyNiAwNjo0MCBQTSwzIGhycywwNy8zMS8yMDI2IDA4OjQ1IFBNLEVBR0xFIDI4LDEtMzI1LEFWTiBUQUMgMSxCdW1ibGViZWUsQUk4LCJBSTQvNS82LzcvOC85LCBBRDEvMi8zLzQvNSIsMzAwLFNZTi0yNi0wOS0xMDIwLCJTU0cgU1lOVEgsIENIQVJMSUUiLENDMTAwMyw0LDkyLDU1NS0wMTAtMTAyMCwNCkNsb3NlZCwwNy8xMy8yMDI2IDExOjQwIEFNLDEgaHJzLDA3LzEzLzIwMjYgMDI6MjQgUE0sV1JBSVRIIDIsMS0zMjUgU0NULFpVTFUgQUlSLEJ1bWJlbGJlZSxNOCxNOCw1MDAtNzAwLE4vQSwiU1NHIFNZTlRILCBIT1RFTCIsSEgxMDA4LDIsNTQsNTU1LTAxMC0xMDIxLA0KQ2xvc2VkLDA3LzIwLzIwMjYgMTA6MTAgQU0sMiBocnMsMDcvMjAvMjAyNiAxMjozMiBQTSxCQU5TSEVFIDEsMi01MDh0aCxPUEZPUiBUQUMsVGVhbCAzL0JsYWNrIFdpZG93LEFMNiwiQUw2LzksIEFNNC83IiwyMDAsU1lOLTI2LTA5LTEwMjIsIlNQQyBTWU5USCwgTElNQSIsTEwxMDEyLDEsMjcsNTU1LTAxMC0xMDIyLA0KQ2xvc2VkLDA3LzEwLzIwMjYgMDY6MDAgUE0sMSBocnMsMDcvMTAvMjAyNiAwODozMiBQTSxXUkFJVEggMiwxLTMyNSBTQ09VVCxBVk4gVEFDIDEsVGVhbCAzL0JsYWNrIFdpZG93LEFJOCxBSTgsU0ZDLTUwMCxTWU4tMjYtMDktMTAyMywiU1NHIFNZTlRILCBDSEFSTElFIixDQzEwMDMsMyw1MSw1NTUtMDEwLTEwMjMsDQpDbG9zZWQsMDcvMjkvMjAyNiAwODo0MCBQTSw2IGhycywwNy8zMC8yMDI2IDAxOjA3IEFNLFdSQUlUSCAyLE1GUkMsWlVMVSBBSVIsUlEtMjhCLEM1LCJDMS0zLCBJNy05IixTRkMtNzAwLFNZTi0yNi0wOS0xMDI0LCJDVzIgU1lOVEgsIElORElBIixJSTEwMDksMywxNzQsNTU1LTAxMC0xMDI0LA0KQ2xvc2VkLDA3LzI3LzIwMjYgMDc6NTAgQU0sNiBocnMsMDcvMjcvMjAyNiAxMDozOCBBTSxGQUxDT04gMDcsMS01MDl0aCxPUFMgR1JQIE5FVCxUZWFsIDMvQmxhY2sgV2lkb3csQUQzLEFEMywyMDAsU1lOLTI2LTA5LTEwMjUsIlNHVCBTWU5USCwgQUxQSEEiLEFBMTAwMSwyLDc4LDU1NS0wMTAtMTAyNSwNCkNsb3NlZCwwNy8xMy8yMDI2IDA1OjQ1IEFNLDYgaHJzLDA3LzEzLzIwMjYgMDc6NDUgQU0sWlVMVSAwMiwyLTUwOHRoLEJDVCBBSVIgTkVULFRlYWwgMy9CbGFjayBXaWRvdyxBSDksIkFJNC05LCBBSCA2LTkiLDIwMCxTWU4tMjYtMDktMTAyNiwiU0ZDIFNZTlRILCBKVUxJRVQiLEpKMTAxMCwxLDQyLDU1NS0wMTAtMTAyNiwNCkNsb3NlZCwwNy8yOC8yMDI2IDA3OjMwIFBNLDQgaHJzLDA3LzI4LzIwMjYgMDg6NDcgUE0sRkFMQ09OIDA3LDEtNTA5dGggT1BGT1IsT1BTIEdSUCBORVQsVGVhbCAzL0JsYWNrIFdpZG93LEQ1LCJEMS02LCBDMy82IiwyMDAsTi9BLCJTR1QgU1lOVEgsIEZPWFRST1QiLEZGMTAwNiwxLDM3LDU1NS0wMTAtMTAyNywNCkNsb3NlZCwwNy8yOS8yMDI2IDExOjAwIEFNLDYgaHJzLDA3LzI5LzIwMjYgMTI6NTQgUE0sQ09CUkEgMDUsMi01MDh0aCxPUEZPUiBUQUMsRlBWIDUsSzQsSzQsU0ZDLTUwMCxTWU4tMjYtMDktMTAyOCwiU1BDIFNZTlRILCBMSU1BIixMTDEwMTIsMywyNyw1NTUtMDEwLTEwMjgsDQpDbG9zZWQsMDcvMjgvMjAyNiAwNToxNSBBTSw2IGhycywwNy8yOC8yMDI2IDA2OjQ0IEFNLEVBR0xFIDI4LDEzMjUgU0NULEFWTiBUQUMgMSxGUFYgNSxHNiwiRzMvNi85LCBIMS80LzciLDMwMCxOL0EsIlNTRyBTWU5USCwgSE9URUwiLEhIMTAwOCwzLDYwLDU1NS0wMTAtMTAyOSwNCkNsb3NlZCwwNy8yOS8yMDI2IDAxOjAwIFBNLDIgaHJzLDA3LzI5LzIwMjYgMDM6NDEgUE0sRkFMQ09OIDA3LEEvMi0zMjUsT1BTIEdSUCBORVQsRlBWIDEwLEk1LEk0LTYsMjAwLFNZTi0yNi0wOS0xMDMwLCJTR1QgU1lOVEgsIEtJTE8iLEtLMTAxMSwzLDQyLDU1NS0wMTAtMTAzMCwNCkNsb3NlZCwwNy8yNy8yMDI2IDAxOjMwIFBNLDQgaHJzLDA3LzI3LzIwMjYgMDM6NDggUE0sRFJBVUdSIDIsMTggRU9ELEFWTiBUQUMgMSxSUS0yOEIsRTQsIkUxLTMsIEs3LTkiLDE1MDAsU1lOLTI2LTA5LTEwMzEsIlNGQyBTWU5USCwgREVMVEEiLEREMTAwNCwxLDU2LDU1NS0wMTAtMTAzMSwNCkNsb3NlZCwwNy8yNC8yMDI2IDA1OjQ1IFBNLDMgaHJzLDA3LzI0LzIwMjYgMDc6MDYgUE0sVklLSU5HIDE0LEEvMS01MDl0aCxaVUxVIEFJUixGUFYgNyxFNCxFNCwzMDAsU1lOLTI2LTA5LTEwMzIsIlNTRyBTWU5USCwgSE9URUwiLEhIMTAwOCw0LDQ4LDU1NS0wMTAtMTAzMiwNCkNsb3NlZCwwNy8yOS8yMDI2IDA3OjQwIEFNLDEgaHJzLDA3LzI5LzIwMjYgMDk6NTcgQU0sQ09CUkEgMDUsQi8xLTUwOSxCQ1QgQUlSIE5FVCxIRUxJT1MsTzUsIk80LTYsIE42IiwxMzAwLTE4MDAsU1lOLTI2LTA5LTEwMzMsIlNGQyBTWU5USCwgREVMVEEiLEREMTAwNCwzLDg0LDU1NS0wMTAtMTAzMywNCkNsb3NlZCwwNy8xNy8yMDI2IDEwOjIwIFBNLDQgaHJzLDA3LzE4LzIwMjYgMTI6MjUgQU0sQkFOU0hFRSAxLDItNTA4dGgsT1BGT1IgVEFDLEJ1bWJsZWJlZSxCMiwiQjEtMywgSDctOSIsMjAwLE4vQSwiU1BDIFNZTlRILCBCUkFWTyIsQkIxMDAyLDEsMTcsNTU1LTAxMC0xMDM0LA0KQ2xvc2VkLDA3LzEwLzIwMjYgMTA6MTUgUE0sNiBocnMsMDcvMTAvMjAyNiAxMToyMiBQTSxaVUxVIDAxLDUwOXRoIFJlY29uLE9QRk9SIFRBQyxUZWFsIDMvQmxhY2sgV2lkb3csQUw2LCJBTDYvOSwgQU00LzciLDE1MC00MDAsU1lOLTI2LTA5LTEwMzUsIlNTRyBTWU5USCwgSE9URUwiLEhIMTAwOCwyLDQyLDU1NS0wMTAtMTAzNSwNCkNsb3NlZCwwNy8yOS8yMDI2IDA2OjQwIFBNLDMgaHJzLDA3LzI5LzIwMjYgMDk6MTIgUE0sU1BFQ1RSRSA3LDEzMjUgU0NULEFWTiBUQUMgMSxDMTAwLFE3LCJRNC83LCBQNi85IiwxNDAwLTIyMDAsU1lOLTI2LTA5LTEwMzYsIlNTRyBTWU5USCwgQ0hBUkxJRSIsQ0MxMDAzLDIsOTYsNTU1LTAxMC0xMDM2LA0KQ2xvc2VkLDA3LzE0LzIwMjYgMTA6NDUgUE0sMSBocnMsMDcvMTUvMjAyNiAwMjowOSBBTSxEUkFVR1IgMiwxLTUwOXRoIE9QRk9SLE9QUyBHUlAgTkVULEZQViAxMCxBRDMsQUQzLDMwMCxTWU4tMjYtMDktMTAzNywiU0dUIFNZTlRILCBBTFBIQSIsQUExMDAxLDUsMTI1LDU1NS0wMTAtMTAzNywNCkNsb3NlZCwwNy8yNC8yMDI2IDExOjE1IEFNLDYgaHJzLDA3LzI0LzIwMjYgMDE6MjcgUE0sWlVMVSAwMSwxLTMyNSBTQ09VVFMsT1BTIEdSUCBORVQsR2hvc3QgWCxBSTgsIkFJNC05LCBBSDYvOSwgQU43LTkiLDEzMDAtMjAwMCxTWU4tMjYtMDktMTAzOCwiU0dUIFNZTlRILCBLSUxPIixLSzEwMTEsMSw1Myw1NTUtMDEwLTEwMzgsDQpDbG9zZWQsMDcvMTkvMjAyNiAwNToxNSBQTSw2IGhycywwNy8xOS8yMDI2IDA4OjU3IFBNLFJBVkVOIDA0LDUwOXRoIFJlY29uLE9QUyBHUlAgTkVULERKSSBNQVZJSyxQNCxQNCw4MDAtMTEwMCxTWU4tMjYtMDktMTAzOSwiQ1BMIFNZTlRILCBFQ0hPIixFRTEwMDUsNSwxMTAsNTU1LTAxMC0xMDM5LFZlcmlmeSBhaXJzcGFjZSBjb29yZGluYXRpb24gYXJvdW5kIDEwMDAgZnQgTUVERVZBQyBjb3JyaWRvci4NCkNsb3NlZCwwNy8xNS8yMDI2IDA3OjQ1IFBNLDMgaHJzLDA3LzE2LzIwMjYgMTI6MDAgQU0sVklLSU5HIDExLEEvMi0zMjUsQkNUIEFJUiBORVQsU0tZTE9SRCxNOCwiTTQtOSwgTjQvNyIsMjAwMC0yNTAwLE4vQSwiQ1cyIFNZTlRILCBJTkRJQSIsSUkxMDA5LDMsMTk4LDU1NS0wMTAtMTA0MCwNCkNsb3NlZCwwNy8xNi8yMDI2IDExOjMwIEFNLDYgaHJzLDA3LzE2LzIwMjYgMDE6MjUgUE0sU1BFQ1RSRSA3LDE4IEVPRCxPUEZPUiBUQUMsU0tZTE9SRCxKNSwiSjEtOSwgSzEvNC83IiwyMDAwLTI1MDAsU1lOLTI2LTA5LTEwNDEsIlNTRyBTWU5USCwgSE9URUwiLEhIMTAwOCwxLDM1LDU1NS0wMTAtMTA0MSwNCkNsb3NlZCwwNy8yNi8yMDI2IDA3OjUwIFBNLDIgaHJzLDA3LzI3LzIwMjYgMDI6MjYgQU0sQkFOU0hFRSAxLDEtNTA5dGggT1BGT1IsQkNUIEFJUiBORVQsR2hvc3QgWCxENSwiRDQtOSwgRTQvNyIsMjAwMC0yNTAwLFNZTi0yNi0wOS0xMDQyLCJTUEMgU1lOVEgsIEdPTEYiLEdHMTAwNyw0LDI4MCw1NTUtMDEwLTEwNDIsDQpDbG9zZWQsMDcvMjMvMjAyNiAwNTowMCBBTSw0IGhycywwNy8yMy8yMDI2IDA4OjIyIEFNLEhBV0sgMjEsMS0zMjUgU0NULEJDVCBBSVIgTkVULEMxMDAsRzYsIkczLzYvOSwgSDEvNC83IiwxNTAwLFNZTi0yNi0wOS0xMDQzLCJTU0cgU1lOVEgsIENIQVJMSUUiLENDMTAwMywyLDk2LDU1NS0wMTAtMTA0MywNCkNsb3NlZCwwNy8yMC8yMDI2IDEwOjMwIFBNLDQgaHJzLDA3LzIwLzIwMjYgMTE6MzMgUE0sUkFWRU4gMDQsQi8xLTIzLE9QRk9SIFRBQyxCdW1ibGViZWUsTzUsTzUsNDAwLTY1MCxTWU4tMjYtMDktMTA0NCwiU0ZDIFNZTlRILCBKVUxJRVQiLEpKMTAxMCwxLDIxLDU1NS0wMTAtMTA0NCwNCkNsb3NlZCwwNy8zMS8yMDI2IDEwOjQwIFBNLDQgaHJzLDA4LzAxLzIwMjYgMTI6MTMgQU0sQkFOU0hFRSAxLEEvMS01MDl0aCxPUEZPUiBUQUMsRlBWIDcsUDQsUDQsMTUwLTQwMCxTWU4tMjYtMDktMTA0NSwiQ1BMIFNZTlRILCBFQ0hPIixFRTEwMDUsMyw1MSw1NTUtMDEwLTEwNDUsDQpDbG9zZWQsMDcvMjgvMjAyNiAwNjo0NSBBTSw2IGhycywwNy8yOC8yMDI2IDA4OjI1IEFNLFNQRUNUUkUgNyxTRixaVUxVIEFJUixHaG9zdCBYLEU0LCJFMS02LCBGMS80IiwxMzAwLTIwMDAsU1lOLTI2LTA5LTEwNDYsIlNQQyBTWU5USCwgR09MRiIsR0cxMDA3LDEsNTgsNTU1LTAxMC0xMDQ2LA0KQ2xvc2VkLDA3LzE5LzIwMjYgMTE6MTAgQU0sNCBocnMsMDcvMTkvMjAyNiAxMjoxNyBQTSxIQVdLIDIxLE1GUkMsQVZOIFRBQyAxLFRlYWwgMy9CbGFjayBXaWRvdyxBUDksIkFQOCwgQVA5LCBBSzIvMyIsU0ZDLTUwMCxTWU4tMjYtMDktMTA0NywiU0ZDIFNZTlRILCBERUxUQSIsREQxMDA0LDEsMzksNTU1LTAxMC0xMDQ3LA0KQ2xvc2VkLDA3LzI2LzIwMjYgMDc6MDAgQU0sNCBocnMsMDcvMjYvMjAyNiAwODoyMSBBTSxaVUxVIDAxLDEtMzI2IEhIQ1MsQkNUIEFJUiBORVQsQzEwMCxFNCwiRTQvNS83LzgsIEQ2LzkiLFNGQy03MDAsU1lOLTI2LTA5LTEwNDgsIlNGQyBTWU5USCwgSlVMSUVUIixKSjEwMTAsMiw0OCw1NTUtMDEwLTEwNDgsDQpDbG9zZWQsMDcvMDcvMjAyNiAwOTowMCBBTSw0IGhycywwNy8wNy8yMDI2IDEwOjMxIEFNLFpVTFUgMDEsMi01MDgsT1BTIEdSUCBORVQsU0tZTE9SRCxPNSwiTzEtOSwgSTEtMyIsMTMwMC0yMDAwLE4vQSwiU1NHIFNZTlRILCBDSEFSTElFIixDQzEwMDMsMSw2NSw1NTUtMDEwLTEwNDksDQpDbG9zZWQsMDcvMjcvMjAyNiAwNzowMCBQTSw2IGhycywwNy8yNy8yMDI2IDEwOjEyIFBNLFpVTFUgMDIsMkYgVUFTIFNlY3Rpb24sWlVMVSBBSVIsR2hvc3QgWCxBRDMsIkFINi85LCBBSTQtOSwgQUQxLTYsIEFDMyIsMTgwMCxTWU4tMjYtMDktMTA1MCwiU1NHIFNZTlRILCBDSEFSTElFIixDQzEwMDMsMiwxMjgsNTU1LTAxMC0xMDUwLA0KQ2xvc2VkLDA4LzAyLzIwMjYgMDY6MTAgUE0sNCBocnMsMDgvMDIvMjAyNiAwODozOSBQTSxWSUtJTkcgMTEsNTA5dGggUmVjb24sT1BTIEdSUCBORVQsR2hvc3QgWCxBRDMsIkFEMS05LCBBRTEvNC83LCBBSTctOSIsMTUwMC0yNDAwLFNZTi0yNi0wOS0xMDUxLCJTU0cgU1lOVEgsIENIQVJMSUUiLENDMTAwMywyLDEyMiw1NTUtMDEwLTEwNTEsDQpDbG9zZWQsMDcvMjgvMjAyNiAwNTo1MCBBTSwzIGhycywwNy8yOC8yMDI2IDA4OjIwIEFNLFJBVkVOIDA0LEIvMS0yMyxCQ1QgQUlSIE5FVCxUZWFsIDMvQmxhY2sgV2lkb3csTzUsIk80LTYsIE42IiwzMDAsU1lOLTI2LTA5LTEwNTIsIlNHVCBTWU5USCwgS0lMTyIsS0sxMDExLDMsMTA1LDU1NS0wMTAtMTA1MiwNCkNsb3NlZCwwNy8yNi8yMDI2IDA5OjIwIEFNLDEgaHJzLDA3LzI2LzIwMjYgMTE6MTcgQU0sVklLSU5HIDExLDUwOXRoIFJlY29uLE9QUyBHUlAgTkVULFRlYWwgMy9CbGFjayBXaWRvdyxINSxINSwzMDAsU1lOLTI2LTA5LTEwNTMsIlNHVCBTWU5USCwgRk9YVFJPVCIsRkYxMDA2LDQsNjAsNTU1LTAxMC0xMDUzLA0KQ2xvc2VkLDA3LzIzLzIwMjYgMDY6NTAgQU0sNiBocnMsMDcvMjMvMjAyNiAxMDowMiBBTSxSQVZFTiAwNCwxLTMyNSBTQ1QsQkNUIEFJUiBORVQsVGVhbCAzL0JsYWNrIFdpZG93LE04LCJNNy05LCBHMS0zIiwxNTAtNDAwLFNZTi0yNi0wOS0xMDU0LCJTR1QgU1lOVEgsIEZPWFRST1QiLEZGMTAwNiwzLDgxLDU1NS0wMTAtMTA1NCwNCkNsb3NlZCwwNy8xNC8yMDI2IDEwOjE1IFBNLDQgaHJzLDA3LzE1LzIwMjYgMDE6MTYgQU0sV1JBSVRIIDIsMS0zMjUgU0NPVVQsQVZOIFRBQyAxLEZQViA1LEM1LCJDMS0zLCBJNy05IiwyMDAsU1lOLTI2LTA5LTEwNTUsIlNTRyBTWU5USCwgSE9URUwiLEhIMTAwOCw2LDEwMiw1NTUtMDEwLTEwNTUsDQpDbG9zZWQsMDcvMzEvMjAyNiAwNDozMCBQTSwyIGhycywwNy8zMS8yMDI2IDA2OjEwIFBNLEVBR0xFIDIwQiwyLTUwOCBCIENPLE9QUyBHUlAgTkVULEdob3N0IFgsQUw3LCJBTDEtOSwgQUsxLTksIEFHMS05IiwxNTAwLTI0MDAsU1lOLTI2LTA5LTEwNTYsIlNQQyBTWU5USCwgQlJBVk8iLEJCMTAwMiwxLDY0LDU1NS0wMTAtMTA1NiwNCkNsb3NlZCwwNy8yNC8yMDI2IDAxOjMwIFBNLDIgaHJzLDA3LzI0LzIwMjYgMDM6NDIgUE0sRFJBVUdSIDIsMS01MDl0aCBPUEZPUixBVk4gVEFDIDEsRlBWIDEwLE41LE41LDE1MC00MDAsU1lOLTI2LTA5LTEwNTcsIlNGQyBTWU5USCwgSlVMSUVUIixKSjEwMTAsMyw1MSw1NTUtMDEwLTEwNTcsDQpDbG9zZWQsMDcvMjUvMjAyNiAwNjo0MCBQTSwyIGhycywwNy8yNS8yMDI2IDEwOjIzIFBNLFJBVkVOIDA0LDItNTA4IEIgQ08sT1BTIEdSUCBORVQsUlEtMjhCLEc2LCJHMy82LzksIEgxLzQvNyIsMTUwMCxOL0EsIlNHVCBTWU5USCwgQUxQSEEiLEFBMTAwMSw0LDExNiw1NTUtMDEwLTEwNTgsDQpDbG9zZWQsMDgvMDIvMjAyNiAxMjowMCBQTSw0IGhycywwOC8wMi8yMDI2IDAyOjQ0IFBNLEVBR0xFIDI4LEIvMS01MDksQkNUIEFJUiBORVQsREpJIE1BVklLLEFQOSwiQVA4LCBBUDksIEFLMi8zIiwyMDAsU1lOLTI2LTA5LTEwNTksIkNXMiBTWU5USCwgSU5ESUEiLElJMTAwOSwzLDU3LDU1NS0wMTAtMTA1OSwNCkNsb3NlZCwwNy8xMi8yMDI2IDA1OjAwIEFNLDMgaHJzLDA3LzEyLzIwMjYgMTA6MTEgQU0sVklLSU5HIDExLEEvMS01MDl0aCxPUEZPUiBUQUMsR2hvc3QgWCxRNywiUTQvNywgUDYvOSIsMTMwMC0yMDAwLE4vQSwiU0dUIFNZTlRILCBBTFBIQSIsQUExMDAxLDQsMjI4LDU1NS0wMTAtMTA2MCwNCkNsb3NlZCwwNy8yOC8yMDI2IDA2OjIwIEFNLDYgaHJzLDA3LzI4LzIwMjYgMDk6MDkgQU0sWlVMVSAwMSxCLzEtNTA5LFpVTFUgQUlSLEZQViAxMCxKNSxKNSxTRkMtNTAwLFNZTi0yNi0wOS0xMDYxLCJTUEMgU1lOVEgsIExJTUEiLExMMTAxMiw3LDYzLDU1NS0wMTAtMTA2MSwNCkNsb3NlZCwwNy8wOS8yMDI2IDA2OjIwIEFNLDIgaHJzLDA3LzA5LzIwMjYgMDk6NDIgQU0sRUFHTEUgMjgsQi8xLTUwOSxBVk4gVEFDIDEsVGVhbCAzL0JsYWNrIFdpZG93LEIyLCJCMS0zLCBINy05IixTRkMtNTAwLFNZTi0yNi0wOS0xMDYyLCJTR1QgU1lOVEgsIEFMUEhBIixBQTEwMDEsNCwxNTIsNTU1LTAxMC0xMDYyLA0KQ2xvc2VkLDA3LzMwLzIwMjYgMDE6MDAgUE0sMiBocnMsMDcvMzAvMjAyNiAwNDoyMiBQTSxDT0JSQSAwNSwyLTUwOCBCIENPLFpVTFUgQUlSLEZQViAxMCxBUDksIkFQOCwgQVA5LCBBSzIvMyIsNDAwLTY1MCxTWU4tMjYtMDktMTA2MywiQ1cyIFNZTlRILCBJTkRJQSIsSUkxMDA5LDQsMTAwLDU1NS0wMTAtMTA2MywNCkNsb3NlZCwwNy8yMC8yMDI2IDA2OjQwIFBNLDYgaHJzLDA3LzIwLzIwMjYgMDg6MzkgUE0sV1JBSVRIIDIsMi01MDggQiBDTyxBVk4gVEFDIDEsVGVhbCAzL0JsYWNrIFdpZG93LE04LE04LDMwMCxTWU4tMjYtMDktMTA2NCwiU0ZDIFNZTlRILCBERUxUQSIsREQxMDA0LDEsNDEsNTU1LTAxMC0xMDY0LA0KQ2xvc2VkLDA3LzI0LzIwMjYgMDc6NTAgUE0sMSBocnMsMDcvMjQvMjAyNiAwOTo0NiBQTSxGQUxDT04gMDcsQS8xLTUwOXRoLFpVTFUgQUlSLFRTVE9STSxBSDksIkFJNC05LCBBRTEsIEFKNCwgQUo3LCBBSjUsIEFKOCwgQUQxLCBBRDIiLDEzMDAtMjAwMCxTWU4tMjYtMDktMTA2NSwiU0dUIFNZTlRILCBGT1hUUk9UIixGRjEwMDYsMSw3NCw1NTUtMDEwLTEwNjUsDQpDbG9zZWQsMDcvMTkvMjAyNiAxMjowMCBQTSwxIGhycywwNy8xOS8yMDI2IDAxOjU3IFBNLFZJS0lORyAxNCwxOCBFT0QsWlVMVSBBSVIsR2hvc3QgWCxQNCwiUDQtOSwgSjEtMywgUTQvNyIsMTMwMC0yMDAwLFNZTi0yNi0wOS0xMDY2LCJTRkMgU1lOVEgsIERFTFRBIixERDEwMDQsMSw1Myw1NTUtMDEwLTEwNjYsDQpDbG9zZWQsMDcvMjUvMjAyNiAwMzoxNSBQTSwyIGhycywwNy8yNS8yMDI2IDA0OjQ1IFBNLEJBTlNIRUUgMSxTRixPUEZPUiBUQUMsU0tZTE9SRCxHNiwiRzQtNiwgQTEtMyIsU0ZDLTcwMCxTWU4tMjYtMDktMTA2NywiU1BDIFNZTlRILCBMSU1BIixMTDEwMTIsMSw0Miw1NTUtMDEwLTEwNjcsDQpDbG9zZWQsMDcvMjgvMjAyNiAxMjozMCBQTSw0IGhycywwNy8yOC8yMDI2IDAxOjUzIFBNLEJBTlNIRUUgMSxTT0ZELEFWTiBUQUMgMSxDMTAwLEFMNiwiQUw2LzksIEFHMy82LzksIEFNNC83LCBBSDEvNC83IiwzMDAtNjAwLFNZTi0yNi0wOS0xMDY4LCJTR1QgU1lOVEgsIEZPWFRST1QiLEZGMTAwNiwyLDU4LDU1NS0wMTAtMTA2OCwNCkNsb3NlZCwwNy8yMC8yMDI2IDA2OjEwIFBNLDMgaHJzLDA3LzIwLzIwMjYgMTE6NDAgUE0sRUFHTEUgMjBCLFNPRkQsT1BGT1IgVEFDLFNLWUxPUkQsSzQsIks0LTksIEUxLTMiLDE4MDAsU1lOLTI2LTA5LTEwNjksIlNQQyBTWU5USCwgTElNQSIsTEwxMDEyLDMsMjYxLDU1NS0wMTAtMTA2OSwNCkNsb3NlZCwwNy8xOC8yMDI2IDA4OjUwIEFNLDEgaHJzLDA3LzE4LzIwMjYgMTI6MTYgUE0sUkFWRU4gMDQsMS0zMjUsWlVMVSBBSVIsQXJjaGVyLEM1LCJDMS0zLCBJNy05IiwxMzAwLTE4MDAsTi9BLCJTU0cgU1lOVEgsIENIQVJMSUUiLENDMTAwMywyLDk4LDU1NS0wMTAtMTA3MCwNCkNsb3NlZCwwNy8xMS8yMDI2IDAxOjQ1IFBNLDYgaHJzLDA3LzExLzIwMjYgMDQ6MjEgUE0sQkFOU0hFRSAxLDEtMzI1IFNDT1VUUyxPUEZPUiBUQUMsQzEwMCxNOCxNNC81LzcvOCxTRkMtNzAwLFNZTi0yNi0wOS0xMDcxLCJTRkMgU1lOVEgsIERFTFRBIixERDEwMDQsMSw0Miw1NTUtMDEwLTEwNzEsDQpDbG9zZWQsMDcvMTEvMjAyNiAwNjo1MCBQTSwxIGhycywwNy8xMi8yMDI2IDEyOjM2IEFNLEVBR0xFIDIwQixBLzEtNTA5dGgsT1BGT1IgVEFDLEdob3N0IFgsRzYsIkcxLTksIE03LTkiLDkwMC0xMjAwLFNZTi0yNi0wOS0xMDcyLCJTRkMgU1lOVEgsIERFTFRBIixERDEwMDQsNCwzMDAsNTU1LTAxMC0xMDcyLFZlcmlmeSBhaXJzcGFjZSBjb29yZGluYXRpb24gYXJvdW5kIDEwMDAgZnQgTUVERVZBQyBjb3JyaWRvci4NCkNsb3NlZCwwNy8yNC8yMDI2IDAzOjQwIFBNLDYgaHJzLDA3LzI0LzIwMjYgMDU6MzEgUE0sU1BFQ1RSRSA3LDEtMzI1IFNDT1VULE9QUyBHUlAgTkVULFRlYWwgMy9CbGFjayBXaWRvdyxONSwiTjQtNiwgTTYiLDMwMCxTWU4tMjYtMDktMTA3MywiU0ZDIFNZTlRILCBERUxUQSIsREQxMDA0LDEsMjAsNTU1LTAxMC0xMDczLA0KQ2xvc2VkLDA3LzE4LzIwMjYgMDg6MzAgQU0sMiBocnMsMDcvMTgvMjAyNiAxMDozOSBBTSxWSUtJTkcgMTEsMS01MDl0aCBPUEZPUixBVk4gVEFDIDEsR2hvc3QgWCxINSwiSDEtOSwgSTEvNC83Iiw1MDAtMTYwMCxTWU4tMjYtMDktMTA3NCwiU0dUIFNZTlRILCBBTFBIQSIsQUExMDAxLDEsNTIsNTU1LTAxMC0xMDc0LFZlcmlmeSBhaXJzcGFjZSBjb29yZGluYXRpb24gYXJvdW5kIDEwMDAgZnQgTUVERVZBQyBjb3JyaWRvci4NCkNsb3NlZCwwNy8zMS8yMDI2IDExOjQwIEFNLDMgaHJzLDA3LzMxLzIwMjYgMDI6MTEgUE0sWlVMVSAwMSxCLzEtNTA5LE9QRk9SIFRBQyxUZWFsIDMvQmxhY2sgV2lkb3csRTQsIkUxLTMsIEs3LTkiLDMwMCxTWU4tMjYtMDktMTA3NSwiU0dUIFNZTlRILCBGT1hUUk9UIixGRjEwMDYsMSw0NCw1NTUtMDEwLTEwNzUsDQpDbG9zZWQsMDcvMzAvMjAyNiAwNjoxMCBBTSwyIGhycywwNy8zMC8yMDI2IDA4OjE0IEFNLFZJS0lORyAxNCxBLzEtNTA5dGgsWlVMVSBBSVIsRlBWIDcsQzUsQzUsMTUwLTQwMCxOL0EsIlNQQyBTWU5USCwgTElNQSIsTEwxMDEyLDIsMjQsNTU1LTAxMC0xMDc2LA0KQ2xvc2VkLDA3LzIxLzIwMjYgMDY6NDAgUE0sMSBocnMsMDcvMjEvMjAyNiAwOToxMCBQTSxWSUtJTkcgMTEsMkYgVUFTIFNlY3Rpb24sWlVMVSBBSVIsVGVhbCAzL0JsYWNrIFdpZG93LE81LCJPNC02LCBONiIsNTAwLTcwMCxTWU4tMjYtMDktMTA3NywiU0dUIFNZTlRILCBGT1hUUk9UIixGRjEwMDYsNCw5Miw1NTUtMDEwLTEwNzcsDQpDbG9zZWQsMDcvMjUvMjAyNiAwODo1MCBQTSwzIGhycywwNy8yNS8yMDI2IDExOjE1IFBNLFNQRUNUUkUgNywxLTMyNSBTQ1QsT1BTIEdSUCBORVQsRlBWIDUsRTQsIkUxLTMsIEs3LTkiLDE1MC00MDAsU1lOLTI2LTA5LTEwNzgsIlNGQyBTWU5USCwgREVMVEEiLEREMTAwNCwyLDM2LDU1NS0wMTAtMTA3OCwNCkNsb3NlZCwwNy8xOS8yMDI2IDA2OjMwIEFNLDMgaHJzLDA3LzE5LzIwMjYgMDk6MTUgQU0sRUFHTEUgMjBCLEIvMS0yMyxPUEZPUiBUQUMsQXJjaGVyLEo1LCJKMS05LCBLMS80LzciLFNGQy03MDAsU1lOLTI2LTA5LTEwNzksIlNHVCBTWU5USCwgS0lMTyIsS0sxMDExLDIsMTE0LDU1NS0wMTAtMTA3OSwNCkNsb3NlZCwwNy8xMy8yMDI2IDAyOjQ1IFBNLDQgaHJzLDA3LzEzLzIwMjYgMDg6NTYgUE0sUkFWRU4gMDQsQi8xLTUwOSxPUFMgR1JQIE5FVCxHaG9zdCBYLFE3LCJRNC05LCBSNC83IiwxMzAwLTIwMDAsU1lOLTI2LTA5LTEwODAsIlNGQyBTWU5USCwgSlVMSUVUIixKSjEwMTAsNCwyOTIsNTU1LTAxMC0xMDgwLA0KQ2xvc2VkLDA3LzIwLzIwMjYgMDg6NDAgQU0sNCBocnMsMDcvMjAvMjAyNiAxMTozOCBBTSxaVUxVIDAxLDEtNTA5dGgsQkNUIEFJUiBORVQsVGVhbCAzL0JsYWNrIFdpZG93LEs0LEs0LDUwMC03MDAsU1lOLTI2LTA5LTEwODEsIlNGQyBTWU5USCwgSlVMSUVUIixKSjEwMTAsMiw3Miw1NTUtMDEwLTEwODEsDQpDbG9zZWQsMDcvMjYvMjAyNiAxMDoxMCBBTSwxIGhycywwNy8yNi8yMDI2IDAxOjUxIFBNLEJBTlNIRUUgMSwyLTUwOCBCIENPLEJDVCBBSVIgTkVULFNLWUxPUkQsQUw2LCJBTDQtOSwgQU0xLTYsIEFHMS0zIiwxNTAwLTI0MDAsTi9BLCJTUEMgU1lOVEgsIEdPTEYiLEdHMTAwNywzLDE5Miw1NTUtMDEwLTEwODIsDQpDbG9zZWQsMDcvMzAvMjAyNiAwOToyMCBBTSwxIGhycywwNy8zMC8yMDI2IDAxOjE1IFBNLEVBR0xFIDIwQiw1MDl0aCBSZWNvbixPUFMgR1JQIE5FVCxHaG9zdCBYLEFMNiwiQUw2LzksIEFHMy82LzksIEFNNC83LCBBSDEvNC83IixTRkMtNzAwLFNZTi0yNi0wOS0xMDgzLCJDUEwgU1lOVEgsIEVDSE8iLEVFMTAwNSwzLDIwNCw1NTUtMDEwLTEwODMsDQpDbG9zZWQsMDcvMTAvMjAyNiAwMzozMCBQTSw2IGhycywwNy8xMC8yMDI2IDA2OjIyIFBNLFpVTFUgMDEsMS0zMjUsQkNUIEFJUiBORVQsQXJjaGVyLEo1LCJKNC02LCBJNiIsMzAwLTYwMCxOL0EsIlNQQyBTWU5USCwgTElNQSIsTEwxMDEyLDMsMTExLDU1NS0wMTAtMTA4NCwNCkNsb3NlZCwwNy8xNC8yMDI2IDA2OjE1IFBNLDYgaHJzLDA3LzE0LzIwMjYgMDk6MTMgUE0sU1BFQ1RSRSA3LFNPRkQsT1BGT1IgVEFDLEMxMDAsQUg5LCJBSTQtOSwgQUggNi05IiwxNTAwLFNZTi0yNi0wOS0xMDg1LCJTU0cgU1lOVEgsIENIQVJMSUUiLENDMTAwMywyLDExMCw1NTUtMDEwLTEwODUsDQpDbG9zZWQsMDcvMzEvMjAyNiAxMToxMCBBTSwyIGhycywwNy8zMS8yMDI2IDA0OjAzIFBNLFpVTFUgMDEsMi01MDgsWlVMVSBBSVIsVGVhbCAzL0JsYWNrIFdpZG93LEk1LEk1LDIwMCxOL0EsIlNQQyBTWU5USCwgTElNQSIsTEwxMDEyLDUsMjEwLDU1NS0wMTAtMTA4NiwNCkNsb3NlZCwwNy8xOC8yMDI2IDA4OjE1IEFNLDIgaHJzLDA3LzE4LzIwMjYgMTA6MzcgQU0sSEFXSyAyMSwxLTMyNSBTQ09VVCxPUFMgR1JQIE5FVCxSUS0yOEIsTjUsIk40LTksIEgxLTMiLDgwMC0xMjAwLFNZTi0yNi0wOS0xMDg3LCJTU0cgU1lOVEgsIENIQVJMSUUiLENDMTAwMywyLDY2LDU1NS0wMTAtMTA4NyxWZXJpZnkgYWlyc3BhY2UgY29vcmRpbmF0aW9uIGFyb3VuZCAxMDAwIGZ0IE1FREVWQUMgY29ycmlkb3IuDQpDbG9zZWQsMDcvMjUvMjAyNiAwNjo1MCBBTSwxIGhycywwNy8yNS8yMDI2IDA4OjE3IEFNLERSQVVHUiAyLE1GUkMsT1BGT1IgVEFDLFRlYWwgMy9CbGFjayBXaWRvdyxJNSxJNSw0MDAtNjUwLFNZTi0yNi0wOS0xMDg4LCJDUEwgU1lOVEgsIEVDSE8iLEVFMTAwNSwzLDYwLDU1NS0wMTAtMTA4OCwNCkNsb3NlZCwwNy8xNS8yMDI2IDA5OjIwIFBNLDQgaHJzLDA3LzE2LzIwMjYgMDM6MjIgQU0sU1BFQ1RSRSA3LDEtMzI1IFNDT1VUUyxBVk4gVEFDIDEsU0tZTE9SRCxBTDcsIkFHMS8yLzQvNS83LzgsIEFQOCwgQVA5LCBBTDEsIEFMNCwgQUw3LCBBUTciLDE4MDAsU1lOLTI2LTA5LTEwODksIlNTRyBTWU5USCwgQ0hBUkxJRSIsQ0MxMDAzLDMsMjU1LDU1NS0wMTAtMTA4OSwNCg==", BinaryEncoding.Base64),
		        [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]
		    ),
		    Promoted = Table.PromoteHeaders(RawCsv, [PromoteAllScalars=true]),
		    Normalized = fn_NormalizeRotationList(Promoted, "26-09")
		in
		    Normalized
	lineageTag: 440aa90d-d395-58ca-b30a-f9eb5dd7c53c

	annotation PBI_NavigationStepName = Navigation

	annotation PBI_ResultType = Table

/// Embedded unclassified synthetic data for Rotation 26-10 (works offline immediately; remove once live lists/CSVs are added).
expression SRC_Demo_26_10 =
		let
		    RawCsv = Csv.Document(
		        Binary.FromText("TVNOIFN0YXR1cyxSZXBvcnQgVGltZSxFU1QgTVNOIER1cmF0aW9uLE1pc3Npb24gQ2xvc2VkLE9DL1QgQ2FsbHNpZ24sQ08gLSBCTixNb25pdG9yaW5nIE5ldCxBaXJjcmFmdCBUeXBlLExhdW5jaCBLZXlwYWQsTVNOIEtleXBhZCxNU04gQWx0aXR1ZGUsVUFTIFRyYWNrZXIgIywiU00gUmFuaywgTmFtZSIsU00gQmF0dGxlIFJvc3RlcixUb3RhbCBGbGlnaHRzLFRvdGFsIGZsaWdodCBtaW51dGVzLEVtZXJnZW5jeSBDb250YWN0IE51bWJlcixOb3Rlcw0KQWN0aXZlLDA5LzAzLzIwMjYgMDU6MTAgUE0sMSBocnMsLEJBTlNIRUUgMSxNRlJDLE9QUyBHUlAgTkVULEZQViAxMCxBTDcsQUw3LFNGQy01MDAsU1lOLTI2LTEwLTEwMDAsIlNQQyBTWU5USCwgTElNQSIsTEwxMDEyLDEsMTIsNTU1LTAxMC0xMDAwLA0KQWN0aXZlLDA4LzIyLzIwMjYgMDk6NTAgQU0sMSBocnMsLFNQRUNUUkUgNyxTT0ZELE9QUyBHUlAgTkVULEMxMDAsQUQzLCJBRDEtNiwgQUMzIiwzMDAtNjAwLFNZTi0yNi0xMC0xMDAxLCJTUEMgU1lOVEgsIEdPTEYiLEdHMTAwNywyLDc2LDU1NS0wMTAtMTAwMSwNCkFjdGl2ZSwwOC8yMS8yMDI2IDA4OjE1IEFNLDIgaHJzLCxCQU5TSEVFIDEsMTMyNSBTQ1QsWlVMVSBBSVIsUlEtMjhCLFE3LCJRNC83LCBQNi85IiwxMzAwLTE4MDAsU1lOLTI2LTEwLTEwMDIsIlNQQyBTWU5USCwgQlJBVk8iLEJCMTAwMiwzLDE1OSw1NTUtMDEwLTEwMDIsDQpBY3RpdmUsMDgvMjgvMjAyNiAwOToxMCBBTSwxIGhycywsSEFXSyAyMSwyLTUwOHRoLE9QRk9SIFRBQyxHaG9zdCBYLEFMNywiQUwxLTksIEFLMS05LCBBRzEtOSIsOTAwLTEyMDAsTi9BLCJTRkMgU1lOVEgsIEpVTElFVCIsSkoxMDEwLDEsNTgsNTU1LTAxMC0xMDAzLFZlcmlmeSBhaXJzcGFjZSBjb29yZGluYXRpb24gYXJvdW5kIDEwMDAgZnQgTUVERVZBQyBjb3JyaWRvci4NCkNsb3NlZCwwOC8zMS8yMDI2IDA4OjEwIEFNLDEgaHJzLDA4LzMxLzIwMjYgMTA6MzUgQU0sRkFMQ09OIDA3LDItNTA4LFpVTFUgQUlSLEFyY2hlcixBTDYsIkFMNi85LCBBRzMvNi85LCBBTTQvNywgQUgxLzQvNyIsU0ZDLTcwMCxTWU4tMjYtMTAtMTAwNCwiU1NHIFNZTlRILCBDSEFSTElFIixDQzEwMDMsMiwxMTYsNTU1LTAxMC0xMDA0LA0KUGVuZGluZywwOC8zMS8yMDI2IDA5OjQwIEFNLDMgaHJzLCxFQUdMRSAyMEIsMi01MDh0aCxPUEZPUiBUQUMsR2hvc3QgWCxCMiwiQjEtNiwgQTMvNiIsMTUwMC0yNDAwLFNZTi0yNi0xMC0xMDA1LCJTUEMgU1lOVEgsIEdPTEYiLEdHMTAwNywsLDU1NS0wMTAtMTAwNSwNCkNsb3NlZCwwOC8yNy8yMDI2IDA2OjEwIFBNLDQgaHJzLDA4LzI3LzIwMjYgMDc6MTAgUE0sRUFHTEUgMjBCLDEtNTA5dGggT1BGT1IsT1BTIEdSUCBORVQsREpJIE1BVklLLEM1LCJDMS0zLCBJNy05IiwxNTAtNDAwLFNZTi0yNi0xMC0xMDA2LCJDUEwgU1lOVEgsIEVDSE8iLEVFMTAwNSwwLDAsNTU1LTAxMC0xMDA2LFdlYXRoZXIgc2NydWIgLSB6ZXJvIGZsaWdodHMgbGF1bmNoZWQuDQpDbG9zZWQsMDgvMjMvMjAyNiAwOTozMCBBTSwyIGhycywwOC8yMy8yMDI2IDEyOjI2IFBNLFZJS0lORyAxNCxBLzEtNTA5dGgsWlVMVSBBSVIsSE9STkVULEU0LEU0LDE1MC00MDAsU1lOLTI2LTEwLTEwMDcsIlNGQyBTWU5USCwgREVMVEEiLEREMTAwNCwzLDY2LDU1NS0wMTAtMTAwNywNCkNsb3NlZCwwOC8xNC8yMDI2IDA1OjIwIFBNLDQgaHJzLDA4LzE0LzIwMjYgMDg6MzggUE0sUkFWRU4gMDQsQi8xLTIzLE9QUyBHUlAgTkVULFJRLTI4QixBTDcsIkFHMS8yLzQvNS83LzgsIEFQOCwgQVA5LCBBTDEsIEFMNCwgQUw3LCBBUTciLDMwMC02MDAsU1lOLTI2LTEwLTEwMDgsIlNGQyBTWU5USCwgREVMVEEiLEREMTAwNCw0LDEwOCw1NTUtMDEwLTEwMDgsDQpDbG9zZWQsMDkvMDIvMjAyNiAwODoyMCBQTSwzIGhycywwOS8wMy8yMDI2IDEyOjExIEFNLEVBR0xFIDI4LDEtMzI1IFNDVCxaVUxVIEFJUixBcmNoZXIsQUw3LCJBRzEvMi80LzUvNy84LCBBUDgsIEFQOSwgQUwxLCBBTDQsIEFMNywgQVE3IiwxMzAwLTE4MDAsU1lOLTI2LTEwLTEwMDksIlNQQyBTWU5USCwgQlJBVk8iLEJCMTAwMiwzLDEyOSw1NTUtMDEwLTEwMDksDQpDbG9zZWQsMDkvMDUvMjAyNiAwNjoxMCBBTSwyIGhycywwOS8wNS8yMDI2IDEwOjM5IEFNLFNQRUNUUkUgNyxTT0ZELE9QUyBHUlAgTkVULEdob3N0IFgsQUYyLCJBRjEtNiwgQUs3LTkiLDEzMDAtMjAwMCxOL0EsIlNTRyBTWU5USCwgQ0hBUkxJRSIsQ0MxMDAzLDMsMTY4LDU1NS0wMTAtMTAxMCwNCkNsb3NlZCwwOC8yOS8yMDI2IDA2OjAwIEFNLDQgaHJzLDA4LzI5LzIwMjYgMDc6NDAgQU0sRFJBVUdSIDIsTUZSQyxPUFMgR1JQIE5FVCxGUFYgNSxONSxONSwxNTAtNDAwLFNZTi0yNi0xMC0xMDExLCJTU0cgU1lOVEgsIEhPVEVMIixISDEwMDgsMiwzOCw1NTUtMDEwLTEwMTEsDQpDbG9zZWQsMDgvMjQvMjAyNiAxMDoyMCBBTSw0IGhycywwOC8yNC8yMDI2IDEyOjEwIFBNLEZBTENPTiAwNywxMzI1IFNDVCxPUEZPUiBUQUMsVGVhbCAzL0JsYWNrIFdpZG93LEFIOSxBSDksMTUwLTQwMCxOL0EsIlNTRyBTWU5USCwgQ0hBUkxJRSIsQ0MxMDAzLDEsMzgsNTU1LTAxMC0xMDEyLA0KQ2xvc2VkLDA5LzA0LzIwMjYgMTI6MTUgUE0sNCBocnMsMDkvMDQvMjAyNiAwNDoyOCBQTSxFQUdMRSAyMEIsMkYgVUFTIFNlY3Rpb24sQkNUIEFJUiBORVQsUlEtMjhCLEM1LCJDNC02LCBENC81IiwxMzAwLTE4MDAsU1lOLTI2LTEwLTEwMTMsIlNGQyBTWU5USCwgSlVMSUVUIixKSjEwMTAsNCwyMzIsNTU1LTAxMC0xMDEzLA0KQ2xvc2VkLDA4LzE3LzIwMjYgMDY6NTAgUE0sMyBocnMsMDgvMTcvMjAyNiAwOTowMSBQTSxaVUxVIDAyLDEtMzI1IFNDT1VULEFWTiBUQUMgMSxSUS0yOEIsQUw2LCJBTDYvOSwgQU00LzciLDUwMCxOL0EsIlNHVCBTWU5USCwgRk9YVFJPVCIsRkYxMDA2LDEsMzAsNTU1LTAxMC0xMDE0LA0KQ2xvc2VkLDA4LzE2LzIwMjYgMDU6MzAgQU0sNiBocnMsMDgvMTYvMjAyNiAwNzoyMSBBTSxXUkFJVEggMiwxLTMyNSBTQ1QsT1BGT1IgVEFDLEdob3N0IFgsTzUsIk80LzUvNy84LCBQNC83LCBJMS8yIiwxMzAwLTIwMDAsU1lOLTI2LTEwLTEwMTUsIkNXMiBTWU5USCwgSU5ESUEiLElJMTAwOSwxLDY4LDU1NS0wMTAtMTAxNSwNCkNsb3NlZCwwOS8wNS8yMDI2IDAyOjUwIFBNLDEgaHJzLDA5LzA1LzIwMjYgMDY6MjIgUE0sVklLSU5HIDExLDUwOXRoIFJlY29uLE9QUyBHUlAgTkVULFRTVE9STSxENSwiRDQtOSwgRTQvNyIsMTMwMC0yMDAwLFNZTi0yNi0xMC0xMDE2LCJTRkMgU1lOVEgsIERFTFRBIixERDEwMDQsMywxMjAsNTU1LTAxMC0xMDE2LA0KQ2xvc2VkLDA4LzE3LzIwMjYgMDE6MzAgUE0sMSBocnMsMDgvMTcvMjAyNiAwNzowNCBQTSxFQUdMRSAyOCxBLzEtNTA5dGgsT1BTIEdSUCBORVQsVGVhbCAzL0JsYWNrIFdpZG93LEFEMywiQUQxLTYsIEFDMyIsNDAwLTY1MCxTWU4tMjYtMTAtMTAxNywiU0ZDIFNZTlRILCBERUxUQSIsREQxMDA0LDUsMjI1LDU1NS0wMTAtMTAxNywNCkNsb3NlZCwwOC8yOS8yMDI2IDA5OjIwIFBNLDMgaHJzLDA4LzMwLzIwMjYgMTI6MDAgQU0sRUFHTEUgMjgsMS0zMjUgU0NULFpVTFUgQUlSLFRlYWwgMy9CbGFjayBXaWRvdyxJNSxJNSwyMDAsU1lOLTI2LTEwLTEwMTgsIlNHVCBTWU5USCwgS0lMTyIsS0sxMDExLDIsNjgsNTU1LTAxMC0xMDE4LA0KQ2xvc2VkLDA4LzI2LzIwMjYgMDY6MTAgUE0sNiBocnMsMDgvMjYvMjAyNiAwNzoyMCBQTSxWSUtJTkcgMTEsQi8xLTUwOSxaVUxVIEFJUixUZWFsIDMvQmxhY2sgV2lkb3csTjUsIk40LTYsIE02IiwxNTAtNDAwLFNZTi0yNi0xMC0xMDE5LCJTR1QgU1lOVEgsIEFMUEhBIixBQTEwMDEsMiw0MCw1NTUtMDEwLTEwMTksDQpDbG9zZWQsMDgvMjYvMjAyNiAxMTo0MCBBTSwzIGhycywwOC8yNi8yMDI2IDA0OjQ3IFBNLFpVTFUgMDIsQi8xLTUwOSxPUEZPUiBUQUMsVFNUT1JNLE81LCJPMS05LCBJMS0zIiwxNTAwLTI0MDAsU1lOLTI2LTEwLTEwMjAsIlNQQyBTWU5USCwgR09MRiIsR0cxMDA3LDMsMjA3LDU1NS0wMTAtMTAyMCwNCkNsb3NlZCwwOC8zMS8yMDI2IDAxOjQwIFBNLDMgaHJzLDA4LzMxLzIwMjYgMDQ6NDAgUE0sV1JBSVRIIDIsQS8xLTUwOXRoLE9QUyBHUlAgTkVULEdob3N0IFgsUTcsIlE0LTksIFI0LzciLDE1MDAtMjQwMCxTWU4tMjYtMTAtMTAyMSwiU1BDIFNZTlRILCBMSU1BIixMTDEwMTIsMywxNTMsNTU1LTAxMC0xMDIxLA0KQ2xvc2VkLDA5LzA1LzIwMjYgMTE6NDUgQU0sMSBocnMsMDkvMDUvMjAyNiAwMjo1OSBQTSxaVUxVIDAxLDEtMzI1IFNDVCxPUFMgR1JQIE5FVCxUZWFsIDMvQmxhY2sgV2lkb3csQVA5LEFQOSw1MDAtNzAwLE4vQSwiU1NHIFNZTlRILCBDSEFSTElFIixDQzEwMDMsMywxMzIsNTU1LTAxMC0xMDIyLA0KQ2xvc2VkLDA4LzI1LzIwMjYgMDk6MDAgUE0sMyBocnMsMDgvMjUvMjAyNiAxMDo1NiBQTSxEUkFVR1IgMSxCLzEtNTA5LE9QUyBHUlAgTkVULEZQViA3LEs0LEs0LDgwMC0xMTAwLFNZTi0yNi0xMC0xMDIzLCJTRkMgU1lOVEgsIERFTFRBIixERDEwMDQsNSw5NSw1NTUtMDEwLTEwMjMsVmVyaWZ5IGFpcnNwYWNlIGNvb3JkaW5hdGlvbiBhcm91bmQgMTAwMCBmdCBNRURFVkFDIGNvcnJpZG9yLg0KQ2xvc2VkLDA4LzI5LzIwMjYgMTA6MzAgQU0sNiBocnMsMDgvMjkvMjAyNiAwMzowNyBQTSxaVUxVIDAyLDEtMzI1IFNDT1VUUyxCQ1QgQUlSIE5FVCxUZWFsIDMvQmxhY2sgV2lkb3csTTgsTTgsMTUwLTQwMCxTWU4tMjYtMTAtMTAyNCwiU0ZDIFNZTlRILCBKVUxJRVQiLEpKMTAxMCw1LDE3MCw1NTUtMDEwLTEwMjQsDQpDbG9zZWQsMDgvMzAvMjAyNiAwNzo0NSBBTSwxIGhycywwOC8zMC8yMDI2IDEyOjU0IFBNLFZJS0lORyAxMSxBLzEtNTA5dGgsT1BTIEdSUCBORVQsREpJIE1BVklLLE41LE41LDUwMC03MDAsTi9BLCJTRkMgU1lOVEgsIERFTFRBIixERDEwMDQsNiwyMDQsNTU1LTAxMC0xMDI1LA0KQ2xvc2VkLDA5LzAzLzIwMjYgMDI6NDUgUE0sMSBocnMsMDkvMDMvMjAyNiAwNDo1NCBQTSxSQVZFTiAwNCwyRiBVQVMgU2VjdGlvbixCQ1QgQUlSIE5FVCxTS1lMT1JELEFMNywiQUwxLTksIEFLMS05LCBBRzEtOSIsMTgwMCxTWU4tMjYtMTAtMTAyNiwiU0ZDIFNZTlRILCBERUxUQSIsREQxMDA0LDEsNDMsNTU1LTAxMC0xMDI2LA0KQ2xvc2VkLDA5LzAxLzIwMjYgMDc6NDUgUE0sMSBocnMsMDkvMDEvMjAyNiAxMToyNyBQTSxEUkFVR1IgMSwxLTMyNSBTQ09VVCxBVk4gVEFDIDEsU0tZTE9SRCxBRDMsIkFINi85LCBBSTQtOSwgQUQxLTYsIEFDMyIsMTUwMC0yNDAwLFNZTi0yNi0xMC0xMDI3LCJDVzIgU1lOVEgsIElORElBIixJSTEwMDksMiwxMjYsNTU1LTAxMC0xMDI3LA0KQ2xvc2VkLDA4LzMxLzIwMjYgMDc6MDAgQU0sMSBocnMsMDgvMzEvMjAyNiAxMjowNiBQTSxWSUtJTkcgMTEsNTA5dGggUmVjb24sT1BGT1IgVEFDLEdob3N0IFgsQUw2LCJBTDYvOSwgQUczLzYvOSwgQU00LzcsIEFIMS80LzciLDEzMDAtMjAwMCxTWU4tMjYtMTAtMTAyOCwiU0dUIFNZTlRILCBLSUxPIixLSzEwMTEsMywyMzEsNTU1LTAxMC0xMDI4LA0KQ2xvc2VkLDA4LzIxLzIwMjYgMDc6MzAgQU0sNiBocnMsMDgvMjEvMjAyNiAwOToxMCBBTSxGQUxDT04gMDcsMi01MDggQiBDTyxBVk4gVEFDIDEsVGVhbCAzL0JsYWNrIFdpZG93LEFGMixBRjIsNDAwLTY1MCxTWU4tMjYtMTAtMTAyOSwiU1BDIFNZTlRILCBHT0xGIixHRzEwMDcsMyw3Miw1NTUtMDEwLTEwMjksDQpDbG9zZWQsMDgvMTQvMjAyNiAwMjowMCBQTSw0IGhycywwOC8xNC8yMDI2IDA2OjQ2IFBNLEJBTlNIRUUgMSwxLTUwOXRoLEJDVCBBSVIgTkVULFRlYWwgMy9CbGFjayBXaWRvdyxBTDcsIkFMMSwgQUw0LCBBTDcsIEFHMS8yIiwzMDAsU1lOLTI2LTEwLTEwMzAsIlNQQyBTWU5USCwgQlJBVk8iLEJCMTAwMiw1LDE4NSw1NTUtMDEwLTEwMzAsDQpDbG9zZWQsMDgvMTYvMjAyNiAwNTowMCBBTSwyIGhycywwOC8xNi8yMDI2IDA3OjMwIEFNLEZBTENPTiAwNyxNRlJDLEJDVCBBSVIgTkVULEMxMDAsSTUsSTQtNiwxMzAwLTE4MDAsU1lOLTI2LTEwLTEwMzEsIkNQTCBTWU5USCwgRUNITyIsRUUxMDA1LDEsNDksNTU1LTAxMC0xMDMxLA0KQ2xvc2VkLDA4LzE4LzIwMjYgMDY6MTUgQU0sNCBocnMsMDgvMTgvMjAyNiAwODozNyBBTSxIQVdLIDIxLDItNTA4dGgsWlVMVSBBSVIsVGVhbCAzL0JsYWNrIFdpZG93LE04LCJNNy05LCBHMS0zIixTRkMtNTAwLFNZTi0yNi0xMC0xMDMyLCJDUEwgU1lOVEgsIEVDSE8iLEVFMTAwNSwyLDY4LDU1NS0wMTAtMTAzMiwNCkNsb3NlZCwwOC8xNS8yMDI2IDEyOjE1IFBNLDEgaHJzLDA4LzE1LzIwMjYgMDI6NTggUE0sV1JBSVRIIDIsMS0zMjYgSEhDUyxPUFMgR1JQIE5FVCxDMTAwLEFMNywiQUcxLzIvNC81LzcvOCwgQVA4LCBBUDksIEFMMSwgQUw0LCBBTDcsIEFRNyIsU0ZDLTcwMCxTWU4tMjYtMTAtMTAzMywiU1NHIFNZTlRILCBIT1RFTCIsSEgxMDA4LDEsNTUsNTU1LTAxMC0xMDMzLA0KQ2xvc2VkLDA4LzIyLzIwMjYgMDY6NDAgQU0sMSBocnMsMDgvMjIvMjAyNiAwOTo1MiBBTSxaVUxVIDAxLEEvMi0zMjUsT1BTIEdSUCBORVQsU0tZTE9SRCxONSwiTjQtOSwgSDEtMyIsU0ZDLTcwMCxTWU4tMjYtMTAtMTAzNCwiQ1cyIFNZTlRILCBJTkRJQSIsSUkxMDA5LDEsODUsNTU1LTAxMC0xMDM0LA0KQ2xvc2VkLDA4LzI5LzIwMjYgMDU6MDAgUE0sNCBocnMsMDgvMjkvMjAyNiAwODoxOCBQTSxFQUdMRSAyOCwxMzI1IFNDVCxPUEZPUiBUQUMsVGVhbCAzL0JsYWNrIFdpZG93LEFMNywiQUwxLCBBTDQsIEFMNywgQUcxLzIiLDIwMCxTWU4tMjYtMTAtMTAzNSwiU0ZDIFNZTlRILCBKVUxJRVQiLEpKMTAxMCwyLDkwLDU1NS0wMTAtMTAzNSwNCkNsb3NlZCwwOC8yNS8yMDI2IDA2OjEwIEFNLDEgaHJzLDA4LzI1LzIwMjYgMTA6MTEgQU0sQ09CUkEgMDUsMS0zMjUsQVZOIFRBQyAxLFRlYWwgMy9CbGFjayBXaWRvdyxLNCxLNCw0MDAtNjUwLFNZTi0yNi0xMC0xMDM2LCJDUEwgU1lOVEgsIEVDSE8iLEVFMTAwNSw0LDE1Miw1NTUtMDEwLTEwMzYsDQpDbG9zZWQsMDkvMDIvMjAyNiAwNTozMCBQTSw0IGhycywwOS8wMi8yMDI2IDEwOjIxIFBNLFpVTFUgMDIsMS0zMjYgSEhDUyxPUEZPUiBUQUMsR2hvc3QgWCxBRjIsIkFGMS02LCBBSzctOSIsU0ZDLTcwMCxTWU4tMjYtMTAtMTAzNywiU1BDIFNZTlRILCBCUkFWTyIsQkIxMDAyLDQsMjMyLDU1NS0wMTAtMTAzNywNCkNsb3NlZCwwOC8yMC8yMDI2IDA4OjMwIEFNLDIgaHJzLDA4LzIwLzIwMjYgMTA6MzIgQU0sVklLSU5HIDExLEIvMS01MDksQkNUIEFJUiBORVQsRlBWIDEwLEo1LCJKNC02LCBJNiIsMjAwLE4vQSwiU1NHIFNZTlRILCBIT1RFTCIsSEgxMDA4LDcsODQsNTU1LTAxMC0xMDM4LA0KQ2xvc2VkLDA4LzI4LzIwMjYgMDM6MzAgUE0sNCBocnMsMDgvMjgvMjAyNiAwNTozNiBQTSxWSUtJTkcgMTEsMS0zMjUgU0NULFpVTFUgQUlSLEJ1bWJlbGJlZSxNOCwiTTctOSwgRzEtMyIsMjAwLFNZTi0yNi0xMC0xMDM5LCJTR1QgU1lOVEgsIEZPWFRST1QiLEZGMTAwNiwyLDUwLDU1NS0wMTAtMTAzOSwNCkNsb3NlZCwwOC8zMS8yMDI2IDA3OjUwIFBNLDEgaHJzLDA4LzMxLzIwMjYgMDk6NDcgUE0sV1JBSVRIIDIsNTA5dGggUmVjb24sQVZOIFRBQyAxLERKSSBNQVZJSyxDNSxDNSwyMDAsU1lOLTI2LTEwLTEwNDAsIkNXMiBTWU5USCwgSU5ESUEiLElJMTAwOSwyLDUwLDU1NS0wMTAtMTA0MCwNCkNsb3NlZCwwOC8zMC8yMDI2IDExOjQwIEFNLDIgaHJzLDA4LzMwLzIwMjYgMDI6MjUgUE0sRFJBVUdSIDEsMS0zMjUgU0NULFpVTFUgQUlSLEZQViAxMCxBSTgsIkFJNC81LzYvNy84LzksIEFEMS8yLzMvNC81IiwyMDAsTi9BLCJDVzIgU1lOVEgsIElORElBIixJSTEwMDksNyw2Myw1NTUtMDEwLTEwNDEsDQpDbG9zZWQsMDgvMTgvMjAyNiAwNTo0MCBBTSwzIGhycywwOC8xOC8yMDI2IDA4OjE5IEFNLFJBVkVOIDA0LDEzMjUgU0NULEJDVCBBSVIgTkVULEJ1bWJsZWJlZSxBTDYsIkFMNi85LCBBTTQvNyIsU0ZDLTUwMCxTWU4tMjYtMTAtMTA0MiwiQ1cyIFNZTlRILCBJTkRJQSIsSUkxMDA5LDIsNDQsNTU1LTAxMC0xMDQyLA0KQ2xvc2VkLDA4LzE1LzIwMjYgMDU6NDUgUE0sNiBocnMsMDgvMTUvMjAyNiAwODowOCBQTSxGQUxDT04gMDcsMS01MDl0aCBPUEZPUixBVk4gVEFDIDEsSEVMSU9TLEg1LCJINC02LCBHNiIsMTQwMC0yMjAwLFNZTi0yNi0xMC0xMDQzLCJTRkMgU1lOVEgsIERFTFRBIixERDEwMDQsMiwxMTgsNTU1LTAxMC0xMDQzLA0KQ2xvc2VkLDA5LzAyLzIwMjYgMDc6NTAgQU0sMyBocnMsMDkvMDIvMjAyNiAxMTowOCBBTSxXUkFJVEggMiwxLTUwOXRoIE9QRk9SLFpVTFUgQUlSLERKSSBNQVZJSyxCMixCMiwzMDAsU1lOLTI2LTEwLTEwNDQsIlNHVCBTWU5USCwgS0lMTyIsS0sxMDExLDUsMTUwLDU1NS0wMTAtMTA0NCwNCkNsb3NlZCwwOS8wMi8yMDI2IDA0OjQwIFBNLDIgaHJzLDA5LzAyLzIwMjYgMDc6MzIgUE0sRFJBVUdSIDEsMS0zMjUgU0NPVVRTLE9QRk9SIFRBQyxUZWFsIDMvQmxhY2sgV2lkb3csQUw2LEFMNiwxNTAtNDAwLFNZTi0yNi0xMC0xMDQ1LCJTRkMgU1lOVEgsIERFTFRBIixERDEwMDQsNCwxNTIsNTU1LTAxMC0xMDQ1LA0KQ2xvc2VkLDA5LzA1LzIwMjYgMDY6MjAgQU0sMSBocnMsMDkvMDUvMjAyNiAwODoyMyBBTSxTUEVDVFJFIDcsMi01MDgsQVZOIFRBQyAxLFRlYWwgMy9CbGFjayBXaWRvdyxQNCwiUDQsIFA1IiwyMDAsU1lOLTI2LTEwLTEwNDYsIlNHVCBTWU5USCwgQUxQSEEiLEFBMTAwMSwyLDU4LDU1NS0wMTAtMTA0NiwNCkNsb3NlZCwwOS8wNS8yMDI2IDAxOjEwIFBNLDIgaHJzLDA5LzA1LzIwMjYgMDM6MzUgUE0sRFJBVUdSIDEsMS01MDl0aCxBVk4gVEFDIDEsVFNUT1JNLEFMNywiQUwxLTksIEFLMS05LCBBRzEtOSIsMTMwMC0yMDAwLFNZTi0yNi0xMC0xMDQ3LCJTUEMgU1lOVEgsIEdPTEYiLEdHMTAwNywyLDExNCw1NTUtMDEwLTEwNDcsDQpDbG9zZWQsMDgvMjQvMjAyNiAxMjozMCBQTSw2IGhycywwOC8yNC8yMDI2IDAzOjEwIFBNLFZJS0lORyAxNCxCLzEtNTA5LEJDVCBBSVIgTkVULERKSSBNQVZJSyxBRDMsIkFEMS02LCBBQzMiLDQwMC02NTAsU1lOLTI2LTEwLTEwNDgsIlNQQyBTWU5USCwgQlJBVk8iLEJCMTAwMiwzLDQyLDU1NS0wMTAtMTA0OCwNCkNsb3NlZCwwOC8xOS8yMDI2IDA3OjQwIEFNLDQgaHJzLDA4LzE5LzIwMjYgMTE6MDQgQU0sVklLSU5HIDExLDE4IEVPRCxCQ1QgQUlSIE5FVCxDMTAwLEFMNiwiQUw2LzksIEFNNC83IiwxMzAwLTE4MDAsU1lOLTI2LTEwLTEwNDksIlNHVCBTWU5USCwgRk9YVFJPVCIsRkYxMDA2LDMsMTUwLDU1NS0wMTAtMTA0OSwNCkNsb3NlZCwwOS8wMi8yMDI2IDA2OjIwIFBNLDMgaHJzLDA5LzAyLzIwMjYgMDk6MzcgUE0sU1BFQ1RSRSA3LFNGLE9QUyBHUlAgTkVULEZQViA1LEFMNyxBTDcsMTUwLTQwMCxTWU4tMjYtMTAtMTA1MCwiQ1cyIFNZTlRILCBJTkRJQSIsSUkxMDA5LDgsMTIwLDU1NS0wMTAtMTA1MCwNCkNsb3NlZCwwOS8wMi8yMDI2IDEyOjE1IFBNLDIgaHJzLDA5LzAyLzIwMjYgMDI6MDkgUE0sQ09CUkEgMDUsMS01MDl0aCBPUEZPUixCQ1QgQUlSIE5FVCxESkkgTUFWSUssQUYyLEFGMiwzMDAsU1lOLTI2LTEwLTEwNTEsIlNQQyBTWU5USCwgR09MRiIsR0cxMDA3LDMsODEsNTU1LTAxMC0xMDUxLA0KQ2xvc2VkLDA5LzAzLzIwMjYgMDM6NDUgUE0sMyBocnMsMDkvMDMvMjAyNiAwOToxNiBQTSxFQUdMRSAyMEIsQi8xLTUwOSxBVk4gVEFDIDEsR2hvc3QgWCxHNiwiRzEtOSwgTTctOSIsU0ZDLTcwMCxOL0EsIlNQQyBTWU5USCwgTElNQSIsTEwxMDEyLDQsMjI0LDU1NS0wMTAtMTA1MiwNCkNsb3NlZCwwOC8xMS8yMDI2IDEwOjQwIFBNLDQgaHJzLDA4LzEyLzIwMjYgMDE6MTQgQU0sRFJBVUdSIDEsMTMyNSBTQ1QsQVZOIFRBQyAxLFRlYWwgMy9CbGFjayBXaWRvdyxINSwiSDQtNiwgRzYiLDMwMCxTWU4tMjYtMTAtMTA1MywiU0dUIFNZTlRILCBBTFBIQSIsQUExMDAxLDIsNDAsNTU1LTAxMC0xMDUzLA0KQ2xvc2VkLDA5LzA0LzIwMjYgMDU6MTAgQU0sNCBocnMsMDkvMDQvMjAyNiAwOTowOCBBTSxSQVZFTiAwNCwxLTUwOXRoLE9QUyBHUlAgTkVULEdob3N0IFgsQUw3LCJBTDEtOSwgQUsxLTksIEFHMS05IixTRkMtNzAwLE4vQSwiU1BDIFNZTlRILCBHT0xGIixHRzEwMDcsMiwxNTgsNTU1LTAxMC0xMDU0LA0KQ2xvc2VkLDA4LzE5LzIwMjYgMDg6MjAgQU0sNiBocnMsMDgvMTkvMjAyNiAxMjowMSBQTSxSQVZFTiAwNCwxLTMyNiBISENTLE9QUyBHUlAgTkVULFNLWUxPUkQsRTQsIkU0LzUvNy84LCBENi85IiwyNjAwLTMyMDAsU1lOLTI2LTEwLTEwNTUsIlNHVCBTWU5USCwgQUxQSEEiLEFBMTAwMSwyLDEwNiw1NTUtMDEwLTEwNTUsDQpDbG9zZWQsMDgvMjIvMjAyNiAwNjoyMCBQTSwyIGhycywwOC8yMi8yMDI2IDA5OjAyIFBNLFZJS0lORyAxNCxTRixBVk4gVEFDIDEsQzEwMCxPNSwiTzEtOSwgSTEtMyIsNTAwLFNZTi0yNi0xMC0xMDU2LCJTR1QgU1lOVEgsIEtJTE8iLEtLMTAxMSwzLDEzOCw1NTUtMDEwLTEwNTYsDQpDbG9zZWQsMDgvMzAvMjAyNiAwNDoxNSBQTSwyIGhycywwOC8zMC8yMDI2IDA3OjA3IFBNLERSQVVHUiAyLEIvMS01MDksT1BGT1IgVEFDLFRTVE9STSxENSwiRDEtOSwgSjctOSwgRTEvNCIsMjAwMC0yNTAwLFNZTi0yNi0xMC0xMDU3LCJTRkMgU1lOVEgsIERFTFRBIixERDEwMDQsMiw4MCw1NTUtMDEwLTEwNTcsDQpDbG9zZWQsMDgvMjgvMjAyNiAxMDozMCBBTSwxIGhycywwOC8yOC8yMDI2IDEyOjUwIFBNLFpVTFUgMDEsMS0zMjYgSEhDUyxBVk4gVEFDIDEsUlEtMjhCLE41LCJONC02LCBNNiIsODAwLTEyMDAsU1lOLTI2LTEwLTEwNTgsIlNGQyBTWU5USCwgSlVMSUVUIixKSjEwMTAsMSw0Myw1NTUtMDEwLTEwNTgsVmVyaWZ5IGFpcnNwYWNlIGNvb3JkaW5hdGlvbiBhcm91bmQgMTAwMCBmdCBNRURFVkFDIGNvcnJpZG9yLg0KQ2xvc2VkLDA4LzI4LzIwMjYgMDE6MTAgUE0sMiBocnMsMDgvMjgvMjAyNiAwNjoxOCBQTSxDT0JSQSAwNSxTT0ZELE9QRk9SIFRBQyxTS1lMT1JELFA0LCJQMS02LCBPMy82IiwyNjAwLTMyMDAsU1lOLTI2LTEwLTEwNTksIlNHVCBTWU5USCwgRk9YVFJPVCIsRkYxMDA2LDMsMjE5LDU1NS0wMTAtMTA1OSwNCkNsb3NlZCwwOC8yMy8yMDI2IDA3OjAwIFBNLDEgaHJzLDA4LzIzLzIwMjYgMDk6MzcgUE0sVklLSU5HIDE0LEIvMS01MDksWlVMVSBBSVIsREpJIE1BVklLLEQ1LEQ1LFNGQy01MDAsU1lOLTI2LTEwLTEwNjAsIlNQQyBTWU5USCwgQlJBVk8iLEJCMTAwMiw0LDEzMiw1NTUtMDEwLTEwNjAsDQpDbG9zZWQsMDgvMjIvMjAyNiAxMDo0NSBQTSw2IGhycywwOC8yMy8yMDI2IDA0OjA1IEFNLEJBTlNIRUUgMSxBLzItMzI1LE9QUyBHUlAgTkVULEdob3N0IFgsQUg5LCJBSTQtOSwgQUUxLCBBSjQsIEFKNywgQUo1LCBBSjgsIEFEMSwgQUQyIiwxMzAwLTIwMDAsU1lOLTI2LTEwLTEwNjEsIkNXMiBTWU5USCwgSU5ESUEiLElJMTAwOSw0LDI5Niw1NTUtMDEwLTEwNjEsDQpDbG9zZWQsMDkvMDQvMjAyNiAwNjoyMCBQTSwxIGhycywwOS8wNC8yMDI2IDEwOjIzIFBNLFZJS0lORyAxMSxCLzEtNTA5LEFWTiBUQUMgMSxGUFYgMTAsQUQzLCJBRDEtNiwgQUMzIiwyMDAsU1lOLTI2LTEwLTEwNjIsIkNXMiBTWU5USCwgSU5ESUEiLElJMTAwOSw3LDE0MCw1NTUtMDEwLTEwNjIsDQpDbG9zZWQsMDgvMjgvMjAyNiAwNDo0MCBQTSw2IGhycywwOC8yOC8yMDI2IDA2OjEyIFBNLFZJS0lORyAxNCw1MDl0aCBSZWNvbixaVUxVIEFJUixGUFYgNyxINSxINSwzMDAsU1lOLTI2LTEwLTEwNjMsIkNXMiBTWU5USCwgSU5ESUEiLElJMTAwOSw0LDQwLDU1NS0wMTAtMTA2MywNCkNsb3NlZCwwOS8wMy8yMDI2IDAyOjE1IFBNLDYgaHJzLDA5LzAzLzIwMjYgMDc6NTUgUE0sRFJBVUdSIDEsMS0zMjUgU0NPVVQsT1BTIEdSUCBORVQsU0tZTE9SRCxHNiwiRzEtOSwgTTctOSIsOTAwLTEyMDAsU1lOLTI2LTEwLTEwNjQsIlNHVCBTWU5USCwgS0lMTyIsS0sxMDExLDMsMjMxLDU1NS0wMTAtMTA2NCxWZXJpZnkgYWlyc3BhY2UgY29vcmRpbmF0aW9uIGFyb3VuZCAxMDAwIGZ0IE1FREVWQUMgY29ycmlkb3IuDQpDbG9zZWQsMDgvMTkvMjAyNiAwNDo0MCBQTSwyIGhycywwOC8xOS8yMDI2IDA3OjU4IFBNLFdSQUlUSCAyLE1GUkMsT1BGT1IgVEFDLFNLWUxPUkQsSjUsIkoxLTksIEsxLzQvNyIsMjAwMC0yNTAwLFNZTi0yNi0xMC0xMDY1LCJDVzIgU1lOVEgsIElORElBIixJSTEwMDksMywxNzQsNTU1LTAxMC0xMDY1LA0KQ2xvc2VkLDA4LzI1LzIwMjYgMDY6NDUgQU0sNiBocnMsMDgvMjUvMjAyNiAxMDowOSBBTSxCQU5TSEVFIDEsQS8xLTUwOXRoLEJDVCBBSVIgTkVULFRlYWwgMy9CbGFjayBXaWRvdyxBSDksIkFJNC05LCBBSCA2LTkiLDMwMCxTWU4tMjYtMTAtMTA2NiwiQ1cyIFNZTlRILCBJTkRJQSIsSUkxMDA5LDUsMTA1LDU1NS0wMTAtMTA2NiwNCkNsb3NlZCwwOC8xOS8yMDI2IDEwOjUwIEFNLDEgaHJzLDA4LzE5LzIwMjYgMDE6NTUgUE0sSEFXSyAyMSwxLTMyNSBTQ1QsT1BTIEdSUCBORVQsU0tZTE9SRCxBUDksIkFLMS05LCBBTDEtOSwgQUcxLTksIEFNMS80LzUvNy84LCBBSDEvNC81LzcvOCIsMjAwMC0yNTAwLFNZTi0yNi0xMC0xMDY3LCJTRkMgU1lOVEgsIERFTFRBIixERDEwMDQsMywxMDUsNTU1LTAxMC0xMDY3LA0KQ2xvc2VkLDA4LzI0LzIwMjYgMTI6MzAgUE0sNiBocnMsMDgvMjQvMjAyNiAwMjozNiBQTSxWSUtJTkcgMTEsMS01MDl0aCxBVk4gVEFDIDEsREpJIE1BVklLLEQ1LEQ1LDIwMCxTWU4tMjYtMTAtMTA2OCwiU0dUIFNZTlRILCBGT1hUUk9UIixGRjEwMDYsMiw1MCw1NTUtMDEwLTEwNjgsDQpDbG9zZWQsMDgvMjIvMjAyNiAwNjo0NSBBTSw2IGhycywwOC8yMi8yMDI2IDEwOjQ1IEFNLFpVTFUgMDEsMS01MDl0aCxPUEZPUiBUQUMsREpJIE1BVklLLEFMNywiQUwxLCBBTDQsIEFMNywgQUcxLzIiLDQwMC02NTAsTi9BLCJDVzIgU1lOVEgsIElORElBIixJSTEwMDksNiwxNjgsNTU1LTAxMC0xMDY5LA0KQ2xvc2VkLDA4LzI3LzIwMjYgMDk6MzAgUE0sNCBocnMsMDgvMjcvMjAyNiAxMTo0OCBQTSxWSUtJTkcgMTEsMTMyNSBTQ1QsWlVMVSBBSVIsUlEtMjhCLEIyLCJCMi81LzgsIEMxLzQiLDUwMCxTWU4tMjYtMTAtMTA3MCwiU0dUIFNZTlRILCBBTFBIQSIsQUExMDAxLDMsODEsNTU1LTAxMC0xMDcwLA0KQ2xvc2VkLDA4LzI5LzIwMjYgMDI6MDAgUE0sNCBocnMsMDgvMjkvMjAyNiAwMjo0OSBQTSxWSUtJTkcgMTQsU09GRCxPUEZPUiBUQUMsQnVtYmVsYmVlLE04LCJNNy05LCBHMS0zIiwzMDAsU1lOLTI2LTEwLTEwNzEsIlNHVCBTWU5USCwgQUxQSEEiLEFBMTAwMSwxLDIxLDU1NS0wMTAtMTA3MSwNCkNsb3NlZCwwOS8wMy8yMDI2IDA3OjQ1IFBNLDMgaHJzLDA5LzAzLzIwMjYgMTA6MjUgUE0sVklLSU5HIDExLDE4IEVPRCxCQ1QgQUlSIE5FVCxCdW1iZWxiZWUsQUw2LCJBTDYvOSwgQU00LzciLDE1MC00MDAsU1lOLTI2LTEwLTEwNzIsIlNTRyBTWU5USCwgQ0hBUkxJRSIsQ0MxMDAzLDMsNjAsNTU1LTAxMC0xMDcyLA0KQ2xvc2VkLDA5LzAzLzIwMjYgMDg6MDAgUE0sMiBocnMsMDkvMDMvMjAyNiAxMTowNCBQTSxDT0JSQSAwNSwyLTUwOCBCIENPLE9QUyBHUlAgTkVULEZQViAxMCxBSTgsIkFJNC81LzYvNy84LzksIEFEMS8yLzMvNC81IiwxNTAtNDAwLFNZTi0yNi0xMC0xMDczLCJTUEMgU1lOVEgsIExJTUEiLExMMTAxMiw1LDgwLDU1NS0wMTAtMTA3MywNCkNsb3NlZCwwOC8yMS8yMDI2IDA1OjIwIFBNLDMgaHJzLDA4LzIxLzIwMjYgMDg6MDQgUE0sWlVMVSAwMiwxLTUwOXRoIE9QRk9SLE9QRk9SIFRBQyxESkkgTUFWSUssQUg5LCJBSTQtOSwgQUggNi05Iiw0MDAtNjUwLE4vQSwiU0dUIFNZTlRILCBLSUxPIixLSzEwMTEsMywxMDIsNTU1LTAxMC0xMDc0LA0KQ2xvc2VkLDA4LzI3LzIwMjYgMTA6MDAgUE0sMyBocnMsMDgvMjgvMjAyNiAxMjo0NyBBTSxEUkFVR1IgMSwxLTUwOXRoLFpVTFUgQUlSLEdob3N0IFgsQUg5LCJBSTQtOSwgQUUxLCBBSjQsIEFKNywgQUo1LCBBSjgsIEFEMSwgQUQyIixTRkMtNzAwLFNZTi0yNi0xMC0xMDc1LCJTRkMgU1lOVEgsIEpVTElFVCIsSkoxMDEwLDIsMTQwLDU1NS0wMTAtMTA3NSwNCkNsb3NlZCwwOC8yNS8yMDI2IDA3OjQ1IEFNLDMgaHJzLDA4LzI1LzIwMjYgMDg6MzcgQU0sWlVMVSAwMSwxLTMyNSBTQ09VVCxaVUxVIEFJUixGUFYgMTAsUDQsIlA0LCBQNSIsMTUwLTQwMCxTWU4tMjYtMTAtMTA3NiwiU0dUIFNZTlRILCBGT1hUUk9UIixGRjEwMDYsMiwyNCw1NTUtMDEwLTEwNzYsDQpDbG9zZWQsMDgvMzAvMjAyNiAwNzowMCBBTSwzIGhycywwOC8zMC8yMDI2IDA4OjM4IEFNLFZJS0lORyAxNCwxLTUwOXRoIE9QRk9SLEFWTiBUQUMgMSxUZWFsIDMvQmxhY2sgV2lkb3csTjUsTjUsU0ZDLTUwMCxTWU4tMjYtMTAtMTA3NywiU1BDIFNZTlRILCBCUkFWTyIsQkIxMDAyLDEsMjYsNTU1LTAxMC0xMDc3LA0KQ2xvc2VkLDA4LzMxLzIwMjYgMTA6MTAgUE0sMiBocnMsMDkvMDEvMjAyNiAwMjowMCBBTSxGQUxDT04gMDcsMS0zMjUgU0NULE9QRk9SIFRBQyxBcmNoZXIsQUk4LCJBSTQvNS82LzcvOC85LCBBRDEvMi8zLzQvNSIsMTMwMC0xODAwLFNZTi0yNi0xMC0xMDc4LCJDVzIgU1lOVEgsIElORElBIixJSTEwMDksMywxNzEsNTU1LTAxMC0xMDc4LA0KQ2xvc2VkLDA4LzI4LzIwMjYgMDM6MzAgUE0sNCBocnMsMDgvMjgvMjAyNiAwNjoyMCBQTSxWSUtJTkcgMTEsMS0zMjYgSEhDUyxBVk4gVEFDIDEsRlBWIDUsQUk4LCJBSTQvNS82LzcvOC85LCBBRDEvMi8zLzQvNSIsMjAwLFNZTi0yNi0xMC0xMDc5LCJTU0cgU1lOVEgsIEhPVEVMIixISDEwMDgsOCw2NCw1NTUtMDEwLTEwNzksDQpDbG9zZWQsMDgvMzEvMjAyNiAwNToyMCBQTSwyIGhycywwOC8zMS8yMDI2IDA4OjIyIFBNLFpVTFUgMDIsU0YsQkNUIEFJUiBORVQsR2hvc3QgWCxBRjIsIkFGMS02LCBBSzctOSIsMTMwMC0yMDAwLFNZTi0yNi0xMC0xMDgwLCJTUEMgU1lOVEgsIExJTUEiLExMMTAxMiwyLDc4LDU1NS0wMTAtMTA4MCwNCkNsb3NlZCwwOC8xNS8yMDI2IDA3OjIwIFBNLDEgaHJzLDA4LzE1LzIwMjYgMTA6MjUgUE0sRFJBVUdSIDIsU09GRCxBVk4gVEFDIDEsVGVhbCAzL0JsYWNrIFdpZG93LEg1LEg1LDMwMCxOL0EsIlNQQyBTWU5USCwgQlJBVk8iLEJCMTAwMiw1LDEwMCw1NTUtMDEwLTEwODEsDQpDbG9zZWQsMDkvMDEvMjAyNiAwNzo0MCBBTSw0IGhycywwOS8wMS8yMDI2IDA5OjU1IEFNLFZJS0lORyAxMSwxMzI1IFNDVCxPUEZPUiBUQUMsVGVhbCAzL0JsYWNrIFdpZG93LE41LCJONC02LCBNNiIsMTUwLTQwMCxTWU4tMjYtMTAtMTA4MiwiU1BDIFNZTlRILCBCUkFWTyIsQkIxMDAyLDMsNzIsNTU1LTAxMC0xMDgyLA0KQ2xvc2VkLDA4LzMxLzIwMjYgMDk6NDAgUE0sNCBocnMsMDgvMzEvMjAyNiAxMTowMSBQTSxEUkFVR1IgMSwxOCBFT0QsQVZOIFRBQyAxLFJRLTI4QixBTDYsIkFMNi85LCBBTTQvNyIsMTUwMCxTWU4tMjYtMTAtMTA4MywiU0dUIFNZTlRILCBGT1hUUk9UIixGRjEwMDYsMSw1MSw1NTUtMDEwLTEwODMsDQpDbG9zZWQsMDkvMDMvMjAyNiAxMToyMCBBTSw2IGhycywwOS8wMy8yMDI2IDAzOjE3IFBNLFZJS0lORyAxMSwxLTMyNSBTQ1QsQkNUIEFJUiBORVQsVGVhbCAzL0JsYWNrIFdpZG93LE41LCJONC02LCBNNiIsMjAwLFNZTi0yNi0xMC0xMDg0LCJTUEMgU1lOVEgsIExJTUEiLExMMTAxMiwzLDEyNiw1NTUtMDEwLTEwODQsDQpDbG9zZWQsMDgvMjIvMjAyNiAwNzozMCBQTSw0IGhycywwOC8yMi8yMDI2IDA5OjA1IFBNLFZJS0lORyAxNCwxLTUwOXRoLE9QRk9SIFRBQyxHaG9zdCBYLEFQOSwiQVA0LTksIEFRNC83LCBBSzEtNiIsMTMwMC0yMDAwLFNZTi0yNi0xMC0xMDg1LCJDVzIgU1lOVEgsIElORElBIixJSTEwMDksMSw0OCw1NTUtMDEwLTEwODUsDQpDbG9zZWQsMDgvMjkvMjAyNiAwMTo0NSBQTSwyIGhycywwOC8yOS8yMDI2IDAzOjU3IFBNLFZJS0lORyAxNCwxMzI1IFNDVCxBVk4gVEFDIDEsVGVhbCAzL0JsYWNrIFdpZG93LEU0LCJFMS0zLCBLNy05IiwzMDAsU1lOLTI2LTEwLTEwODYsIlNHVCBTWU5USCwgQUxQSEEiLEFBMTAwMSwyLDU2LDU1NS0wMTAtMTA4NiwNCkNsb3NlZCwwOC8yMi8yMDI2IDA3OjQ1IFBNLDMgaHJzLDA4LzIyLzIwMjYgMDk6MjkgUE0sRFJBVUdSIDEsMS0zMjYgSEhDUyxBVk4gVEFDIDEsVGVhbCAzL0JsYWNrIFdpZG93LEFMNyxBTDcsMjAwLFNZTi0yNi0xMC0xMDg3LCJTUEMgU1lOVEgsIExJTUEiLExMMTAxMiwzLDQ4LDU1NS0wMTAtMTA4NywNCkNsb3NlZCwwOC8yNS8yMDI2IDExOjMwIEFNLDIgaHJzLDA4LzI1LzIwMjYgMDI6NTggUE0sV1JBSVRIIDIsMS01MDl0aCxaVUxVIEFJUixESkkgTUFWSUssQUw3LEFMNyw0MDAtNjUwLFNZTi0yNi0xMC0xMDg4LCJTR1QgU1lOVEgsIEZPWFRST1QiLEZGMTAwNiw1LDkwLDU1NS0wMTAtMTA4OCwNCkNsb3NlZCwwOC8yNy8yMDI2IDA1OjEwIEFNLDEgaHJzLDA4LzI3LzIwMjYgMDc6MjQgQU0sQkFOU0hFRSAxLFNGLEFWTiBUQUMgMSxDMTAwLFA0LCJQNCwgUDUiLDEzMDAtMTgwMCxTWU4tMjYtMTAtMTA4OSwiQ1cyIFNZTlRILCBJTkRJQSIsSUkxMDA5LDIsOTYsNTU1LTAxMC0xMDg5LA0KQ2xvc2VkLDA4LzMxLzIwMjYgMDc6MjAgUE0sMyBocnMsMDgvMzEvMjAyNiAwOToyNSBQTSxaVUxVIDAyLEIvMS01MDksT1BTIEdSUCBORVQsRlBWIDEwLEQ1LCJEMS02LCBDMy82Iiw1MDAtNzAwLFNZTi0yNi0xMC0xMDkwLCJTR1QgU1lOVEgsIEtJTE8iLEtLMTAxMSw0LDYwLDU1NS0wMTAtMTA5MCwNCkNsb3NlZCwwOC8zMC8yMDI2IDA0OjAwIFBNLDQgaHJzLDA4LzMwLzIwMjYgMDc6NDAgUE0sSEFXSyAyMSwxLTMyNSBTQ09VVFMsT1BTIEdSUCBORVQsVGVhbCAzL0JsYWNrIFdpZG93LE41LE41LDQwMC02NTAsU1lOLTI2LTEwLTEwOTEsIkNXMiBTWU5USCwgSU5ESUEiLElJMTAwOSw1LDExNSw1NTUtMDEwLTEwOTEsDQpDbG9zZWQsMDkvMDQvMjAyNiAwNTozMCBBTSw2IGhycywwOS8wNC8yMDI2IDA4OjUwIEFNLEJBTlNIRUUgMSwxOCBFT0QsT1BTIEdSUCBORVQsVGVhbCAzL0JsYWNrIFdpZG93LEFQOSxBUDksODAwLTExMDAsU1lOLTI2LTEwLTEwOTIsIlNQQyBTWU5USCwgR09MRiIsR0cxMDA3LDQsMTIwLDU1NS0wMTAtMTA5MixWZXJpZnkgYWlyc3BhY2UgY29vcmRpbmF0aW9uIGFyb3VuZCAxMDAwIGZ0IE1FREVWQUMgY29ycmlkb3IuDQpDbG9zZWQsMDkvMDMvMjAyNiAwMjo1MCBQTSwxIGhycywwOS8wMy8yMDI2IDA2OjIyIFBNLFNQRUNUUkUgNyxBLzEtNTA5dGgsQVZOIFRBQyAxLFRlYWwgMy9CbGFjayBXaWRvdyxFNCxFNCw0MDAtNjUwLFNZTi0yNi0xMC0xMDkzLCJTRkMgU1lOVEgsIERFTFRBIixERDEwMDQsNCwxODAsNTU1LTAxMC0xMDkzLA0KQ2xvc2VkLDA5LzA1LzIwMjYgMDI6MzAgUE0sMiBocnMsMDkvMDUvMjAyNiAwNzoxNSBQTSxWSUtJTkcgMTEsMTggRU9ELEJDVCBBSVIgTkVULFRlYWwgMy9CbGFjayBXaWRvdyxBTDcsIkFMMSwgQUw0LCBBTDcsIEFHMS8yIiw0MDAtNjUwLFNZTi0yNi0xMC0xMDk0LCJTU0cgU1lOVEgsIENIQVJMSUUiLENDMTAwMyw0LDE4MCw1NTUtMDEwLTEwOTQsDQpDbG9zZWQsMDgvMTUvMjAyNiAxMjo0NSBQTSwzIGhycywwOC8xNS8yMDI2IDAyOjUzIFBNLFZJS0lORyAxMSxCLzEtNTA5LEJDVCBBSVIgTkVULEZQViAxMCxBSDksQUg5LDIwMCxTWU4tMjYtMTAtMTA5NSwiU1BDIFNZTlRILCBCUkFWTyIsQkIxMDAyLDUsNjAsNTU1LTAxMC0xMDk1LA0KQ2xvc2VkLDA4LzMxLzIwMjYgMDE6MzAgUE0sMSBocnMsMDgvMzEvMjAyNiAwNDoyMiBQTSxEUkFVR1IgMixBLzEtNTA5dGgsT1BGT1IgVEFDLFRlYWwgMy9CbGFjayBXaWRvdyxJNSxJNSw4MDAtMTEwMCxTWU4tMjYtMTAtMTA5NiwiU1NHIFNZTlRILCBDSEFSTElFIixDQzEwMDMsMywxMTcsNTU1LTAxMC0xMDk2LFZlcmlmeSBhaXJzcGFjZSBjb29yZGluYXRpb24gYXJvdW5kIDEwMDAgZnQgTUVERVZBQyBjb3JyaWRvci4NCkNsb3NlZCwwOS8wNC8yMDI2IDA3OjMwIFBNLDMgaHJzLDA5LzA1LzIwMjYgMDM6MDYgQU0sWlVMVSAwMixCLzEtNTA5LEJDVCBBSVIgTkVULEdob3N0IFgsUDQsIlAxLTYsIE8zLzYiLFNGQy03MDAsU1lOLTI2LTEwLTEwOTcsIlNTRyBTWU5USCwgSE9URUwiLEhIMTAwOCw0LDM0MCw1NTUtMDEwLTEwOTcsDQpDbG9zZWQsMDgvMjkvMjAyNiAwODo0NSBBTSwzIGhycywwOC8yOS8yMDI2IDEwOjA3IEFNLERSQVVHUiAyLDUwOXRoIFJlY29uLE9QUyBHUlAgTkVULFRlYWwgMy9CbGFjayBXaWRvdyxBSDksQUg5LFNGQy01MDAsU1lOLTI2LTEwLTEwOTgsIlNQQyBTWU5USCwgQlJBVk8iLEJCMTAwMiwxLDIwLDU1NS0wMTAtMTA5OCwNCkNsb3NlZCwwOS8wMS8yMDI2IDA2OjMwIEFNLDMgaHJzLDA5LzAxLzIwMjYgMDk6NTEgQU0sRUFHTEUgMjBCLDEtMzI2IEhIQ1MsT1BGT1IgVEFDLEMxMDAsUTcsIlE0LzcsIFA2LzkiLDgwMC0xMjAwLFNZTi0yNi0xMC0xMDk5LCJTR1QgU1lOVEgsIEZPWFRST1QiLEZGMTAwNiwzLDEwNSw1NTUtMDEwLTEwOTksVmVyaWZ5IGFpcnNwYWNlIGNvb3JkaW5hdGlvbiBhcm91bmQgMTAwMCBmdCBNRURFVkFDIGNvcnJpZG9yLg0KQ2xvc2VkLDA4LzE1LzIwMjYgMTA6MjAgUE0sMiBocnMsMDgvMTYvMjAyNiAwMTo0OCBBTSxFQUdMRSAyOCwyRiBVQVMgU2VjdGlvbixPUEZPUiBUQUMsR2hvc3QgWCxBRDMsIkFEMS05LCBBRTEvNC83LCBBSTctOSIsNTAwLTE2MDAsU1lOLTI2LTEwLTExMDAsIkNQTCBTWU5USCwgRUNITyIsRUUxMDA1LDQsMTY4LDU1NS0wMTAtMTEwMCxWZXJpZnkgYWlyc3BhY2UgY29vcmRpbmF0aW9uIGFyb3VuZCAxMDAwIGZ0IE1FREVWQUMgY29ycmlkb3IuDQpDbG9zZWQsMDgvMjEvMjAyNiAwOTozMCBQTSw2IGhycywwOC8yMi8yMDI2IDEyOjIyIEFNLFpVTFUgMDIsMS0zMjUsT1BTIEdSUCBORVQsU0tZTE9SRCxBTDYsIkFMNC05LCBBTTEtNiwgQUcxLTMiLDkwMC0xMjAwLFNZTi0yNi0xMC0xMTAxLCJTRkMgU1lOVEgsIEpVTElFVCIsSkoxMDEwLDEsNzksNTU1LTAxMC0xMTAxLFZlcmlmeSBhaXJzcGFjZSBjb29yZGluYXRpb24gYXJvdW5kIDEwMDAgZnQgTUVERVZBQyBjb3JyaWRvci4NCkNsb3NlZCwwOC8yNi8yMDI2IDExOjUwIEFNLDEgaHJzLDA4LzI2LzIwMjYgMDQ6NTcgUE0sRFJBVUdSIDEsQi8xLTUwOSxPUFMgR1JQIE5FVCxHaG9zdCBYLEFEMywiQUQxLTksIEFFMS80LzcsIEFJNy05IiwxNTAwLTI0MDAsU1lOLTI2LTEwLTExMDIsIlNQQyBTWU5USCwgR09MRiIsR0cxMDA3LDQsMjI4LDU1NS0wMTAtMTEwMiwNCkNsb3NlZCwwOS8wNC8yMDI2IDExOjQwIEFNLDYgaHJzLDA5LzA0LzIwMjYgMDM6MzMgUE0sRUFHTEUgMjBCLDItNTA4IEIgQ08sQkNUIEFJUiBORVQsQzEwMCxPNSwiTzQtNiwgTjYiLDYwMC0xNDAwLE4vQSwiU0dUIFNZTlRILCBBTFBIQSIsQUExMDAxLDMsMTI2LDU1NS0wMTAtMTEwMyxWZXJpZnkgYWlyc3BhY2UgY29vcmRpbmF0aW9uIGFyb3VuZCAxMDAwIGZ0IE1FREVWQUMgY29ycmlkb3IuDQpDbG9zZWQsMDkvMDIvMjAyNiAwNzoxNSBBTSw2IGhycywwOS8wMi8yMDI2IDA5OjE4IEFNLERSQVVHUiAxLDEtMzI1IFNDT1VULFpVTFUgQUlSLFRlYWwgMy9CbGFjayBXaWRvdyxLNCxLNCwzMDAsU1lOLTI2LTEwLTExMDQsIkNQTCBTWU5USCwgRUNITyIsRUUxMDA1LDMsNDUsNTU1LTAxMC0xMTA0LA0KQ2xvc2VkLDA4LzIyLzIwMjYgMDM6NDUgUE0sMSBocnMsMDgvMjIvMjAyNiAwNTozNCBQTSxTUEVDVFJFIDcsQi8xLTUwOSxCQ1QgQUlSIE5FVCxGUFYgNyxENSxENSwxNTAtNDAwLFNZTi0yNi0xMC0xMTA1LCJTU0cgU1lOVEgsIENIQVJMSUUiLENDMTAwMyw0LDU2LDU1NS0wMTAtMTEwNSwNCkNsb3NlZCwwOS8wMS8yMDI2IDAzOjEwIFBNLDIgaHJzLDA5LzAxLzIwMjYgMDU6MTUgUE0sVklLSU5HIDE0LDEtMzI1IFNDT1VUUyxaVUxVIEFJUixGUFYgMTAsSjUsIko0LTYsIEk2IiwzMDAsU1lOLTI2LTEwLTExMDYsIlNTRyBTWU5USCwgSE9URUwiLEhIMTAwOCw3LDEwNSw1NTUtMDEwLTExMDYsDQpDbG9zZWQsMDgvMTkvMjAyNiAwNzowMCBQTSwxIGhycywwOC8xOS8yMDI2IDA5OjAxIFBNLENPQlJBIDA1LDEtNTA5dGggT1BGT1IsQkNUIEFJUiBORVQsRlBWIDEwLFE3LFE3LDMwMCxOL0EsIkNQTCBTWU5USCwgRUNITyIsRUUxMDA1LDYsNzgsNTU1LTAxMC0xMTA3LA0KQ2xvc2VkLDA4LzIzLzIwMjYgMDg6NDAgUE0sNiBocnMsMDgvMjMvMjAyNiAxMDoxMiBQTSxEUkFVR1IgMSwxMzI1IFNDVCxPUEZPUiBUQUMsQzEwMCxBUDksIkFLMS05LCBBTDEtOSwgQUcxLTksIEFNMS80LzUvNy84LCBBSDEvNC81LzcvOCIsNTAwLFNZTi0yNi0xMC0xMTA4LCJTR1QgU1lOVEgsIEZPWFRST1QiLEZGMTAwNiwxLDUzLDU1NS0wMTAtMTEwOCwNCkNsb3NlZCwwOS8wMS8yMDI2IDA5OjAwIEFNLDQgaHJzLDA5LzAxLzIwMjYgMDE6NDUgUE0sVklLSU5HIDE0LDEtNTA5dGggT1BGT1IsT1BGT1IgVEFDLEZQViAxMCxBUDksQVA5LDQwMC02NTAsTi9BLCJTU0cgU1lOVEgsIENIQVJMSUUiLENDMTAwMyw3LDE3NSw1NTUtMDEwLTExMDksDQpDbG9zZWQsMDgvMjIvMjAyNiAwMzo0MCBQTSwxIGhycywwOC8yMi8yMDI2IDA2OjUyIFBNLEVBR0xFIDI4LDItNTA4LE9QUyBHUlAgTkVULFRlYWwgMy9CbGFjayBXaWRvdyxBUDksIkFQOCwgQVA5LCBBSzIvMyIsU0ZDLTUwMCxTWU4tMjYtMTAtMTExMCwiQ1BMIFNZTlRILCBFQ0hPIixFRTEwMDUsMyw3Miw1NTUtMDEwLTExMTAsDQpDbG9zZWQsMDgvMzAvMjAyNiAwMzoxMCBQTSwyIGhycywwOC8zMC8yMDI2IDA0OjMxIFBNLFpVTFUgMDIsQS8yLTMyNSxCQ1QgQUlSIE5FVCxGUFYgMTAsQjIsIkIxLTMsIEg3LTkiLDUwMC03MDAsU1lOLTI2LTEwLTExMTEsIlNTRyBTWU5USCwgSE9URUwiLEhIMTAwOCw0LDMyLDU1NS0wMTAtMTExMSwNCkNsb3NlZCwwOC8zMC8yMDI2IDA3OjIwIEFNLDIgaHJzLDA4LzMwLzIwMjYgMTA6NTggQU0sRkFMQ09OIDA3LDItNTA4LEFWTiBUQUMgMSxTS1lMT1JELEs0LCJLMS05LCBMMS80LzcsIFE3LTkiLDEzMDAtMjAwMCxTWU4tMjYtMTAtMTExMiwiU0dUIFNZTlRILCBBTFBIQSIsQUExMDAxLDIsMTAyLDU1NS0wMTAtMTExMiwNCkNsb3NlZCwwOC8yMS8yMDI2IDA3OjAwIEFNLDMgaHJzLDA4LzIxLzIwMjYgMTA6MjQgQU0sRFJBVUdSIDIsMS0zMjUgU0NPVVQsWlVMVSBBSVIsRlBWIDEwLFE3LCJRNy05LCBLMS0zIiwyMDAsU1lOLTI2LTEwLTExMTMsIkNQTCBTWU5USCwgRUNITyIsRUUxMDA1LDQsOTYsNTU1LTAxMC0xMTEzLA0KQ2xvc2VkLDA5LzAxLzIwMjYgMDQ6NDUgUE0sMyBocnMsMDkvMDEvMjAyNiAwNTo0OCBQTSxWSUtJTkcgMTQsQi8xLTIzLE9QRk9SIFRBQyxUZWFsIDMvQmxhY2sgV2lkb3csUDQsUDQsNDAwLTY1MCxTWU4tMjYtMTAtMTExNCwiQ1BMIFNZTlRILCBFQ0hPIixFRTEwMDUsMSwyNSw1NTUtMDEwLTExMTQsDQpDbG9zZWQsMDkvMDUvMjAyNiAxMTo0NSBBTSwxIGhycywwOS8wNS8yMDI2IDEyOjM3IFBNLEZBTENPTiAwNywxLTMyNSBTQ09VVFMsQkNUIEFJUiBORVQsQnVtYmxlYmVlLE04LE04LDMwMCxTWU4tMjYtMTAtMTExNSwiU0dUIFNZTlRILCBGT1hUUk9UIixGRjEwMDYsMSwxOCw1NTUtMDEwLTExMTUsDQpDbG9zZWQsMDgvMzAvMjAyNiAwOToyMCBQTSwyIGhycywwOC8zMS8yMDI2IDEyOjM3IEFNLFdSQUlUSCAyLFNGLFpVTFUgQUlSLFNLWUxPUkQsSzQsIks0LTksIEUxLTMiLDE1MDAtMjQwMCxTWU4tMjYtMTAtMTExNiwiU1BDIFNZTlRILCBCUkFWTyIsQkIxMDAyLDIsMTAyLDU1NS0wMTAtMTExNiwNCkNsb3NlZCwwOS8wMy8yMDI2IDA5OjMwIFBNLDQgaHJzLDA5LzA0LzIwMjYgMTI6MDMgQU0sUkFWRU4gMDQsMS0zMjUgU0NULEFWTiBUQUMgMSxDMTAwLEM1LCJDMS0zLCBJNy05Iiw1MDAsTi9BLCJDUEwgU1lOVEgsIEVDSE8iLEVFMTAwNSwxLDM1LDU1NS0wMTAtMTExNywNCkNsb3NlZCwwOC8yMC8yMDI2IDA0OjIwIFBNLDMgaHJzLDA4LzIwLzIwMjYgMDY6NDAgUE0sRFJBVUdSIDIsMTggRU9ELFpVTFUgQUlSLEMxMDAsUTcsIlE0LzcsIFA2LzkiLFNGQy03MDAsU1lOLTI2LTEwLTExMTgsIlNHVCBTWU5USCwgS0lMTyIsS0sxMDExLDIsMTA4LDU1NS0wMTAtMTExOCwNCkNsb3NlZCwwOC8xMy8yMDI2IDAzOjMwIFBNLDEgaHJzLDA4LzEzLzIwMjYgMDc6NDIgUE0sVklLSU5HIDE0LDEtMzI1IFNDT1VULFpVTFUgQUlSLFJRLTI4QixBRDMsIkFEMS02LCBBQzMiLDUwMCxOL0EsIlNQQyBTWU5USCwgR09MRiIsR0cxMDA3LDMsMTY4LDU1NS0wMTAtMTExOSwNCg==", BinaryEncoding.Base64),
		        [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]
		    ),
		    Promoted = Table.PromoteHeaders(RawCsv, [PromoteAllScalars=true]),
		    Normalized = fn_NormalizeRotationList(Promoted, "26-10")
		in
		    Normalized
	lineageTag: bec5539d-39f7-5358-a9c4-5c09398367b0

	annotation PBI_NavigationStepName = Navigation

	annotation PBI_ResultType = Table

/// Duplicate this query each month, paste the new rotation SharePoint Site URL, List Name, and Rotation Code, then append to Fact_Missions.
expression SRC_SharePoint_TEMPLATE =
		let
		    RotationCode = "26-11",
		    SharePointSiteURL = "https://your-gov-tenant.sharepoint-mil.us/sites/Rotation26-11",
		    ListName = "Keypad Tracker 26-11",
		    Source = SharePoint.Tables(SharePointSiteURL, [Implementation="2.0", ViewMode="All"]),
		    ListRow = Table.SelectRows(Source, each [Title] = ListName),
		    RawList = ListRow{0}[Items],
		    Normalized = fn_NormalizeRotationList(RawList, RotationCode)
		in
		    Normalized
	lineageTag: ae7905cd-28e6-55d4-9737-c79d7b0aa489

	annotation PBI_NavigationStepName = Navigation

	annotation PBI_ResultType = Table

/// Duplicate this query to load archived or redacted local rotation CSV exports (e.g., 26-05, 26-06, 26-10) directly into Fact_Missions.
expression SRC_CSV_TEMPLATE =
		let
		    RotationCode = "26-10",
		    CsvFilePath = "C:\UAS_BI\Keypad_Tracker_26-10_redacted.csv",
		    RawCsv = Csv.Document(
		        File.Contents(CsvFilePath),
		        [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]
		    ),
		    Promoted = Table.PromoteHeaders(RawCsv, [PromoteAllScalars=true]),
		    Normalized = fn_NormalizeRotationList(Promoted, RotationCode)
		in
		    Normalized
	lineageTag: 3af20543-36a5-5f3b-9904-11d7565332fc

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
        type table [Altitude_Band = text, Band_Sort = Int64.Type, Is_Buffer_Warning = text, Band_Rule = text],
        {
            {"Low (SFC-700)", 1, "No", "SFC to 700 ft AGL"},
            {"MEDEVAC Buffer (701-1299)", 2, "Yes", "701-1299 ft AGL Admin Buffer around MEDEVAC at 1000 ft (or Admin choice)"},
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
        {
            {"26-09", "Demo BCT", "26-09 · Demo BCT", "FY26", #date(2026, 7, 19), 10, 14, 8, "Archived (Demo)", "https://your-gov-tenant.sharepoint-mil.us/sites/Rotation26-09", "Keypad Tracker 26-09", "Synthetic FY26 prior rotation for trend testing", 2609},
            {"26-10", "2-82 ABN", "26-10 · 2-82 ABN", "FY26", #date(2026, 8, 23), 9, 15, 8, "Active (Demo)", "https://your-gov-tenant.sharepoint-mil.us/sites/Rotation26-10", "Keypad Tracker 26-10", "Synthetic FY26 current rotation for testing", 2610}
        }
    )
in
    Source


// === TABLE: Fact_Missions ===
let
    Combined = Table.Combine({
        SRC_Demo_26_09,
        SRC_Demo_26_10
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
            {"Crosses_MEDEVAC_Buffer", type text},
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

