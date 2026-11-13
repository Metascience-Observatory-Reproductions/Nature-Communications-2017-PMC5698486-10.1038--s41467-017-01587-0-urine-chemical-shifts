"""Transcribe the three supplementary workbooks of PMC5698486 into two plain CSV files.

Needs the workbooks in sources/ (downloaded from the PMC Open Access bucket, not redistributed)
and openpyxl. The outputs are committed, so replay.py and checks.py do not need this script.

  sheets.csv                 sheet_id, file, sheet, header_B .. header_E (the paper's own column
                             headers, with the row-2 sub-headers of Supplementary Data 2 appended)
  supplementary_values.csv   sheet_id, col, row, value: every numeric cell of columns B-E of every
                             sheet, as stored in the workbook (col 2 = B ... 5 = E; row = Excel row)

file ids used throughout: MOESM4 = Supplementary Data 2 (40 artificial urine samples),
MOESM5 = Supplementary Data 3 (120 real urine samples), MOESM6 = Supplementary Data 4 (1600 spectra
from earlier studies).
"""
import csv
import warnings
from pathlib import Path

import openpyxl

warnings.filterwarnings("ignore")
HERE = Path(__file__).resolve().parent
FILES = ["MOESM4", "MOESM5", "MOESM6"]


def text(v):
    return " ".join(str(v).split()) if isinstance(v, str) else ""


sheets, values = [], []
for f in FILES:
    wb = openpyxl.load_workbook(HERE / "sources" / f"41467_2017_1587_{f}_ESM.xlsx", data_only=True)
    for ws in wb.worksheets:
        sid = len(sheets)
        rows = list(ws.iter_rows(values_only=True))
        # header rows: the rows above the first numeric sample number in column A
        first = next((i for i, r in enumerate(rows) if isinstance(r[0], (int, float))), 2)
        hdr = ["", "", "", ""]
        carry = ""
        for c in range(1, 5):
            parts = []
            for r in rows[:first]:
                t = text(r[c]) if len(r) > c else ""
                if t and not t.startswith("Supplementary data"):
                    parts.append(t)
            hdr[c - 1] = " | ".join(parts)
        # the 'Predicted' header spans C-E in Supplementary Data 2 (merged cell): carry it right
        if f == "MOESM4":
            for c in (2, 3):
                if hdr[c] and not hdr[c].startswith("Predicted"):
                    hdr[c] = text(rows[0][2]) + " | " + hdr[c]
        sheets.append([sid, f, ws.title] + hdr)
        for i, r in enumerate(rows, start=1):
            for c in range(1, 5):
                v = r[c] if len(r) > c else None
                if isinstance(v, (int, float)) and not isinstance(v, bool):
                    values.append([sid, c + 1, i, repr(float(v))])

with open(HERE / "sheets.csv", "w", newline="", encoding="utf-8") as fh:
    w = csv.writer(fh)
    w.writerow(["sheet_id", "file", "sheet", "header_B", "header_C", "header_D", "header_E"])
    w.writerows(sheets)
with open(HERE / "supplementary_values.csv", "w", newline="") as fh:
    w = csv.writer(fh)
    w.writerow(["sheet_id", "col", "row", "value"])
    w.writerows(values)
print(f"{len(sheets)} sheets, {len(values)} numeric cells")
