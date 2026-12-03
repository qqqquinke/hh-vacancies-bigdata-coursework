import urllib.request
import xml.etree.ElementTree as ET

URL = "https://www.cbr.ru/scripts/XML_valFull.asp"
with urllib.request.urlopen(URL) as resp:
    root = ET.fromstring(resp.read())

want = {"USD", "EUR", "KZT", "UAH", "BYR", "BYN"}
for item in root.findall("Item"):
    iso = (item.findtext("ISO_Char_Code") or "").strip()
    if iso in want:
        print(item.get("ID"), iso, item.findtext("Nominal"), item.findtext("Name"))