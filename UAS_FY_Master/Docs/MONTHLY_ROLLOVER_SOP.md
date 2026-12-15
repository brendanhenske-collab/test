# Monthly CTC Rotation Rollover SOP — Master FY UAS Dashboard

**Time Required:** ~3 minutes per rotation  
**Prerequisites:** Power BI Desktop (2025/2026 build with PBIP/TMDL support), read access to the new rotation's Teams/SharePoint List, and Publish rights to your OPS GRP Power BI Workspace.

---

## How the Growing FY Model Works

Instead of rebuilding Power BI URLs from scratch every rotation:
1. Each rotation stays in its own **access-validated Teams room & SharePoint List** (keeping RTU products cleanly separated).
2. One **Master FY Power BI file** (`UAS_FY_Master`) accumulates every rotation across the Fiscal Year.
3. All data cleaning — **OPFOR (`509th`) = RED / all else = BLUE**, **Altitude Bands** (`Low SFC–700`, `MEDEVAC Buffer 701–1299`, `High 1300–2500`, `>2500`), **unit/aircraft typo cleanup**, and **keypad range/slash expansion (`AK1-9`, `AM1/4/5/7/8`)** — runs automatically through one shared Power Query function (`fn_NormalizeRotationList`).
4. Entering a single **`T1_Start_Date`** in `Dim_Rotations` automatically maps every calendar date in that rotation to **`R-10` through `R-1`** and **`T-1` through `T-14`**, sorted chronologically.

---

## Step-by-Step: Adding a New Monthly Rotation (e.g., `26-11`)

### Step 1: Copy the New Rotation's SharePoint Site URL & List Name
1. Open the new rotation's Microsoft Teams channel (e.g., `Zulu Air Management`).
2. Open the rotation's List tab (e.g., `Keypad Tracker 26-11`) and click **Open in SharePoint** (or **... → Open in SharePoint**).
3. Copy the **root SharePoint Site URL** — everything *up to* `/Lists/...`, **not** the `/Lists/...` part:
   - **Correct:** `https://<tenant>.sharepoint-mil.us/sites/Rotation26-11`
   - **Wrong:** `https://<tenant>.sharepoint-mil.us/sites/Rotation26-11/Lists/Keypad%20Tracker%2026-11/AllItems.aspx`
4. Note the exact **List Display Name** (e.g., `Keypad Tracker 26-11`).

### Step 2: Register the Rotation & T-1 Start Date in Power BI
1. Open your master file (`UAS_FY_Master.pbip` or saved `.pbix`) in **Power BI Desktop**.
2. Click **Transform Data** (opens Power Query Editor).
3. Select the **`Dim_Rotations`** query in the left Queries pane → click **Advanced Editor** (or click the gear icon on `Source`).
4. Add **one new line** to the table with the new rotation code, FY, and **T-1 calendar date** (`#date(YYYY, M, D)`):
   ```powerquery
   {"26-11", "FY26", #date(2026, 9, 20), "Active", "https://<tenant>.sharepoint-mil.us/sites/Rotation26-11", "Keypad Tracker 26-11", "Rotation 26-11", 2611}
   ```
   - *How R & T days auto-calculate from `T1_Start_Date`:*
     - `T1_Start_Date - 10 days` → **`R-10`** … `T1_Start_Date - 1 day` → **`R-1`**
     - `T1_Start_Date` → **`T-1`** … `T1_Start_Date + 13 days` → **`T-14`**
     - Anything earlier → **`Pre-Rotation`**; anything later → **`Post-Rotation`**.
   - Change the previous rotation's status from `"Active"` to `"Archived"`.

### Step 3: Add the New Rotation's Source Query (Copy-Paste 3 Values)
1. In Power Query Editor, right-click **`SRC_SharePoint_TEMPLATE`** → **Duplicate**.
2. Rename the duplicated query to **`SRC_26_11`** (right-click → Rename).
3. Make sure **Enable Load** is **UNCHECKED** (right-click `SRC_26_11` → uncheck *Enable load* — it feeds `Fact_Missions` and should not load as a separate table).
4. Click **Advanced Editor** on `SRC_26_11` and update ONLY the first 3 lines:
   ```powerquery
   RotationCode = "26-11",
   SharePointSiteURL = "https://<tenant>.sharepoint-mil.us/sites/Rotation26-11",
   ListName = "Keypad Tracker 26-11",
   ```
5. Click **Done**. If prompted to authenticate, select **Organizational account** → **Sign in** with your CAC / Gov M365 account → set privacy level to **Organizational**.

### Step 4: Append the New Rotation into `Fact_Missions`
1. Click the **`Fact_Missions`** query → click **Advanced Editor**.
2. Add `SRC_26_11` to the `Table.Combine` list at the top:
   ```powerquery
   Combined = Table.Combine({
       SRC_26_09,
       SRC_26_10,
       SRC_26_11
   }),
   ```
   *(First time going live: remove `SRC_Demo_26_09` and `SRC_Demo_26_10` from `Table.Combine` and from `Dim_Rotations`!)*
3. Click **Done**, then **Close & Apply** on the Home ribbon.

### Step 5: Archive Finished Rotations (CRITICAL So Deleted Teams Never Break Refresh!)
Once a prior rotation is completely finished and closed:
- **Option A (Quick Desktop Archive):** In Power Query Editor, right-click the finished `SRC_26_09` query → uncheck **Include in report refresh**. Its data stays frozen inside your `.pbix` forever, refreshes run 5× faster, and even if that old Teams room is deleted 6 months later, your Master FY dashboard keeps working.
- **Option B (Best for Power BI Service Scheduled Refresh):** Export the closed rotation's SharePoint List to CSV once and store it in one permanent OPS GRP SharePoint folder (`.../sites/OPSGRP/Shared Documents/UAS_Archive/26-09.csv`). Point `SRC_26_09` to that archived CSV in SharePoint. Now Power BI Service can refresh the entire FY dataset every day with zero broken links.

### Step 6: Publish Once & Pin to the New Rotation's Teams Channel
1. Click **Publish** → choose your permanent **OPS GRP Power BI Workspace** (always overwrite the same Master FY report — do **not** create a duplicate report every month!).
2. In the new rotation's Teams channel (`Zulu Air Management`), click **`+` (Add a tab)** → **Power BI** → select **`UAS_FY_Master`**.
3. Everyone in the channel sees the live interactive dashboard immediately, and can click the **Rotation** slicer to view `26-11` or compare against earlier FY rotations!

---

## Page 2 Fullerton Satellite Map (Pre-Embedded & Pixel-Aligned)

Your high-resolution **Fullerton `A`–`R` satellite keypad map** (`Fullerton_Keypads_Background.jpg`, `2174×1093`) is **already embedded** inside Page 2's Scatter Plotter (`plotArea` background image, `Scaling = Fill`, locked to `X = 0..18`, `Y = 0..9`) with sub-2-pixel alignment to the yellow grid borders.

- **Main Box (`Fullerton A–R`):** Plots automatically over the Fullerton satellite map via `Fullerton Plot X` / `Fullerton Plot Y` with per-system jitter so co-located aircraft stay visible.
- **A-Series (`AA–AT`) & Fighter Quads (`NE/NW/SE/SW`):** Automatically populate the right-hand **Airspace Density Grid** matrix and the **Top Congested Keypads** table (use the **Matrix Grid Zone** slicer to switch zones).
- **Optional heatmap shading:** Click the **Airspace Density Grid** matrix on the right → **Format visual → Cell elements → Background color → On** (low = light blue `#EFF6FF`, high = red `#C82829`).
- **To swap the map image later** (e.g., for an updated Fullerton map): click the Page 2 Scatter Plotter → **Format visual → Plot area background → Browse**.

---

## Fixing Power BI Service Refresh (Why Refresh Failed Before)

If your old dashboard wouldn't refresh in Power BI Service and forced you to manually republish to SharePoint, check these 4 common Gov/DoD causes:

1. **Connector Version:** Always use `SharePoint.Tables(SiteURL, [Implementation="2.0", ViewMode="All"])` (already configured in `SRC_SharePoint_TEMPLATE`). Older `ApiVersion = 15` / `Web.Contents` / full list-page URLs frequently fail OAuth in Gov clouds.
2. **Dynamic URL Block:** Power BI Service blocks scheduled refresh if a query loops dynamically over a table of different SharePoint URLs. Keeping each rotation as its own static `SRC_XX_XX` query combined via `Table.Combine` fixes this completely.
3. **Service Credentials & Privacy Level:** After publishing to Power BI Service, go to **Workspace → UAS_FY_Master (Semantic Model) → Settings → Data source credentials** → edit each SharePoint source → select **OAuth2** and **Privacy level = Organizational** → sign in. Then enable **Scheduled Refresh** (e.g., every 2 hours during active T-days).
4. **Viewer Licensing vs. SharePoint Embed:** If viewers get "Upgrade to Pro" when viewing a Power BI tab in Teams, check whether your workspace sits on a **Premium / Fabric capacity** (allows free viewers) or requires **Power BI Pro / G5** licenses. Do **not** upload a `.pbix` file to a SharePoint document library expecting it to auto-refresh — SharePoint libraries store static files only; always embed via the **Power BI Workspace / App** or **SharePoint Power BI Web Part**.
