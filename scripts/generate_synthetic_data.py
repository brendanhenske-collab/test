#!/usr/bin/env python3
"""
Synthetic Multi-Rotation UAS Test Data Generator (100% Unclassified / Synthetic).
Creates realistic CTC rotation mission records for 26-09 and 26-10 plus a blank 26-11 template,
incorporating real-world data patterns (messy unit variants, keypad shorthand ranges/slashes,
Main Box A-R and A-Series AA-AT grids, OPFOR 1-509th vs BLUEFOR, and MEDEVAC buffer crossings).
"""

import csv
import os
import random
from datetime import datetime, timedelta

OUT_DIR = "/home/antigravity/brendanhenske-collab/test/UAS_FY_Master/SampleData"
os.makedirs(OUT_DIR, exist_ok=True)

HEADERS = [
    "MSN Status",
    "Report Time",
    "EST MSN Duration",
    "Mission Closed",
    "OC/T Callsign",
    "CO - BN",
    "Monitoring Net",
    "Aircraft Type",
    "Launch Keypad",
    "MSN Keypad",
    "MSN Altitude",
    "UAS Tracker #",
    "SM Rank, Name",
    "SM Battle Roster",
    "Total Flights",
    "Total flight minutes",
    "Emergency Contact Number",
    "Notes",
]

# Synthetic units (intentional realistic messiness to verify M normalization)
BLUE_UNITS = [
    "1-325", "1-325 SCOUT", "1-325 SCOUTS", "1325 SCT", "1-325 SCT",
    "2-508", "2-508 B CO", "2-508th", "B/1-23", "A/2-325",
    "1-326 HHCS", "SOFD", "SF", "MFRC", "18 EOD", "2F UAS Section",
]
RED_UNITS = [
    "1-509th", "1-509th OPFOR", "A/1-509th", "B/1-509", "509th Recon",
]

BLUE_AIRCRAFT = [
    ("Teal 3/Black Widow", 24, (15, 45), (1, 5), "short"),
    ("RQ-28B", 18, (25, 65), (1, 4), "medium"),
    ("Ghost X", 16, (30, 80), (1, 4), "wide"),
    ("C100", 12, (20, 55), (1, 4), "medium"),
    ("SKYLORD", 10, (35, 90), (1, 3), "wide"),
    ("FPV 10", 8, (8, 25), (2, 7), "short"),
    ("FPV 5", 6, (6, 20), (2, 8), "short"),
    ("Archer", 6, (25, 60), (1, 3), "medium"),
    ("Bumblebee", 4, (12, 30), (1, 4), "short"),
    ("Bumbelbee", 2, (12, 30), (1, 3), "short"),  # intentional typo to prove cleanup
]

RED_AIRCRAFT = [
    ("Teal 3/Black Widow", 22, (15, 45), (1, 5), "short"),
    ("DJI MAVIK", 20, (12, 35), (2, 6), "short"),
    ("Ghost X", 18, (35, 85), (1, 4), "wide"),
    ("FPV 10", 16, (8, 25), (2, 7), "short"),
    ("TSTORM", 12, (30, 75), (1, 3), "wide"),
    ("FPV 7", 6, (8, 22), (2, 6), "short"),
    ("HELIOS", 4, (25, 60), (1, 3), "medium"),
    ("HORNET", 2, (15, 35), (1, 4), "short"),
]

SYNTH_OCT = [
    "ZULU 01", "ZULU 02", "VIKING 11", "VIKING 14", "FALCON 07",
    "HAWK 21", "EAGLE 20B", "EAGLE 28", "RAVEN 04", "SPECTRE 7",
    "WRAITH 2", "BANSHEE 1", "DRAUGR 1", "DRAUGR 2", "COBRA 05",
]

SYNTH_OPERATORS = [
    ("SGT SYNTH, ALPHA", "AA1001"),
    ("SPC SYNTH, BRAVO", "BB1002"),
    ("SSG SYNTH, CHARLIE", "CC1003"),
    ("SFC SYNTH, DELTA", "DD1004"),
    ("CPL SYNTH, ECHO", "EE1005"),
    ("SGT SYNTH, FOXTROT", "FF1006"),
    ("SPC SYNTH, GOLF", "GG1007"),
    ("SSG SYNTH, HOTEL", "HH1008"),
    ("CW2 SYNTH, INDIA", "II1009"),
    ("SFC SYNTH, JULIET", "JJ1010"),
    ("SGT SYNTH, KILO", "KK1011"),
    ("SPC SYNTH, LIMA", "LL1012"),
]

# Main Box A-R blocks (6x3) and realistic contiguous neighbors
MAIN_BOX_CLUSTERS = [
    ("I5", ["I5", "I4-6", "I2/5/8, J4/5", "I1-9, H3/6/9, J1/4/7"]),
    ("J5", ["J5", "J4-6, I6", "J1-9, K1/4/7", "J4-9, D1-3, I6/9"]),
    ("H5", ["H5", "H4-6, G6", "H1-9, I1/4/7", "H4/5/7/8, B1/2"]),
    ("C5", ["C5", "C1-3, I7-9", "C4-6, D4/5", "C1-6, B3/6, D1/4"]),
    ("D5", ["D5", "D1-6, C3/6", "D4-9, E4/7", "D1-9, J7-9, E1/4"]),
    ("P4", ["P4", "P4, P5", "P1-6, O3/6", "P4-9, J1-3, Q4/7"]),
    ("O5", ["O5", "O4-6, N6", "O1-9, I1-3", "O4/5/7/8, P4/7, I1/2"]),
    ("K4", ["K4", "K1-6, J3/6", "K4-9, E1-3", "K1-9, L1/4/7, Q7-9"]),
    ("N5", ["N5", "N4-6, M6", "N4-9, H1-3", "N1-6, O1/4"]),
    ("E4", ["E4", "E1-3, K7-9", "E4/5/7/8, D6/9", "E1-6, F1/4"]),
    ("G6", ["G6", "G3/6/9, H1/4/7", "G4-6, A1-3", "G1-9, M7-9"]),
    ("B2", ["B2", "B1-3, H7-9", "B2/5/8, C1/4", "B1-6, A3/6"]),
    ("M8", ["M8", "M7-9, G1-3", "M4/5/7/8", "M4-9, N4/7"]),
    ("Q7", ["Q7", "Q7-9, K1-3", "Q4/7, P6/9", "Q4-9, R4/7"]),
]

# A-Series AA-AT blocks (5x4: AA-AE, AF-AJ, AK-AO, AP-AT)
ASERIES_CLUSTERS = [
    ("AH9", ["AH9", "AI4-9, AH 6-9", "AI4-9, AE1, AJ4, AJ7, AJ5, AJ8, AD1, AD2", "AH1-9, AI1-6, AM7-9"]),
    ("AD3", ["AD3", "AD1-6, AC3", "AH6/9, AI4-9, AD1-6, AC3", "AD1-9, AE1/4/7, AI7-9"]),
    ("AL7", ["AL7", "AL1, AL4, AL7, AG1/2", "AG1/2/4/5/7/8, AP8, AP9, AL1, AL4, AL7, AQ7", "AL1-9, AK1-9, AG1-9"]),
    ("AP9", ["AP9", "AP8, AP9, AK2/3", "AK1-9, AL1-9, AG1-9, AM1/4/5/7/8, AH1/4/5/7/8", "AP4-9, AQ4/7, AK1-6"]),
    ("AI8", ["AI8", "AI4/5/6/7/8/9, AD1/2/3/4/5", "AI1-9, AJ1/4/7, AD1-3", "AI4-9, AH6/9, AN7-9"]),
    ("AF2", ["AF2", "AK2/5/8", "AF1-6, AK7-9", "AF1-9, AG1/4/7, AA1-3"]),
    ("AL6", ["AL6", "AL6/9, AM4/7", "AL6/9, AG3/6/9, AM4/7, AH1/4/7", "AL4-9, AM1-6, AG1-3"]),
]

ALTITUDE_PROFILES = {
    "short": [
        ("200", 25), ("300", 22), ("150-400", 20), ("SFC-500", 15),
        ("400-650", 10), ("500-700", 5), ("800-1100", 3),  # occasional MEDEVAC buffer breach!
    ],
    "medium": [
        ("300-600", 24), ("500", 18), ("SFC-700", 18), ("1300-1800", 16),
        ("1500", 10), ("800-1200", 6), ("600-1400", 5), ("1400-2200", 3),
    ],
    "wide": [
        ("1300-2000", 28), ("1500-2400", 22), ("1800", 15), ("SFC-700", 12),
        ("2000-2500", 10), ("900-1200", 5), ("500-1600", 4), ("2600-3200", 4),
    ],
}


def weighted_choice(items):
    total = sum(w for _, w in items)
    r = random.uniform(0, total)
    upto = 0
    for val, w in items:
        upto += w
        if r <= upto:
            return val
    return items[-1][0]


def weighted_aircraft(ac_list):
    total = sum(x[1] for x in ac_list)
    r = random.uniform(0, total)
    upto = 0
    for item in ac_list:
        upto += item[1]
        if r <= upto:
            return item
    return ac_list[-1]


def generate_rotation(rot_code, t1_date_str, num_rows, seed, main_box_ratio=0.65):
    random.seed(seed)
    t1_date = datetime.strptime(t1_date_str, "%Y-%m-%d")
    rows = []

    # Day offset distribution: -12 (Pre-Rot) through +14 (Post-Rot), peaking on T-1..T-2 and T-9..T-13
    day_weights = [
        (-12, 2), (-11, 2),
        (-10, 3), (-9, 3), (-8, 4), (-7, 4), (-6, 5), (-5, 5), (-4, 6), (-3, 7), (-2, 8), (-1, 10),
        (0, 14), (1, 13), (2, 7), (3, 6), (4, 8), (5, 11), (6, 10),
        (7, 11), (8, 15), (9, 12), (10, 18), (11, 22), (12, 16), (13, 8),
        (14, 2),
    ]

    for i in range(num_rows):
        offset = weighted_choice(day_weights)
        report_dt = t1_date + timedelta(
            days=offset,
            hours=random.randint(5, 22),
            minutes=random.choice([0, 10, 15, 20, 30, 40, 45, 50]),
        )

        is_red = random.random() < 0.34
        unit = random.choice(RED_UNITS if is_red else BLUE_UNITS)
        ac_name, _, dur_range, flt_range, range_class = weighted_aircraft(
            RED_AIRCRAFT if is_red else BLUE_AIRCRAFT
        )

        # Pick Main Box vs A-Series grid
        use_main = random.random() < main_box_ratio
        cluster = random.choice(MAIN_BOX_CLUSTERS if use_main else ASERIES_CLUSTERS)
        launch_kp = cluster[0]
        if range_class == "short":
            msn_kp = random.choice(cluster[1][:2])
        elif range_class == "medium":
            msn_kp = random.choice(cluster[1][1:3])
        else:
            msn_kp = random.choice(cluster[1][2:])

        alt_str = weighted_choice(ALTITUDE_PROFILES[range_class])

        # Mission status & edge cases
        if i < 4 and rot_code == "26-10":
            status = "Active"
            closed_str = ""
            flights = random.randint(1, 3)
            mins = flights * random.randint(dur_range[0], dur_range[1])
        elif i == 5 and rot_code == "26-10":
            status = "Pending"
            closed_str = ""
            flights = ""  # missing value test case
            mins = ""
        elif i == 6 and rot_code == "26-10":
            status = "Closed"
            closed_str = (report_dt + timedelta(hours=1)).strftime("%m/%d/%Y %I:%M %p")
            flights = 0  # explicit zero test case (scrubbed mission)
            mins = 0
        else:
            status = "Closed"
            flights = random.randint(flt_range[0], flt_range[1])
            avg_dur = random.randint(dur_range[0], dur_range[1])
            mins = flights * avg_dur
            close_dt = report_dt + timedelta(minutes=mins + random.randint(20, 120))
            closed_str = close_dt.strftime("%m/%d/%Y %I:%M %p")

        est_dur = f"{random.choice([1, 2, 3, 4, 6])} hrs"
        op_name, roster = random.choice(SYNTH_OPERATORS)
        oct_cs = random.choice(SYNTH_OCT)
        net = random.choice(["ZULU AIR", "OPS GRP NET", "AVN TAC 1", "BCT AIR NET", "OPFOR TAC"])
        tracker = f"SYN-{rot_code}-{1000 + i}" if random.random() > 0.15 else "N/A"
        phone = f"555-010-{1000 + (i % 900)}"
        note = ""
        if flights == 0:
            note = "Weather scrub - zero flights launched."
        elif alt_str in ("800-1100", "800-1200", "600-1400", "900-1200", "500-1600"):
            note = "Verify airspace coordination around 1000 ft MEDEVAC corridor."

        rows.append([
            status,
            report_dt.strftime("%m/%d/%Y %I:%M %p"),
            est_dur,
            closed_str,
            oct_cs,
            unit,
            net,
            ac_name,
            launch_kp,
            msn_kp,
            alt_str,
            tracker,
            op_name,
            roster,
            flights,
            mins,
            phone,
            note,
        ])

    out_path = os.path.join(OUT_DIR, f"Rotation_{rot_code}_Synthetic.csv")
    with open(out_path, "w", encoding="utf-8", newline="") as f:
        writer = csv.writer(f)
        writer.writerow(HEADERS)
        writer.writerows(rows)

    print(f"Wrote {len(rows)} rows -> {out_path}")
    return rows


def main():
    generate_rotation("26-09", "2026-07-19", 90, seed=2609, main_box_ratio=0.75)
    generate_rotation("26-10", "2026-08-23", 120, seed=2610, main_box_ratio=0.60)

    # Blank template CSV for 26-11
    tpl_path = os.path.join(OUT_DIR, "Rotation_26-11_Template_Blank.csv")
    with open(tpl_path, "w", encoding="utf-8", newline="") as f:
        writer = csv.writer(f)
        writer.writerow(HEADERS)
    print(f"Wrote blank template -> {tpl_path}")


if __name__ == "__main__":
    main()
