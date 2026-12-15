#!/usr/bin/env python3
"""
Fetches real daily Fort Polk / JRTC (31.045 N, -93.192 W; near KPOE Polk AAF)
weather observations from the public, zero-API-key Open-Meteo Archive API
for FY26 (2026-03-01 through 2026-09-30) and writes a clean offline baseline CSV:
  UAS_FY_Master/HistoricalData/FortPolk_Weather_FY26.csv

Units (aviation standard):
  - Precipitation: inches
  - Sustained Wind Max (10m): knots
  - Wind Gusts Max (10m): knots
  - Temperature Max/Min: degrees F
"""

import csv
import json
import os
import urllib.request

REPO_ROOT = "/home/antigravity/brendanhenske-collab/test"
OUT_CSV = os.path.join(REPO_ROOT, "UAS_FY_Master", "HistoricalData", "FortPolk_Weather_FY26.csv")

URL = (
    "https://archive-api.open-meteo.com/v1/archive"
    "?latitude=31.045&longitude=-93.192"
    "&start_date=2026-03-01&end_date=2026-09-30"
    "&daily=precipitation_sum,rain_sum,wind_speed_10m_max,wind_gusts_10m_max,"
    "temperature_2m_max,temperature_2m_min,weather_code"
    "&wind_speed_unit=kn&precipitation_unit=inch&temperature_unit=fahrenheit"
    "&timezone=America%2FChicago"
)


def wmo_label(code):
    if code is None:
        return "Unknown"
    c = int(code)
    if c == 0:
        return "Clear Sky"
    if c in (1, 2, 3):
        return "Partly Cloudy / Overcast"
    if c in (45, 48):
        return "Fog / Mist"
    if c in (51, 53, 55, 56, 57):
        return "Drizzle"
    if c in (61, 63, 65, 66, 67):
        return "Rain"
    if c in (80, 81, 82):
        return "Rain Showers"
    if c in (95, 96, 99):
        return "Thunderstorm"
    return f"WMO {c}"


def main():
    req = urllib.request.Request(URL, headers={"User-Agent": "UAS-FY-Master/1.0"})
    with urllib.request.urlopen(req, timeout=20) as resp:
        data = json.loads(resp.read().decode("utf-8"))

    daily = data["daily"]
    times = daily["time"]
    precips = daily["precipitation_sum"]
    rains = daily["rain_sum"]
    winds = daily["wind_speed_10m_max"]
    gusts = daily["wind_gusts_10m_max"]
    tmaxs = daily["temperature_2m_max"]
    tmins = daily["temperature_2m_min"]
    wmos = daily["weather_code"]

    os.makedirs(os.path.dirname(OUT_CSV), exist_ok=True)
    with open(OUT_CSV, "w", encoding="utf-8", newline="") as f:
        w = csv.writer(f)
        w.writerow([
            "Weather_Date",
            "Precip_In",
            "Rain_In",
            "Wind_Max_kt",
            "Wind_Gust_kt",
            "Temp_Max_F",
            "Temp_Min_F",
            "WMO_Code",
            "Weather_Desc",
        ])
        for i in range(len(times)):
            w.writerow([
                times[i],
                "" if precips[i] is None else f"{precips[i]:.3f}",
                "" if rains[i] is None else f"{rains[i]:.3f}",
                "" if winds[i] is None else f"{winds[i]:.1f}",
                "" if gusts[i] is None else f"{gusts[i]:.1f}",
                "" if tmaxs[i] is None else f"{tmaxs[i]:.1f}",
                "" if tmins[i] is None else f"{tmins[i]:.1f}",
                "" if wmos[i] is None else int(wmos[i]),
                wmo_label(wmos[i]),
            ])

    print(f"Wrote {len(times)} daily Fort Polk weather rows to {OUT_CSV}")


if __name__ == "__main__":
    main()
