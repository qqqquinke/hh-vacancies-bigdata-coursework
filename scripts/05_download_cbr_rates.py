import csv
import urllib.request
import xml.etree.ElementTree as ET

OUT = "dbt/hh_vacancies/seeds/cbr_rates.csv"
CODES = {
    "R01235": "USD",
    "R01239": "EUR",
    "R01335": "KZT",
    "R01720": "UAH",
    "R01090": "BYR",
    "R01090B": "BYN",
}

rows = []
for cbr_id, iso in CODES.items():
    for year in range(2006, 2021):
        url = (
            "https://www.cbr.ru/scripts/XML_dynamic.asp"
            f"?date_req1=01/01/{year}&date_req2=31/12/{year}&VAL_NM_RQ={cbr_id}"
        )
        req = urllib.request.Request(url, headers={"User-Agent": "hh-vacancies-coursework/1.0"})
        with urllib.request.urlopen(req) as resp:
            root = ET.fromstring(resp.read())
        for rec in root.findall("Record"):
            d, m, y = rec.get("Date").split(".")
            nominal = int(rec.findtext("Nominal"))
            value = float(rec.findtext("Value").replace(",", "."))
            rows.append({
                "rate_date": f"{y}-{m}-{d}",
                "currency": iso,
                "nominal": nominal,
                "value": value,
                "rub_per_unit": value / nominal,
            })
    print(iso, "done, total rows:", len(rows))

with open(OUT, "w", encoding="utf-8", newline="") as f:
    w = csv.DictWriter(f, fieldnames=["rate_date", "currency", "nominal", "value", "rub_per_unit"])
    w.writeheader()
    w.writerows(rows)