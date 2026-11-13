"""Regenerate the chemical-shift tables of PMC5698486 from MATLAB's default random stream.

Paper: Takis P. G., Schafer H., Spraul M., Luchinat C. "Deconvoluting interrelationships between
concentrations and chemical shifts in urine provides a powerful analysis tool". Nature
Communications 2017; 8: 1662. https://doi.org/10.1038/s41467-017-01587-0

Inputs (all committed):
  supplementary_values.csv   every numeric cell of columns B-E of every sheet of Supplementary
                             Data 2, 3 and 4 (sheet_id, col, row, value); sheets.csv names the sheets
  recipes.csv                one row per reproduced block of cells: first/last Excel row, a constant
                             and up to four (coefficient, stream offset) terms

MATLAB's `rand` at startup (equivalently `rng('default')`) is the Mersenne Twister seeded with
5489, and each double is built from two 32-bit outputs exactly as NumPy's legacy
`RandomState.random_sample` builds it, so u = np.random.RandomState(5489).random_sample(N) is
MATLAB's `rand(N,1)` in a fresh session. `replay.m` is the MATLAB/Octave version.

For every recipe row, with k = 0 .. row1-row0:
    generated[row0 + k] = const + c1*u[o1 + k] + c2*u[o2 + k] + c3*u[o3 + k] + c4*u[o4 + k]
(terms with c = 0 are unused). A cell is reproduced when |published - generated| <= TOL.

Run:  python replay.py      (needs only numpy; writes compare.csv and summary_by_block.csv; exits non-zero on any mismatch)
"""
import csv
import sys
from collections import defaultdict
from pathlib import Path

import numpy as np

HERE = Path(__file__).resolve().parent
TOL = 2e-14          # two units of the 14th decimal: the cells carry 15 significant digits
COL = "ABCDEF"

sheets = {int(r["sheet_id"]): r for r in csv.DictReader(open(HERE / "sheets.csv", encoding="utf-8"))}
published = {}
for r in csv.DictReader(open(HERE / "supplementary_values.csv")):
    published[(int(r["sheet_id"]), int(r["col"]), int(r["row"]))] = float(r["value"])
recipes = list(csv.DictReader(open(HERE / "recipes.csv")))

nstream = max(int(r[f"o{j}"]) + int(r["row1"]) - int(r["row0"]) + 1 for r in recipes for j in range(1, 5))
u = np.random.RandomState(5489).random_sample(nstream)     # MATLAB: rng('default'); u = rand(nstream,1)

rows_out, blocks_out, per_file = [], [], defaultdict(lambda: [0, 0, 0, 0.0, 0])   # blocks, cells, ok, max|diff|, last-digit exact
for r in recipes:
    sid, col, r0, r1 = int(r["sheet_id"]), int(r["col"]), int(r["row0"]), int(r["row1"])
    n = r1 - r0 + 1
    gen = np.full(n, float(r["const"]))
    for j in range(1, 5):
        gen = gen + float(r[f"c{j}"]) * u[int(r[f"o{j}"]):int(r[f"o{j}"]) + n]
    pub = np.array([published[(sid, col, r0 + k)] for k in range(n)])
    d = pub - gen
    st = per_file[sheets[sid]["file"]]
    st[0] += 1
    st[1] += n
    st[2] += int((np.abs(d) <= TOL).sum())
    st[3] = max(st[3], float(np.abs(d).max()))
    st[4] += sum(float(f"{g:.15g}") == p for g, p in zip(gen, pub))
    terms = "".join(f" {'-' if float(r[f'c{j}']) < 0 else '+'} {abs(float(r[f'c{j}'])):g}*u[{int(r[f'o{j}'])}:{int(r[f'o{j}']) + n}]"
                    for j in range(1, 5) if float(r[f"c{j}"]) != 0)
    blocks_out.append([sheets[sid]["file"], sheets[sid]["sheet"], COL[col - 1], r0, r1, n, f"{float(r['const']):g}{terms}",
                       f"{np.abs(d).max():.2e}"])
    for k in range(n):
        rows_out.append([sheets[sid]["file"], sheets[sid]["sheet"], f"{COL[col - 1]}{r0 + k}",
                         repr(float(pub[k])), repr(float(gen[k])), "0" if d[k] == 0 else f"{d[k]:.2e}"])

with open(HERE / "compare.csv", "w", newline="", encoding="utf-8") as f:
    w = csv.writer(f)
    w.writerow(["file", "sheet", "cell", "published", "generated", "diff"])
    w.writerows(rows_out)

with open(HERE / "summary_by_block.csv", "w", newline="", encoding="utf-8") as f:
    w = csv.writer(f)
    w.writerow(["file", "sheet", "column", "first_row", "last_row", "cells", "recipe (u = MATLAB rand stream, 0-based)", "max_abs_diff"])
    w.writerows(blocks_out)

names = {"MOESM4": "Suppl. Data 2", "MOESM5": "Suppl. Data 3", "MOESM6": "Suppl. Data 4"}
print(f"{'file':>14} | block columns | cells | reproduced | max |diff| | equal to 15 sig. digits")
for f in ("MOESM4", "MOESM5", "MOESM6"):
    b, n, ok, mx, ex = per_file[f]
    print(f"{names[f]:>14} | {b:>13} | {n:>5} | {ok:>10} | {mx:9.1e} | {ex:>5}")
tot_n = sum(v[1] for v in per_file.values())
tot_ok = sum(v[2] for v in per_file.values())
print("\nfirst cells, published vs generated:")
for row in rows_out[:3]:
    print(f"  {row[0]} [{row[1]}] {row[2]}: {row[3]}  {row[4]}")
print(f"\n{tot_ok} of {tot_n} cells reproduced (tolerance {TOL:g} ppm) in {sum(v[0] for v in per_file.values())} "
      f"block columns of {len(sheets)} sheets.")
sys.exit(0 if tot_ok == tot_n else 1)
