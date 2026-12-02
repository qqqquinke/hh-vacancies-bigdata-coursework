import csv
import json
import urllib.request

URL = "https://api.hh.ru/areas"
OUT = "dbt/hh_vacancies/seeds/hh_areas.csv"

req = urllib.request.Request(URL, headers={"User-Agent": "hh-vacancies-coursework/1.0"})
with urllib.request.urlopen(req) as resp:
    tree = json.load(resp)

rows = []

def walk(node, country, depth):
    rows.append({
        "area_id": node["id"],
        "area_name": node["name"],
        "parent_id": node["parent_id"] or "",
        "country_name": country,
        "depth": depth,
    })
    for child in node["areas"]:
        walk(child, country, depth + 1)

for top in tree:
    walk(top, top["name"], 0)

with open(OUT, "w", encoding="utf-8", newline="") as f:
    w = csv.DictWriter(f, fieldnames=["area_id", "area_name", "parent_id", "country_name", "depth"])
    w.writeheader()
    w.writerows(rows)

print("rows:", len(rows))
print("countries:", sorted({r["country_name"] for r in rows if r["depth"] == 0}))