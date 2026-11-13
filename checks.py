"""Consistency checks on the supplementary tables of PMC5698486 that need no random-number generator.

Reads sheets.csv, supplementary_values.csv and recipes.csv (the recipes are used only to say which
cells replay.py reproduces). Needs numpy only. Prints numbered results; nothing here changes
compare.csv.

  Suppl. Data 2 = MOESM4: 50 spin systems x 40 artificial urine samples; columns B (observed) and
                  C, D, E (three predictions)
  Suppl. Data 3 = MOESM5: 89 sheets x 120 real urine samples; B predicted, C observed
  Suppl. Data 4 = MOESM6: 89 sheets, spectra from earlier studies; B predicted, C observed
"""
import csv
import itertools
from collections import defaultdict
from pathlib import Path

import numpy as np

HERE = Path(__file__).resolve().parent
sheets = {int(r["sheet_id"]): r for r in csv.DictReader(open(HERE / "sheets.csv", encoding="utf-8"))}
cell, text = {}, {}
for r in csv.DictReader(open(HERE / "supplementary_values.csv")):
    k = (int(r["sheet_id"]), int(r["col"]), int(r["row"]))
    cell[k], text[k] = float(r["value"]), r["value"]
recipes = list(csv.DictReader(open(HERE / "recipes.csv")))
by_file = defaultdict(list)
for sid, s in sheets.items():
    by_file[s["file"]].append(sid)


def decimals(k):
    t = text[k]
    return len(t.split(".")[1]) if "." in t else 0


def column(sid, c, r0, r1):
    return np.array([cell[(sid, c, r)] for r in range(r0, r1 + 1)])


# cells covered by a recipe, per (sheet, column)
covered = defaultdict(set)
first_term = {}
for r in recipes:
    sid, c = int(r["sheet_id"]), int(r["col"])
    covered[(sid, c)].update(range(int(r["row0"]), int(r["row1"]) + 1))
    first_term[(sid, c)] = (int(r["o1"]), float(r["c1"]), int(r["row0"]), int(r["row1"]))

print("1. Counts against the totals the paper states")
n_d2 = len(by_file["MOESM4"])
c3 = sum(1 for k in cell if sheets[k[0]]["file"] == "MOESM5" and k[1] == 3)
c4 = sum(1 for k in cell if sheets[k[0]]["file"] == "MOESM6" and k[1] == 2)
c4b = sum(1 for k in cell if sheets[k[0]]["file"] == "MOESM6" and k[1] == 3)
print(f"   Data 2: {n_d2} sheets (paper: 'Fifty delta values' in 40 samples); observed cells "
      f"{sum(1 for k in cell if sheets[k[0]]['file'] == 'MOESM4' and k[1] == 2)} = {n_d2} x 40")
print(f"   Data 3: {c3} observed (column C) cells in {len(by_file['MOESM5'])} sheets "
      f"(paper: '11,280 chemical shifts that were measured', 94 x 120)")
print(f"   Data 4: {c4} predicted (column B) and {c4b} observed (column C) cells in "
      f"{len(by_file['MOESM6'])} sheets (paper: 28,983 signals)")

print("\n2. Printed precision (cells with 10 or more decimals are 15-significant-digit numbers)")
for f, name in (("MOESM4", "Data 2"), ("MOESM5", "Data 3"), ("MOESM6", "Data 4")):
    for c, cn in ((2, "B"), (3, "C")):
        ks = [k for k in cell if sheets[k[0]]["file"] == f and k[1] == c]
        nfull = sum(decimals(k) >= 10 for k in ks)
        ncov = sum(len(covered.get((sid, c), ())) for sid in by_file[f])
        print(f"   {name} column {cn}: {nfull} of {len(ks)} cells have 10+ decimals; {ncov} of them are reproduced by replay.py")
d4 = [k for k in cell if sheets[k[0]]["file"] == "MOESM6" and k[1] == 2]
sid_ala = next(s for s in by_file["MOESM6"] if sheets[s]["sheet"] == "L-alanine H6 (d)")
rows_ala = sorted(k[2] for k in d4 if k[0] == sid_ala)
cut = next(r for r in rows_ala if decimals((sid_ala, 2, r)) >= 10)
print(f"   Data 4, sheet L-alanine H6 (d): column B has 4 decimals in rows 2-{cut - 1} and 15 digits from row {cut}; "
      f"column C has 15 digits throughout")

print("\n3. Different spin systems whose 'observed' columns start at the same stream offset")
groups = defaultdict(list)
for (sid, c), (o, b, r0, r1) in first_term.items():
    obs_col = 2 if sheets[sid]["file"] == "MOESM4" else 3
    if c == obs_col and (r1 - r0 + 1) >= 40:
        groups[(sheets[sid]["file"], o)].append(sid)
exact, near = [], []
for (f, o), sids in sorted(groups.items()):
    for a, b in itertools.combinations(sids, 2):
        c = 2 if f == "MOESM4" else 3
        common = sorted(set(covered[(a, c)]) & set(covered[(b, c)]))
        x = np.array([cell[(a, c, r)] for r in common])
        y = np.array([cell[(b, c, r)] for r in common])
        r = np.corrcoef(x, y)[0, 1]
        line = (f"   {f} offset {o}: {sheets[a]['sheet'].strip()} vs {sheets[b]['sheet'].strip()}: "
                f"r = {r:+.6f} over {len(common)} samples")
        (exact if abs(r) > 0.999999 else near).append(line)
print(f"   {len(exact)} pairs of different metabolites with |r| = 1.000000 (same draws, different affine map):")
print("\n".join(exact))
print(f"   {len(near)} pairs with |r| between 0.91 and 1 (the second spin system of a metabolite adds one more draw):")
print("\n".join(near))

print("\n4. Do the observed shifts of different spin systems move together across samples?")
rng = np.random.default_rng(1)
for nn in (40, 120):
    null = np.median([abs(np.corrcoef(rng.random(nn), rng.random(nn))[0, 1]) for _ in range(5000)])
    print(f"   null: median |r| of two independent uniform samples of {nn} = {null:.2f}")
def median_abs_r(cols):
    rs = [abs(np.corrcoef(x, y)[0, 1]) for x, y in itertools.combinations(cols, 2) if not np.array_equal(x, y)
          and abs(np.corrcoef(x, y)[0, 1]) < 0.999999]
    return np.median(rs), len(rs)
gen2 = [column(s, 2, 3, 42) for s in by_file["MOESM4"] if (s, 2) in covered and len(covered[(s, 2)]) == 40]
m, n = median_abs_r(gen2)
print(f"   Data 2 observed columns that replay.py reproduces ({len(gen2)} sheets, {n} pairs): median |r| = {m:.2f}")
real3, gen3 = [], []
for s in by_file["MOESM5"]:
    rows = list(range(2, 122))
    if all((s, 3, r) in cell for r in rows):
        (gen3 if len(covered.get((s, 3), ())) == 120 else real3).append(column(s, 3, 2, 121))
m, n = median_abs_r(real3)
print(f"   Data 3 observed columns that replay.py does not reproduce ({len(real3)} sheets, {n} pairs): median |r| = {m:.2f}")
m, n = median_abs_r(gen3)
print(f"   Data 3 observed columns that replay.py reproduces ({len(gen3)} sheets, {n} pairs): median |r| = {m:.2f}")

print("\n5. Shape of (prediction - observation): largest deviation from the mean in units of the sd\n"
      "   (a uniform error is bounded: about 1.7-1.9 in samples of this size; a Gaussian or heavy-tailed one reaches 2.5 and more)")
zmax = defaultdict(list)
for s in by_file["MOESM4"]:
    B = column(s, 2, 3, 42)
    for c, cn in ((3, "C"), (4, "D"), (5, "E")):
        e = column(s, c, 3, 42) - B
        if len(covered.get((s, c), ())) == 40 and len(covered.get((s, 2), ())) == 40 and e.std() > 0:
            zmax[cn].append(np.abs(e - e.mean()).max() / e.std())
for cn, v in zmax.items():
    print(f"   column {cn}: {len(v)} sheets, max |e-mean|/sd: median {np.median(v):.2f}, largest {max(v):.2f}")
zr = []
for s in by_file["MOESM5"]:
    rows = list(range(2, 122))
    if all((s, 3, r) in cell for r in rows) and len(covered.get((s, 3), ())) < 120 and decimals((s, 3, 2)) <= 5:
        e = column(s, 2, 2, 121) - column(s, 3, 2, 121)
        zr.append(np.abs(e - e.mean()).max() / e.std())
print(f"   Data 3, real urine sheets with 4-decimal observed values: {len(zr)} sheets, median {np.median(zr):.2f}, "
      f"smallest {min(zr):.2f}, largest {max(zr):.2f}")
zg = []
for s in by_file["MOESM5"]:
    if len(covered.get((s, 3), ())) == 120:
        e = column(s, 2, 2, 121) - column(s, 3, 2, 121)
        zg.append(np.abs(e - e.mean()).max() / e.std())
print(f"   Data 3, sheets that replay.py reproduces: {len(zg)} sheets, median {np.median(zg):.2f}, largest {max(zg):.2f}")

print("\n6. The Methods state an error maximum of ±0.0002 ppm for the navigator-based predictions, except histidine and\n"
      "   3-methylhistidine ±0.0007 ppm, citing panels c, f, l, o, r of Suppl. Fig. 2 (so it may not cover every sheet)")
over = []
for s in by_file["MOESM4"]:
    d = np.abs(column(s, 4, 3, 42) - column(s, 2, 3, 42)).max()
    if d > 0.0002:
        over.append((sheets[s]["sheet"].strip(), d))
print(f"   column D minus column B: max |difference| exceeds 0.0002 in {len(over)} of {n_d2} sheets: "
      + "; ".join(f"{n} {d:.5f}" for n, d in sorted(over, key=lambda t: -t[1])))

print("\n7. Identical prediction columns in Data 2 (two different prediction routes, same 15-digit numbers)")
same = []
for s in by_file["MOESM4"]:
    for (a, an), (b, bn) in itertools.combinations(((3, "C"), (4, "D"), (5, "E")), 2):
        if np.array_equal(column(s, a, 3, 42), column(s, b, 3, 42)):
            same.append(f"{sheets[s]['sheet'].strip()} ({an}={bn})")
print(f"   {len(same)} sheets: " + "; ".join(same))

print("\n8. The paper: 'All linear regressions show R values of 98.8 or better' (Data 3, real urine)")
rs = []
for s in by_file["MOESM5"]:
    rows = sorted(r for (ss, c, r) in cell if ss == s and c == 2 and (s, 3, r) in cell)
    if len(rows) > 5:
        rs.append((np.corrcoef([cell[(s, 2, r)] for r in rows], [cell[(s, 3, r)] for r in rows])[0, 1],
                   sheets[s]["sheet"].strip()))
rs.sort()
print(f"   Pearson r between columns B and C: smallest {rs[0][0]:.4f} ({rs[0][1]}), median {np.median([x[0] for x in rs]):.4f}; "
      f"{sum(x[0] < 0.988 for x in rs)} of {len(rs)} sheets are below 0.988 "
      "(the sentence may refer to a different regression)")

print("\n9. Where the recipes sit in the stream (offsets are 0-based positions of MATLAB's rand sequence)")
for f, step in (("MOESM4", 40), ("MOESM5", 120), ("MOESM6", None)):
    offs, spans = [], []
    for r in recipes:
        if sheets[int(r["sheet_id"])]["file"] != f:
            continue
        n = int(r["row1"]) - int(r["row0"]) + 1
        for j in range(1, 5):
            if float(r[f"c{j}"]) != 0:
                offs.append(int(r[f"o{j}"]))
                spans.append((int(r[f"o{j}"]), int(r[f"o{j}"]) + n))
    msg = f"   {f}: {len(offs)} windows from offset {min(offs)} to {max(s[1] for s in spans) - 1}"
    if step:
        msg += f"; {sum(o % step == 0 for o in offs)} of them start at a multiple of {step} (the number of samples)"
    print(msg)

print("\n10. Data 2 columns with a partial recipe (unexplained_blocks.csv): residual after the first two windows")
u = np.random.RandomState(5489).random_sample(20000)
for r in csv.DictReader(open(HERE / "unexplained_blocks.csv")):
    sid, c = int(r["sheet_id"]), int(r["col"])
    if sheets[sid]["file"] != "MOESM4" or "methylhistidine" in sheets[sid]["sheet"]:
        continue
    r0, r1 = int(r["row0"]), int(r["row1"])
    offs = [int(x) for x in r["best_windows_tried"].split()[:2]]
    v = column(sid, c, r0, r1)
    X = np.column_stack([np.ones(len(v))] + [u[o:o + len(v)] for o in offs])
    res = v - X @ np.linalg.lstsq(X, v, rcond=None)[0]
    print(f"   {sheets[sid]['sheet']} column {'BCDE'[c - 2]}: windows {offs}, largest residual {np.abs(res).max():.1e} ppm")
