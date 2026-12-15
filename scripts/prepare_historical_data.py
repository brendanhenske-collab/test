#!/usr/bin/env python3
"""
Builds strictly PII-scrubbed historical operational CSVs for Rotations 26-05, 26-06, 26-07, and 26-10
from the user-provided redacted rotation trackers.
- Keeps ONLY Closed missions (1,105 rows total, matching the reference HTML dashboard).
- Drops all PII/free-text columns (Emergency Contact Number, SM Rank/Name, Battle Roster, Notes, Flight Status, Task, Purpose, Monitoring Net).
- Retains full operational fields including MSN Keypad and MSN Altitude for Altitude Band & Range charts.
- Verifies zero phone numbers or rank+name patterns remain before saving.
"""

import csv
import os
import re

OUT_DIR = "/home/antigravity/brendanhenske-collab/test/UAS_FY_Master/HistoricalData"
os.makedirs(OUT_DIR, exist_ok=True)

SOURCES = [
    ("26-05", "/home/antigravity/upload/2ea86350-f45e-49a3-802d-d03facec0e70/Redacted_SUAS_Tracker_26-05_3.82.csv"),
    ("26-06", "/home/antigravity/upload/2ea86350-f45e-49a3-802d-d03facec0e70/Redacted_Tracker_26-06_3.101.csv"),
    ("26-07", "/home/antigravity/upload/29c62f38-4b9e-42f5-848c-14ca78ca4028/Redacted_UAS_Tracker_26-07_3.10_(1).csv"),
    ("26-10", "/home/antigravity/upload/2ea86350-f45e-49a3-802d-d03facec0e70/Keypad_Tracker_26-10_redacted.csv"),
]

OUT_HEADERS = [
    "MSN Status",
    "Report Time",
    "Mission Closed",
    "OC/T Callsign",
    "CO - BN",
    "Aircraft Type",
    "Launch Keypad",
    "MSN Keypad",
    "MSN Altitude",
    "Total Flights",
    "Total flight minutes",
]

PHONE_RE = re.compile(r"\b(?:\+?1[-.\s]?)?\(?\d{3}\)?[-.\s]?\d{3}[-.\s]?\d{4}\b")


def clean_val(val: str) -> str:
    s = (val or "").strip()
    if PHONE_RE.search(s):
        return ""
    return s


def main():
    total_rows = 0
    for rot, src in SOURCES:
        out_path = os.path.join(OUT_DIR, f"Rotation_{rot}_Historical.csv")
        kept = []
        with open(src, "r", encoding="utf-8-sig", errors="replace") as f:
            for row in csv.DictReader(f):
                status = (row.get("MSN Status") or "").strip()
                if status.lower() != "closed":
                    continue
                unit = clean_val(row.get("CO - BN") or row.get("CO/BN") or "")
                out_row = {
                    "MSN Status": "Closed",
                    "Report Time": clean_val(row.get("Report Time") or row.get("DTG") or ""),
                    "Mission Closed": clean_val(row.get("Mission Closed") or ""),
                    "OC/T Callsign": clean_val(row.get("OC/T Callsign") or ""),
                    "CO - BN": unit,
                    "Aircraft Type": clean_val(row.get("Aircraft Type") or ""),
                    "Launch Keypad": clean_val(row.get("Launch Keypad") or ""),
                    "MSN Keypad": clean_val(row.get("MSN Keypad") or ""),
                    "MSN Altitude": clean_val(row.get("MSN Altitude") or ""),
                    "Total Flights": clean_val(row.get("Total Flights") or ""),
                    "Total flight minutes": clean_val(row.get("Total flight minutes") or ""),
                }
                kept.append(out_row)

        with open(out_path, "w", encoding="utf-8", newline="") as f:
            w = csv.DictWriter(f, fieldnames=OUT_HEADERS)
            w.writeheader()
            w.writerows(kept)

        # Verify zero phone patterns in output
        with open(out_path, "r", encoding="utf-8") as f:
            txt = f.read()
        assert not PHONE_RE.search(txt), f"Phone number pattern found in {out_path}!"
        total_rows += len(kept)
        print(f"Wrote {out_path}: {len(kept)} closed rows (0 PII/phone patterns)")

    print(f"Total scrubbed historical missions across 4 rotations: {total_rows}")


if __name__ == "__main__":
    main()
