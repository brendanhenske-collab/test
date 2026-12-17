# Monthly CTC Rotation Rollover SOP — Master FY UAS Dashboard

**Time Required:** ~60 seconds per rotation (**Zero Power BI Desktop required after initial publish!**)  
**Permanent Archive Folder (Never Moves):** `Teams -> PlansEMC -> Files -> AVIATION -> Archive -> Achive Keypad Trackers` (`https://armyeitaas.sharepoint-mil.us/teams/PlansEMC`)

---

## How the Zero-Desktop Cloud Architecture Works

1. **Permanent PlansEMC Drop-In Archive (`p_Enable_Archive_Folder = Yes`):**
   - Power BI connects natively via `SharePoint.Files` to `https://armyeitaas.sharepoint-mil.us/teams/PlansEMC` and automatically reads **every `.csv` or `.xlsx` file** inside `Shared Documents/AVIATION/Archive/Achive Keypad Trackers`.
   - **No local CSV option exists in Power BI Desktop** (zero `File.Contents()` calls anywhere in the model), so **Gov Power BI Service Scheduled Refresh & Refresh Now work 100% in the cloud** with zero On-Premises Data Gateway.
2. **Up to 3 Simultaneous Live Teams Lists (`p_Live1_*`, `p_Live2_*`, `p_Live3_*`):**
   - Run up to 3 active/overlapping rotations live at the same time (e.g., outgoing Redeploy + active FOF + incoming RSOI).
   - All live slot parameters can be updated **directly in the Gov Power BI Service web browser** (`Workspace -> UAS_FY_Master Semantic Model -> Settings -> Parameters`) without opening Power BI Desktop or republishing.
3. **Automatic Deduplication & Data Cleaning:**
   - Priority order: **Live Slot > PlansEMC Archive CSV > Embedded FY26 Baseline**. Dropping a finished CSV into `Achive Keypad Trackers` *before* clearing its Live Slot will **never double-count** a single mission.
   - All cleaning — **OPFOR (`509th`) = RED / all else = BLUE**, **Altitude Bands** (`Low (SFC-700)`, `Admin Buffer (701-1299)`, `High (1300-2500)`, `Above 2500 (>2500)`, `Unreported`), **unit/aircraft standardization**, and **keypad expansion (`AK1-9`, `AM1/4/5/7/8`, `["O5","O6"]`)** — runs automatically via `fn_NormalizeRotationList`.

---

## Part 1: Connecting a New Live Teams List (Up to 3 at Once)

### CRITICAL URL RULE — STOP AT THE TEAM NAME!
When copying the SharePoint URL for any rotation's Teams List, **STOP at the name of the Team** — **DO NOT** paste the full `/Lists/...` or `/AllItems.aspx` path:
- **CORRECT:** `https://armyeitaas.sharepoint-mil.us/teams/JRTCRTN27-03110MBCT`
- **WRONG:** `https://armyeitaas.sharepoint-mil.us/teams/JRTCRTN27-03110MBCT/Lists/Keypad%20Tracker/AllItems.aspx`

*(Note: Power Query's `fn_CleanSharePointUrl` also auto-trims `/Lists/...` as a safety net, but always stop at the Team name to keep OAuth2 credentials clean in Power BI Service.)*

### Step-by-Step (In Power BI Service Web — Zero Desktop Needed!)
1. Open your permanent **OPS GRP Power BI Workspace** in the browser.
2. Click the **`...` (More options) → Settings** on the **`UAS_FY_Master` Semantic Model** (not the Report).
3. Expand **Parameters** and fill in any open slot (`p_Live1_*`, `p_Live2_*`, or `p_Live3_*`):
   - **`p_Live1_Enable`**: `Yes`
   - **`p_Live1_Rotation`**: e.g., `27-03`
   - **`p_Live1_MBCT`**: e.g., `1-10 MTN`
   - **`p_Live1_T1_Date`**: `YYYY-MM-DD` (e.g., `2026-11-15` — auto-aligns `R-1..R-10`, `T-1..T-14`, `RD-1..RD-8`)
   - **`p_Live1_Site_URL`**: `https://armyeitaas.sharepoint-mil.us/teams/JRTCRTN27-03110MBCT` *(STOP at Team name!)*
   - **`p_Live1_List_Name`**: Exact Teams List display name (e.g., `Keypad Tracker`)
4. Click **Apply**.
5. Expand **Data source credentials** → click **Edit credentials** on the new Teams site → select **Authentication method = OAuth2** and **Privacy level = Organizational** → **Sign in** with CAC.
6. Click **Refresh now** on the Semantic Model (or let **Scheduled Refresh** run automatically every 2 hours).
   - Verify the new rotation appears immediately as **`Live (Slot 1)`** on **Page 6 (`6. + Add Rotation`)**.

*(You can also perform these same parameter edits in Power BI Desktop via `Home -> Transform data (arrow) -> Edit parameters` before initial publish.)*

---

## Part 2: End-of-Rotation Archiving (Drop CSV & Refresh — Zero Desktop!)

When a rotation finishes (before the rotation's Teams room is closed or archived):

1. **Export List as Excel CSV:**
   - Open the finished rotation's Microsoft List in Teams or SharePoint.
   - Click **Export → Export to CSV** (downloads straight to your `Downloads` folder).
2. **Name the File with the Rotation Code (and optional MBCT):**
   - Example: **`27-03_1-10_MTN.csv`** *(Power BI automatically reads `27-03` as the Rotation Code and `1-10 MTN` as the MBCT Unit label! Both `.csv` and `.xlsx` are supported.)*
3. **Drag & Drop into the Permanent PlansEMC Archive Folder:**
   - Open Teams → **`PlansEMC`** → **Files** → **`AVIATION`** → **`Archive`** → **`Achive Keypad Trackers`**
   - Drag and drop `27-03_1-10_MTN.csv` from `Downloads` straight into that folder.
4. **Refresh & Swap Live Slot:**
   - Click **Refresh now** in Power BI Service (or wait for Scheduled Refresh).
   - Power BI automatically discovers `27-03`, aligns R/T/RD days, deduplicates against active live slots, and keeps it permanently as **`Archived (PlansEMC)`**.
   - Reuse **`p_Live1_*`** for the next incoming rotation (or set `p_Live1_Enable = No` until the next rotation begins).

### Optional: Pinning an Exact T-1 Date for an Archived CSV
If a dropped CSV has unusual pre-RSOI dates and you want to override its auto-aligned `T-1` date, you may optionally place a small file named **`Rotation_Calendar.csv`** in the same `Achive Keypad Trackers` folder with columns:
```csv
Rotation,MBCT_Unit,T1_Start_Date,RSOI_Days,FOF_Days
27-03,1-10 MTN,2026-11-15,10,14
```
If no `Rotation_Calendar.csv` exists, Power BI automatically aligns every dropped CSV with zero setup.

---

## Part 3: Cloud Refresh & Teams Tab Setup (One-Time Setup)

1. **Scheduled Refresh (Hands-Free):**
   - In **Workspace → `UAS_FY_Master` Semantic Model → Settings → Refresh**, toggle **Configure a refresh schedule = On** (Pro allows up to **8×/day**, e.g., every 2–3 hours during FOF; Premium/PPU allows up to **48×/day**).
2. **Manual Force Refresh (No Desktop Needed):**
   - Note: The circular Refresh icon in the top bar of a Power BI report page only refreshes **visual cache**, not SharePoint data.
   - To force an immediate reload from SharePoint without opening Desktop, click **Refresh now** on the **`UAS_FY_Master` Semantic Model** in your OPS GRP Workspace — or (if Power Automate is enabled on your Army EITaaS tenant) drop a **Power Automate** button on Page 1 wired to **`Power BI -> Refresh a dataset`**.
3. **Pin in Every Rotation Teams Channel:**
   - In the new rotation's Teams channel, click **`+` (Add a tab) → Power BI → OPS GRP Workspace → `UAS_FY_Master`**. Never copy or fork the `.pbix` per rotation.
