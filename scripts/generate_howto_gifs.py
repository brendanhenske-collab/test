#!/usr/bin/env python3
"""
Generates 4 crisp, Tactical Dark Ops animated walkthrough GIFs (624x222)
for Tab 8 (8. Instructions & How-To) in UAS_FY_Master.

All GIFs embed directly inside StaticResources/RegisteredResources/ and
auto-play natively inside Power BI Desktop & Service via actionButton Fill
with zero custom visuals and zero internet required in Gov CUI.
"""

import math
import os
from PIL import Image, ImageDraw, ImageFont

REPO_ROOT = "/home/antigravity/brendanhenske-collab/test"
OUT_DIR = os.path.join(REPO_ROOT, "scripts", "howto_gifs")

W, H = 624, 222

# Tactical Dark Ops Palette
BG = (22, 27, 32)
TOPBAR = (26, 32, 39)
PANEL = (29, 36, 43)
PANEL2 = (35, 43, 51)
BORDER = (50, 60, 70)
TEXT = (232, 229, 220)
TEXT_DIM = (141, 152, 163)
AMBER = (217, 164, 64)
BLUE = (91, 141, 184)
GREEN = (127, 166, 92)
RED = (181, 86, 74)
OPFOR_BG = (42, 31, 31)
WHITE = (255, 255, 255)

FONT_BOLD = "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf"
FONT_REG = "/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf"
FONT_MONO = "/usr/share/fonts/truetype/dejavu/DejaVuSansMono-Bold.ttf"

F_TITLE = ImageFont.truetype(FONT_BOLD, 13)
F_SUB = ImageFont.truetype(FONT_REG, 10)
F_HEAD = ImageFont.truetype(FONT_BOLD, 11)
F_BODY = ImageFont.truetype(FONT_REG, 11)
F_SMALL = ImageFont.truetype(FONT_REG, 9)
F_SMALL_B = ImageFont.truetype(FONT_BOLD, 9)
F_MONO = ImageFont.truetype(FONT_MONO, 10)
F_BIG = ImageFont.truetype(FONT_BOLD, 18)


def rrect(draw, xy, rad=5, fill=None, outline=None, width=1):
    draw.rounded_rectangle(xy, radius=rad, fill=fill, outline=outline, width=width)


def draw_cursor(draw, x, y, clicking=False):
    # Subtle click ripple ring
    if clicking:
        draw.ellipse((x - 12, y - 12, x + 12, y + 12), outline=AMBER, width=2)
        draw.ellipse((x - 6, y - 6, x + 6, y + 6), outline=WHITE, width=1)
    # Crisp arrow pointer
    pts = [
        (x, y),
        (x, y + 15),
        (x + 4, y + 11),
        (x + 7, y + 17),
        (x + 9, y + 16),
        (x + 6, y + 10),
        (x + 11, y + 10),
    ]
    draw.polygon(pts, fill=WHITE, outline=(10, 14, 18))


def draw_chrome(clip_num, title, step_idx, total_steps, progress):
    img = Image.new("RGB", (W, H), BG)
    d = ImageDraw.Draw(img)
    # Outer border
    d.rectangle((0, 0, W - 1, H - 1), outline=BORDER, width=1)
    # Header bar
    d.rectangle((1, 1, W - 2, 28), fill=TOPBAR)
    d.line((1, 28, W - 2, 28), fill=BORDER, width=1)
    # Amber clip badge
    rrect(d, (8, 5, 62, 23), rad=3, fill=AMBER)
    d.text((14, 8), f"CLIP {clip_num}", font=F_SMALL_B, fill=BG)
    d.text((70, 7), title, font=F_TITLE, fill=TEXT)
    # Step pill on right
    pill_txt = f"STEP {step_idx}/{total_steps}"
    rrect(d, (W - 78, 5, W - 8, 23), rad=3, fill=PANEL2, outline=AMBER, width=1)
    d.text((W - 69, 8), pill_txt, font=F_SMALL_B, fill=AMBER)
    # Progress bar along bottom
    d.rectangle((1, H - 5, W - 2, H - 2), fill=PANEL2)
    pw = max(4, int((W - 4) * progress))
    d.rectangle((2, H - 5, 2 + pw, H - 2), fill=AMBER)
    return img, d


def save_gif(frames, durations, out_name):
    os.makedirs(OUT_DIR, exist_ok=True)
    path = os.path.join(OUT_DIR, out_name)
    pal_frames = [f.convert("P", palette=Image.Palette.ADAPTIVE, colors=96) for f in frames]
    pal_frames[0].save(
        path,
        save_all=True,
        append_images=pal_frames[1:],
        duration=durations,
        loop=0,
        optimize=True,
    )
    kb = os.path.getsize(path) / 1024.0
    print(f"  Generated {out_name}: {len(frames)} frames, {kb:.1f} KB")
    return path


def lerp(a, b, t):
    return int(a + (b - a) * t)


# =============================================================================
# CLIP 1: CONNECT LIVE TEAMS LISTS (UP TO 3 SLOTS + STOP AT TEAM NAME RULE)
# =============================================================================
def build_clip_add_rotation():
    frames = []
    durs = []

    def draw_ribbon_scene(cx, cy, click_td=False, show_dd=False, hl_ep=False, click_ep=False, prog=0.1):
        img, d = draw_chrome(1, "CONNECT LIVE TEAMS LISTS (3 SLOTS)", 1, 3, prog)
        # Simulated Power BI Ribbon
        rrect(d, (14, 38, W - 14, 86), rad=4, fill=PANEL, outline=BORDER)
        d.text((24, 43), "Power BI Service (Settings -> Parameters)  OR  Desktop Home", font=F_SMALL_B, fill=TEXT_DIM)
        # Buttons on ribbon
        rrect(d, (24, 60, 108, 80), rad=3, fill=PANEL2, outline=BORDER)
        d.text((34, 64), "Get data", font=F_SMALL, fill=TEXT_DIM)
        td_bg = AMBER if click_td else PANEL2
        td_fg = BG if click_td else TEXT
        rrect(d, (118, 60, 244, 80), rad=3, fill=td_bg, outline=AMBER if (click_td or show_dd) else BORDER)
        d.text((126, 64), "Transform data  v", font=F_SMALL_B, fill=td_fg)
        rrect(d, (254, 60, 326, 80), rad=3, fill=PANEL2, outline=BORDER)
        d.text((270, 64), "Refresh", font=F_SMALL, fill=TEXT_DIM)
        # Right URL rule callout
        rrect(d, (280, 94, W - 14, 204), rad=5, fill=PANEL, outline=AMBER)
        d.text((292, 102), "CRITICAL URL RULE — STOP AT TEAM NAME!", font=F_HEAD, fill=AMBER)
        d.text((292, 122), "YES: .../teams/JRTCRTN27-03110MBCT", font=F_MONO, fill=GREEN)
        d.text((292, 140), "NO:  .../teams/JRTCRTN27-03110MBCT/Lists/...", font=F_MONO, fill=RED)
        d.line((320, 146, W - 26, 146), fill=RED, width=1)
        d.text((292, 162), "• Up to 3 live rotations at once (p_Live1..3)", font=F_SMALL, fill=TEXT)
        d.text((292, 178), "• Edit in Power BI Service Web — zero Desktop!", font=F_SMALL, fill=BLUE)
        # Dropdown under Transform data
        if show_dd:
            rrect(d, (118, 82, 268, 152), rad=4, fill=TOPBAR, outline=AMBER, width=1)
            d.text((130, 90), "Transform data", font=F_BODY, fill=TEXT_DIM)
            d.text((130, 108), "Data source settings", font=F_BODY, fill=TEXT_DIM)
            if hl_ep:
                rrect(d, (122, 125, 264, 146), rad=3, fill=AMBER if click_ep else (52, 65, 78), outline=AMBER)
            d.text((130, 129), "Edit parameters", font=F_HEAD, fill=BG if click_ep else AMBER)
        draw_cursor(d, cx, cy, clicking=(click_td or click_ep))
        return img

    # Phase 1: Glide to Transform data -> open dropdown -> click Edit parameters
    for i in range(6):
        t = i / 5.0
        frames.append(draw_ribbon_scene(lerp(60, 185, t), lerp(150, 70, t), prog=0.05 + 0.10 * t))
        durs.append(90)
    frames.append(draw_ribbon_scene(185, 70, click_td=True, show_dd=True, prog=0.18))
    durs.append(450)
    for i in range(5):
        t = i / 4.0
        frames.append(draw_ribbon_scene(185, lerp(70, 136, t), show_dd=True, hl_ep=(t > 0.6), prog=0.20 + 0.08 * t))
        durs.append(90)
    frames.append(draw_ribbon_scene(185, 136, show_dd=True, hl_ep=True, click_ep=True, prog=0.32))
    durs.append(650)

    # Phase 2: Edit Parameters Modal filling in Slot 1 fields (STOP AT TEAM NAME)
    fields = [
        ("p_Live1_Enable", "Yes   (Slots 1, 2 & 3 available)"),
        ("p_Live1_Rotation / MBCT", "27-03   |   1-10 MTN"),
        ("p_Live1_T1_Date", "2026-11-15   (Auto R/T/RD)"),
        ("p_Live1_Site_URL", "...mil.us/teams/JRTCRTN27-03110MBCT"),
        ("p_Live1_List_Name", "Keypad Tracker"),
    ]
    for step in range(len(fields) + 2):
        img, d = draw_chrome(1, "CONNECT LIVE TEAMS LISTS (3 SLOTS)", 2, 3, 0.35 + 0.07 * step)
        rrect(d, (20, 36, W - 20, 206), rad=6, fill=PANEL, outline=AMBER, width=1)
        d.rectangle((21, 37, W - 21, 58), fill=TOPBAR)
        d.text((32, 42), "Parameters — STOP URL at Team Name (No /Lists/...)", font=F_HEAD, fill=AMBER)
        for idx, (fname, fval) in enumerate(fields):
            y = 64 + idx * 24
            active = idx == step
            filled = idx < step
            d.text((32, y + 3), fname, font=F_SMALL_B, fill=AMBER if idx == 3 else (BLUE if (active or filled) else TEXT_DIM))
            rrect(d, (218, y, W - 32, y + 19), rad=3, fill=BG, outline=AMBER if active else (GREEN if filled else BORDER))
            val_txt = fval if (filled or active) else ("No" if idx == 0 else "")
            d.text((226, y + 3), val_txt, font=F_MONO, fill=GREEN if filled else (AMBER if active else TEXT_DIM))
        ok_click = step == len(fields) + 1
        d.text((32, 188), "No CSV option here -> Drop finished CSVs in PlansEMC!", font=F_SMALL, fill=TEXT_DIM)
        rrect(d, (W - 118, 184, W - 32, 202), rad=3, fill=GREEN if ok_click else AMBER)
        d.text((W - 92, 188), "APPLY", font=F_SMALL_B, fill=BG)
        if step < len(fields):
            draw_cursor(d, 310, 74 + step * 24, clicking=True)
        else:
            draw_cursor(d, W - 75, 193, clicking=ok_click)
        frames.append(img)
        durs.append(550 if step < len(fields) else 650)

    # Phase 3: Success — Page 6 Registry shows Multiple Live Slots + PlansEMC Archive
    for k in range(3):
        img, d = draw_chrome(1, "CONNECT LIVE TEAMS LISTS (3 SLOTS)", 3, 3, 0.85 + 0.07 * k)
        rrect(d, (16, 40, W - 16, 76), rad=4, fill=(32, 48, 34), outline=GREEN, width=1)
        d.text((28, 51), "REFRESH -> MULTIPLE LIVE LISTS + PLANSEMC ARCHIVES LOADED!", font=F_HEAD, fill=GREEN)
        # Mini Registry Table
        rrect(d, (16, 84, W - 16, 206), rad=4, fill=PANEL, outline=BORDER)
        d.rectangle((17, 85, W - 17, 105), fill=PANEL2)
        d.text((26, 90), "ROT      MBCT         T-1 DATE       SOURCE STATUS", font=F_SMALL_B, fill=AMBER)
        rows = [
            ("26-05", "3-82 ABN", "2026-03-11", "Historical (Embedded)", TEXT_DIM),
            ("26-10", "2-82 ABN", "2026-08-25", "Historical (Embedded)", TEXT_DIM),
            ("27-01", "2-508 PIR", "2026-10-04", "Archived (PlansEMC)", BLUE),
            ("27-03", "1-10 MTN", "2026-11-15", "Live (Slot 1)", GREEN if k % 2 == 0 else AMBER),
            ("27-04", "2-101 ABN", "2026-12-12", "Live (Slot 2)", GREEN if k % 2 == 1 else AMBER),
        ]
        for r_i, (rc, mb, t1, st, col) in enumerate(rows):
            ry = 110 + r_i * 18
            if r_i >= 3:
                rrect(d, (20, ry - 2, W - 20, ry + 15), rad=2, fill=(32, 46, 36), outline=GREEN)
            d.text((26, ry), f"{rc:8s} {mb:12s} {t1:14s} {st}", font=F_MONO, fill=col)
        frames.append(img)
        durs.append(750)

    return save_gif(frames, durs, "demo_add_rotation.gif")


# =============================================================================
# CLIP 2: SLICE, COMPARE & CROSS-FILTER OPERATIONS
# =============================================================================
def build_clip_filter_cross():
    frames = []
    durs = []

    states = [
        ("ALL FY26 (1,105 MSNS)", 0, None, "855", "2,029", [95, 78, 56, 44, 30], 0.15, (72, 95), False),
        ("ROT: 26-10 · 2-82 ABN", 1, None, "310", "416", [88, 60, 48, 35, 22], 0.45, (72, 124), True),
        ("FILTERED: GHOST X", 1, 0, "142", "98", [88, 18, 12, 10, 8], 0.75, (290, 124), True),
        ("CLEARED: ALL FY26", 0, None, "855", "2,029", [95, 78, 56, 44, 30], 0.98, (290, 124), True),
    ]

    for idx, (banner, rot_sel, ac_sel, opfor_v, blue_v, bars, prog, (cx, cy), click) in enumerate(states):
        step_num = min(3, idx + 1)
        # Pre-hover frame then active frame
        for sub in range(2):
            is_click = click and sub == 1
            img, d = draw_chrome(2, "SLICE & CROSS-FILTER OPERATIONS", step_num, 3, prog - (0.05 if sub == 0 else 0))
            # Left Slicer Panel
            rrect(d, (12, 36, 156, 206), rad=4, fill=PANEL, outline=AMBER if (idx == 1 and sub == 1) else BORDER)
            d.text((20, 42), "ROTATION / MBCT", font=F_SMALL_B, fill=AMBER)
            rots = ["26-05 · 3-82 ABN", "26-06 · 3-101 ABN", "26-07 · 3-10 MTN", "26-10 · 2-82 ABN"]
            for ri, rl in enumerate(rots):
                ry = 60 + ri * 20
                selected = (rot_sel == 1 and ri == 3)
                rrect(d, (18, ry, 150, ry + 16), rad=2, fill=AMBER if selected else PANEL2)
                d.text((24, ry + 3), rl, font=F_SMALL_B if selected else F_SMALL, fill=BG if selected else TEXT)
            d.text((20, 148), "TIP: Hold Ctrl to", font=F_SMALL, fill=TEXT_DIM)
            d.text((20, 160), "multi-select 2+ rots", font=F_SMALL, fill=TEXT_DIM)
            d.text((20, 174), "for side-by-side", font=F_SMALL, fill=BLUE)
            d.text((20, 186), "tempo comparison!", font=F_SMALL, fill=BLUE)

            # Top KPIs (OPFOR Red + BLUEFOR Amber)
            rrect(d, (166, 36, 384, 86), rad=4, fill=OPFOR_BG, outline=RED)
            d.text((178, 42), "OPFOR (1-509TH) FLIGHTS", font=F_SMALL_B, fill=RED)
            d.text((178, 57), opfor_v, font=F_BIG, fill=RED)

            rrect(d, (394, 36, W - 12, 86), rad=4, fill=PANEL, outline=BORDER)
            d.text((406, 42), "BLUEFOR TOTAL FLIGHTS", font=F_SMALL_B, fill=TEXT_DIM)
            d.text((406, 57), blue_v, font=F_BIG, fill=AMBER)

            # Bottom Left: Aircraft Horizontal Bar Chart
            rrect(d, (166, 94, 412, 206), rad=4, fill=PANEL, outline=AMBER if (ac_sel is not None) else BORDER)
            d.text((176, 100), "FLIGHTS BY AIRCRAFT (CLICK TO FILTER)", font=F_SMALL_B, fill=TEXT)
            acs = ["Ghost X", "Teal 3", "RQ-28B", "C100", "DJI Mavic"]
            for ai, (aname, bw) in enumerate(zip(acs, bars)):
                by = 118 + ai * 17
                d.text((176, by + 1), aname, font=F_SMALL, fill=AMBER if ac_sel == ai else TEXT_DIM)
                bar_col = AMBER if (ac_sel is None or ac_sel == ai) else (58, 66, 75)
                rrect(d, (238, by, 238 + int(bw * 1.6), by + 12), rad=2, fill=bar_col)

            # Bottom Right: Status Callout + Mini Tempo Sparkline
            rrect(d, (420, 94, W - 12, 206), rad=4, fill=PANEL, outline=BORDER)
            d.text((430, 100), "ACTIVE VIEW", font=F_SMALL_B, fill=AMBER)
            d.text((430, 115), banner, font=F_SMALL_B, fill=GREEN if ac_sel is not None else TEXT)
            # Mini sparkline
            pts = [(432 + i * 20, 190 - int(v * 0.55)) for i, v in enumerate([12, 28, 64, 92, 74, 58, 86, 42, 18])]
            if ac_sel is not None:
                pts = [(432 + i * 20, 190 - int(v * 0.35)) for i, v in enumerate([5, 18, 42, 70, 52, 30, 55, 22, 8])]
            d.line(pts, fill=BLUE, width=2)
            for px, py in pts:
                d.ellipse((px - 2, py - 2, px + 2, py + 2), fill=AMBER)

            draw_cursor(d, cx, cy, clicking=is_click)
            frames.append(img)
            durs.append(650 if sub == 0 else 1150)

    return save_gif(frames, durs, "demo_filter_cross.gif")


# =============================================================================
# CLIP 3: FORT POLK KEYPAD MAP & WEATHER CORRELATION
# =============================================================================
def build_clip_map_weather():
    frames = []
    durs = []

    # Step 1: Fort Polk 38-Block Keypad Map Saturation + RED/BLUE Overlap
    for phase in range(3):
        img, d = draw_chrome(3, "FORT POLK MAP & WEATHER IMPACT", 1, 3, 0.12 + 0.12 * phase)
        # Left: Satellite grid box
        rrect(d, (12, 36, 360, 206), rad=4, fill=(18, 28, 22), outline=BORDER)
        # Grid lines
        for gx in range(32, 355, 36):
            d.line((gx, 40, gx, 202), fill=(36, 52, 42), width=1)
        for gy in range(54, 200, 30):
            d.line((16, gy, 356, gy), fill=(36, 52, 42), width=1)
        # Block labels
        for bi, (bx, by, bl) in enumerate([(42, 44, "AA"), (114, 44, "AG"), (186, 44, "AH"), (258, 44, "AI"),
                                           (78, 120, "N"), (150, 120, "O"), (222, 120, "P"), (294, 120, "Q")]):
            d.text((bx, by), bl, font=F_SMALL_B, fill=(185, 160, 75))
        # Animated pulsing sortie bubbles
        pulse = [0, 3, 1][phase]
        bubbles = [
            (168, 138, 16 + pulse, BLUE),
            (236, 138, 14 + pulse, RED),
            (132, 68, 12 + pulse, BLUE),
            (204, 68, 11 + pulse, AMBER),
            (176, 146, 10 + pulse, RED),
        ]
        for bx, by, br, bc in bubbles:
            d.ellipse((bx - br, by - br, bx + br, by + br), outline=bc, width=2)
            d.ellipse((bx - br + 4, by - br + 4, bx + br - 4, by + br - 4), fill=bc)
        # Right info panel
        rrect(d, (370, 36, W - 12, 206), rad=4, fill=PANEL, outline=BORDER)
        d.text((382, 44), "TAB 2: KEYPAD SATURATION", font=F_HEAD, fill=AMBER)
        d.text((382, 64), "• 38 Blocks / 312 Surveyed Cells", font=F_BODY, fill=TEXT)
        d.text((382, 82), "• Main Box (A-R) & Peason (AA-AT)", font=F_BODY, fill=TEXT)
        d.text((382, 100), "• 100% Offline in Gov CUI", font=F_BODY, fill=GREEN)
        rrect(d, (382, 126, W - 24, 194), rad=4, fill=OPFOR_BG, outline=RED)
        d.text((392, 134), "RED + BLUE OVERLAP ALERT", font=F_SMALL_B, fill=RED)
        d.text((392, 152), "Click any hotspot row in the table", font=F_SMALL, fill=TEXT)
        d.text((392, 166), "to highlight overlapping OPFOR &", font=F_SMALL, fill=TEXT)
        d.text((392, 180), "BLUEFOR keypads on the map.", font=F_SMALL, fill=TEXT)
        draw_cursor(d, 236, 138, clicking=(phase == 1))
        frames.append(img)
        durs.append(750)

    # Step 2: Tab 7 Weather Correlation
    for phase in range(2):
        img, d = draw_chrome(3, "FORT POLK MAP & WEATHER IMPACT", 2, 3, 0.55 + 0.12 * phase)
        rrect(d, (12, 36, 366, 206), rad=4, fill=PANEL, outline=BORDER)
        d.text((24, 44), "TAB 7: AVG DAILY FLIGHTS BY WEATHER", font=F_HEAD, fill=AMBER)
        wx_bars = [
            ("Clear / Favorable", 52.2, GREEN),
            ("High Wind (>=15kt/G20)", 43.5, BLUE),
            ("Rain (0.10-0.49 in)", 42.5, BLUE),
            ("Heavy Rain (>=0.50 in)", 30.0, AMBER),
            ("Rain + High Wind", 10.8, RED),
        ]
        for wi, (wl, wv, wc) in enumerate(wx_bars):
            wy = 68 + wi * 26
            d.text((24, wy + 2), wl, font=F_SMALL, fill=TEXT)
            blen = int((wv / 55.0) * 160)
            rrect(d, (158, wy, 158 + blen, wy + 16), rad=2, fill=wc)
            d.text((164 + blen, wy + 2), f"{wv:.1f}/day", font=F_SMALL_B, fill=TEXT)
        rrect(d, (376, 36, W - 12, 206), rad=4, fill=OPFOR_BG, outline=RED)
        d.text((388, 46), "FY26 REAL IMPACT", font=F_HEAD, fill=RED)
        d.text((388, 68), "-35.3%", font=F_BIG, fill=RED)
        d.text((388, 94), "Overall drop on Wx days", font=F_SMALL, fill=TEXT)
        d.text((388, 118), "-79.3%", font=F_BIG, fill=AMBER)
        d.text((388, 144), "Drop on Rain + High Wind", font=F_SMALL, fill=TEXT)
        d.text((388, 170), "Use Aircraft table to see", font=F_SMALL, fill=TEXT_DIM)
        d.text((388, 184), "peak gust/rain flown per UAS.", font=F_SMALL, fill=TEXT_DIM)
        frames.append(img)
        durs.append(1050)

    # Step 3: Live Open-Meteo Toggle for 26-11+
    for phase in range(2):
        img, d = draw_chrome(3, "FORT POLK MAP & WEATHER IMPACT", 3, 3, 0.85 + 0.12 * phase)
        rrect(d, (20, 44, W - 20, 200), rad=5, fill=PANEL, outline=AMBER)
        d.text((34, 54), "SWITCHING TO LIVE FORT POLK WEATHER FOR FUTURE ROTATIONS (26-11+)", font=F_HEAD, fill=AMBER)
        d.text((34, 78), "1. Open Home -> Transform data -> Edit parameters", font=F_BODY, fill=TEXT)
        d.text((34, 98), "2. Change p_Weather_Source_Mode:", font=F_BODY, fill=TEXT)
        rrect(d, (270, 94, 470, 116), rad=3, fill=BG, outline=GREEN if phase == 1 else AMBER)
        d.text((280, 99), "Live_OpenMeteo" if phase == 1 else "Offline_Embedded", font=F_MONO, fill=GREEN if phase == 1 else AMBER)
        d.text((34, 128), "3. Click OK -> Apply changes (choose Anonymous if prompted for open-meteo.com)", font=F_BODY, fill=TEXT)
        rrect(d, (34, 156, W - 34, 188), rad=3, fill=(30, 42, 34), outline=GREEN)
        d.text((46, 166), "Default Offline_Embedded already includes all Mar-Sep 2026 Fort Polk weather!", font=F_SMALL_B, fill=GREEN)
        draw_cursor(d, 365, 105, clicking=(phase == 1))
        frames.append(img)
        durs.append(1050)

    return save_gif(frames, durs, "demo_keypad_weather.gif")


# =============================================================================
# CLIP 4: END-OF-ROTATION DROP-IN ARCHIVE & CLOUD REFRESH (PLANSEMC)
# =============================================================================
def build_clip_publish_teams():
    frames = []
    durs = []

    steps_data = [
        (
            1,
            "STEP 1: EXPORT FINISHED LIST AS EXCEL CSV",
            [
                ("1. Open finished rotation's Teams List in browser/Teams", TEXT),
                ("2. Click Export -> Export to CSV (saves to Downloads)", AMBER),
                ("3. Include rotation code in name: 27-03_1-10_MTN.csv", BLUE),
                ("-> Never add local CSVs inside Power BI Desktop!", GREEN),
            ],
            "EXPORT",
            (566, 83),
        ),
        (
            2,
            "STEP 2: DROP CSV INTO PERMANENT PLANSEMC FOLDER",
            [
                ("1. Open Teams -> PlansEMC -> Files -> AVIATION", TEXT),
                ("2. Open Archive -> Achive Keypad Trackers", AMBER),
                ("3. Drag & drop 27-03_1-10_MTN.csv into this folder", TEXT),
                ("-> Permanent folder (never moves — zero Desktop!)", GREEN),
            ],
            "DROP CSV",
            (566, 127),
        ),
        (
            3,
            "STEP 3: HIT REFRESH & SWAP LIVE SLOT TO NEXT ROT",
            [
                ("1. Hit Refresh (or let Service Scheduled Refresh run)", AMBER),
                ("2. Power BI auto-discovers 27-03 & deduplicates rows", TEXT),
                ("3. Edit p_Live1_* in Service Settings to next Team URL", BLUE),
                ("-> 100% Cloud Refreshable — zero Desktop republish!", GREEN),
            ],
            "REFRESH",
            (566, 171),
        ),
    ]

    for s_idx, heading, bullets, badge, (cx, cy) in steps_data:
        for sub in range(2):
            prog = ((s_idx - 1) * 2 + sub + 1) / 6.0
            img, d = draw_chrome(4, "END-OF-ROTATION DROP-IN ARCHIVE", s_idx, 3, prog)
            # Left checklist card
            rrect(d, (14, 38, 412, 206), rad=4, fill=PANEL, outline=BORDER)
            d.text((26, 48), heading, font=F_HEAD, fill=AMBER)
            for bi, (bt, bc) in enumerate(bullets):
                d.text((26, 74 + bi * 28), bt, font=F_BODY, fill=bc)
            # Right flow diagram
            rrect(d, (422, 38, W - 14, 206), rad=4, fill=PANEL, outline=AMBER if sub == 1 else BORDER)
            d.text((434, 46), "ARCHIVE PIPELINE", font=F_SMALL_B, fill=TEXT_DIM)
            boxes = [("1. EXPORT", 68), ("2. DROP CSV", 112), ("3. REFRESH", 156)]
            for b_i, (bl, by) in enumerate(boxes):
                active = (b_i + 1 == s_idx)
                done = (b_i + 1 < s_idx)
                col = GREEN if done else (AMBER if active else PANEL2)
                fg = BG if (done or active) else TEXT_DIM
                rrect(d, (440, by, W - 32, by + 30), rad=4, fill=col, outline=AMBER if active else BORDER)
                d.text((466, by + 9), bl, font=F_HEAD, fill=fg)
                if b_i < 2:
                    d.line((516, by + 30, 516, by + 44), fill=AMBER if done else BORDER, width=2)
            draw_cursor(d, cx, cy, clicking=(sub == 1))
            frames.append(img)
            durs.append(750 if sub == 0 else 1200)

    return save_gif(frames, durs, "demo_publish_teams.gif")


def main():
    print("Generating Tactical Dark Ops animated walkthrough GIFs...")
    build_clip_add_rotation()
    build_clip_filter_cross()
    build_clip_map_weather()
    build_clip_publish_teams()
    print(f"Done! Saved all 4 GIFs to {OUT_DIR}")


if __name__ == "__main__":
    main()
