# Monthly CTC Rotation Rollover SOP — Master FY UAS Dashboard

**Time Required:** ~2 minutes per rotation (zero M code for the active rotation)  
**Prerequisites:** Power BI Desktop (2025/2026 build with PBIP/TMDL support), read access to the new rotation's Teams/SharePoint List, and Publish rights to your OPS GRP Power BI Workspace.

---

## How the Growing FY Model Works

Instead of rebuilding Power BI URLs from scratch every rotation:
1. Each rotation stays in its own **access-validated Teams room & SharePoint List** (keeping RTU products cleanly separated).
2. One **Master FY Power BI file** (`UAS_FY_Master`) accumulates every rotation across the Fiscal Year (pre-loaded with FY26 rotations `26-05`, `26-06`, `26-07`, and `26-10`).
3. All data cleaning — **OPFOR (`509th`) = RED / all else = BLUE**, **Altitude Bands** (`Low (SFC-700)`, `Admin Buffer (701-1299)`, `High (1300-2500)`, `Above 2500 (>2500)`, `Unreported`), **unit/aircraft typo cleanup**, and **keypad range/slash/JSON MultiChoice expansion (`AK1-9`, `AM1/4/5/7/8`, `["O5","O6"]`)** — runs automatically through one shared Power Query function (`fn_NormalizeRotationList`).
4. Entering a single **`T1_Start_Date`** automatically aligns **`R-1`..`R-10` (RSOI)**, **`T-1`..`T-15` (Force on Force)**, and **`RD-1`..`RD-8` (Redeploy)** chronologically.

---

## Fast Path: Connecting a New Active Rotation via `+ ADD ROTATION` (Zero Code)

Click the amber **`+ ADD ROTATION`** button at the top-right of Page 1 (`Ctrl+Click` in Desktop, single click in Service) to open **Page 6 (`6. + Add Rotation`)**, which displays the live Loaded Rotations Registry and these 3 steps:

### Step 1: Copy the New Rotation's SharePoint Site URL & List Name
1. Open the new rotation's Microsoft Teams channel (e.g., `Zulu Air Management`).
2. Open the rotation's List tab (e.g., `Keypad Tracker 26-11`) and click **Open in SharePoint**.
3. Copy the **root SharePoint Site URL** — everything *up to* `/Lists/...`, **not** the `/Lists/...` part:
   - **Correct:** `https://<tenant>.sharepoint-mil.us/sites/Rotation26-11`
   - **Wrong:** `https://<tenant>.sharepoint-mil.us/sites/Rotation26-11/Lists/Keypad%20Tracker%2026-11/AllItems.aspx`
4. Note the exact **List Display Name** (e.g., `Keypad Tracker 26-11`).

### Step 2: Fill In the Power BI Parameter Form
1. In Power BI Desktop, click **Home → Transform data (drop-down arrow) → Edit parameters**.
2. Set the parameter values:
   - **`p_Enable_New_Rotation`**: `"Yes"`
   - **`p_New_Source_Type`**: `"SharePoint"` (or `"CSV"` if loading an exported file)
   - **`p_New_Rotation_Code`**: e.g., `26-11`
   - **`p_New_MBCT_Unit`**: e.g., `1-101 ABN`
   - **`p_New_T1_Start_Date`**: `YYYY-MM-DD` (e.g., `2026-09-20`)
   - **`p_New_RSOI_Days`** / **`p_New_FOF_Days`**: Defaults `10` and `14` (adjust per rotation calendar)
   - **`p_New_SharePoint_Site_URL`**: Root SharePoint site URL (or full local CSV file path if `CSV`)
   - **`p_New_SharePoint_List_Name`**: Exact Teams List display name (leave blank if `CSV`)

### Step 3: Apply & Refresh
1. Click **OK → Apply changes**.
2. If prompted to authenticate to SharePoint, choose **Organizational account → Sign in** with your CAC / Gov M365 account and set Privacy Level to **Organizational**.
3. Verify the new rotation immediately appears in **Page 6's Loaded Rotations Registry** and across Pages 1–5.

---

## Next Month Rollover (Archiving Finished Rotations)

When the active rotation ends and a new month begins:
1. **Archive the finished rotation** so deleted Teams rooms never break refresh:
   - Export the closed Teams List to CSV (or duplicate `SRC_SharePoint_TEMPLATE` in **Transform data**, rename to `SRC_26_11`, and uncheck **Include in report refresh**).
   - Add its 1-line entry to `Dim_Rotations` and append `SRC_26_11` to `Table.Combine` in `Fact_Missions`.
2. **Point Edit Parameters to the brand-new monthly Teams List** using the 3 steps above.
3. **Publish once** to your permanent **OPS GRP Power BI Workspace** (overwrite `UAS_FY_Master`) and pin it as a **Power BI tab** in the new rotation's Teams channel.

---

## Page 2 Offline Fort Polk Satellite Map (38 Blocks / 312 Surveyed Cells)

The offline dark tactical **Fort Polk Bing Hybrid satellite + keypad grid** (`FortPolk_All38_Keypads_Dark.jpg`) is **pre-embedded** inside Page 2's Scatter Plotter (`plotArea` background image, `Scaling = Fill`, locked to `X = 0..100`, `Y = 0..100`) covering both **Main Box (`A`–`R`)** and **A-Series / Peason Ridge (`AA`–`AT`)** with zero internet connectivity required in Gov CUI environments.

---

## Fixing Power BI Service Scheduled Refresh

If your old dashboard wouldn't refresh in Power BI Service:
1. **Connector Version:** Uses `SharePoint.Tables(SiteURL, [Implementation="2.0", ViewMode="All"])` (required for Gov OAuth).
2. **No Dynamic URL Loops:** Each archived rotation is static and the active rotation uses top-level Power BI Parameters — Power BI Service Scheduled Refresh stays fully enabled.
3. **Service Credentials & Privacy Level:** After publishing, open **Workspace → UAS_FY_Master (Semantic Model) → Settings → Data source credentials** → set **OAuth2** and **Privacy level = Organizational** → enable **Scheduled Refresh** (e.g., every 2 hours during active T-days).
4. **Embed Properly:** Always embed via the **Power BI Workspace / App** or Teams **Power BI Tab** (do not drop a static `.pbix` into a SharePoint document library expecting auto-refresh).

