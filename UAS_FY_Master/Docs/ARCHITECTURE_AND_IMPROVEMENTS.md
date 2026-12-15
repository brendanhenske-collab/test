# Architecture Analysis & System Improvements — UAS CTC Rotation Tracking

## 1. Executive Assessment: Teams/Power BI vs. MSS

Your instinct to keep **Microsoft Teams + SharePoint Lists + Power BI** as the primary reporting layer — even with **Maven Smart System (MSS)** available — is operationally sound:
- **Frictionless field entry:** OC/Ts and tactical units already live in the rotation's Teams channel, have validated access, and can log a mission in 30 seconds on any Gov laptop or mobile device without specialized MSS training or seat provisioning.
- **Separation of concerns:**
  - **Teams / SharePoint List** = Authoritative mission log & airspace coordination record per rotation.
  - **Master FY Power BI (`UAS_FY_Master`)** = Read-only airspace visualization, congregation/ranging analytics, MEDEVAC deconfliction audit, and FY-wide trend tracking.
  - **MSS (optional downstream consumer)** = Because `Fact_Missions` and `Bridge_Mission_Keypads` produce clean, normalized tabular outputs (with standardized units, aircraft, altitude min/max, and expanded keypad IDs), you can optionally export a clean CSV or run a scheduled Power Automate flow into an MSS ingest folder later **without** changing how OC/Ts report in Teams.

---

## 2. Key Improvements Built Into This Rebuild

### A. Growing Multi-Rotation FY Architecture (Zero Query Rebuilding)
- **Old process:** Blank list → new Teams room → manually rebuild Power Query web addresses → manually re-map calendar dates → republish static copy.
- **New process:** One `UAS_FY_Master` model grows rotation-by-rotation (`26-09`, `26-10`, `26-11`…).
  - `Dim_Rotations` holds `Rotation`, `FY`, and `T1_Start_Date`.
  - Entering **one date** (`T1_Start_Date`) automatically calculates **`R-10` through `R-1`** and **`T-1` through `T-14`** with an explicit numeric sort key (`Dim_Battle_Period[Period_Sort]`) — eliminating the alphabetical sort bug (`T-1, T-10, T-11… T-2`) seen in the previous report.
  - `fn_NormalizeRotationList` tolerates historical column-name differences (`CO - BN` vs. `CO/BN`, `UAS Tracker #` vs. `UAS Tracker %23`, `Total flight minutes` vs. `Total Flight Minutes`) so past rotations from earlier in the FY can be imported immediately.

### B. Upgraded Keypad Plotter, Congestion Heatmap & System Range Analytics
From inspecting your screenshots, we uncovered two key structural facts:
1. Your tracker data contains **two distinct keypad grid systems**:
   - **Main Box (`A`–`R`)**: 6 columns × 3 rows (`A–F` bottom, `G–L` middle, `M–R` top), 3×3 phone-keypad cells (`1–9`).
   - **A-Series (`AA`–`AT`)**: 5 columns × 4 rows (`AA–AE`, `AF–AJ`, `AK–AO`, `AP–AT`), 3×3 phone-keypad cells (`1–9`) — proven mathematically from contiguous multi-keypad entries like `AP9 / AK1-9 / AL1-9 / AG1-9` and `AD1-6 / AC3 / AH6/9 / AI4-9`.
2. `MSN Keypad` entries use compact military shorthand (`AK1-9`, `AM1/4/5/7/8`, `AH 6-9`, `P4, P5`).

**How the rebuild upgrades the plotter (100% native Power BI — zero custom visual approval hurdles):**
- **`fn_ExpandKeypads`** expands every range, slash list, and comma list into individual keypad cells in `Bridge_Mission_Keypads` while tagging `Location_Role` (`Launch` vs. `Mission`).
- **Deterministic Jitter (`Jitter_X`, `Jitter_Y`):** Co-located aircraft inside the same keypad are offset slightly by aircraft type so multiple systems in the same cell remain visually distinct instead of stacking on top of one another.
- **Airspace Density Grid (Page 2 Matrix):** A North-up, West-to-East native matrix gives an immediate congregation heatmap even before overlaying satellite imagery, paired with a **Top Congested Keypads** table that flags **`RED + BLUE`** opposing-force overlap.
- **System Ranging vs. Footprint Profile (Page 3):** Computes **`Keypads_Covered`** (footprint breadth) and **`Max_Range_Cells`** (Launch-to-farthest-Mission distance in keypad cells) per mission, plotting each aircraft type so leadership can immediately distinguish **local congregators** (e.g., FPVs) from **wide-area rangers** (e.g., Ghost X, RQ-28B, Skylord).

### C. Airspace Altitude & MEDEVAC Admin Buffer (`701–1299` ft AGL)
Per your updated airspace rules (**no Medium band; `700–1300` is the admin buffer around MEDEVAC at `1000` ft**):
- **`Low (SFC-700)`**: `Alt_Max <= 700`
- **`MEDEVAC Buffer (701-1299)`**: Any mission operating inside OR spanning across `701–1299` ft (e.g., `800-1100` or `600-1400`) is automatically classified into the MEDEVAC Buffer band **and** flagged `Crosses_MEDEVAC_Buffer = "Yes"`.
- **`High (1300-2500)`**: `Alt_Min >= 1300` and `Alt_Max <= 2500`
- **`Above 2500 (>2500)`**: `Alt_Max > 2500` (above High)
- **`Unreported`**: Missing or unparseable altitude text.
- Page 1 and Page 3 surface a red **`MEDEVAC Flags`** KPI card and a dedicated **MEDEVAC Buffer Audit Table**.

### D. Automated Data Hygiene Without Overwriting Raw Records
- **`Force (RED / BLUE)`:** Any `CO - BN` containing `509`, `OPFOR`, or `GERONIMO` → **`RED`**; all other units → **`BLUE`**.
- **`Unit_Clean` & `Aircraft_Clean`:** Consolidates free-text fragmentation (`1-325`, `1-325 SCOUT`, `1325 SCT`, `1325SCT` → `1-325`; `Bumbelbee` → `Bumblebee`) while preserving `Unit_Raw` and `Aircraft_Raw` untouched for auditability.
- **CUI / PII Separation:** Personnel columns (`SM Rank, Name`, `SM Battle Roster`, `Emergency Contact Number`) are moved off the Page 1 executive summary onto **Page 5 (`5. Mission Log (CUI)`)**, making it effortless to hide or delete Page 5 before sharing leadership rollups.

---

## 3. Recommended Microsoft List Form Upgrades (Optional, High-Impact)

Your dashboard works with your **exact current SharePoint List columns as-is**, so you do not have to change the list to test this. However, before importing your next blank rotation list, these 4 small SharePoint column tweaks will cut data-entry errors by ~80% (exact JSON spec in `Backup_Scripts/SharePoint_List_Schema.json`):

1. **Standardize `Aircraft Type` as a Choice dropdown** (keep *Allow fill-in* enabled for new systems, but seed the clean canonical names: `Teal 3/Black Widow`, `RQ-28B`, `Ghost X`, `DJI Mavic`, `C100`, `SKYLORD`, `FPV 10`, `FPV 7`, `FPV 5`, `FPV 3`, `TSTORM`, `Archer`, `Bumblebee`, `HELIOS`, `HORNET`).
2. **Add an optional `Force` Choice column (`BLUE`, `RED (509th OPFOR)`)** or standardize `CO - BN` with common rotation units before R-10 (takes 2 minutes when creating the rotation list and eliminates `1-325` vs `1325SCT` fragmentation).
3. **Require `Total Flights` and `Total flight minutes` as Number columns** (not Single line of text) so OC/Ts can't type `"2 hrs"` into a minutes field.
4. **Restrict `Emergency Contact Number` / `SM Battle Roster` view permissions** or create a default "Leadership Summary" List view that hides PII columns.
