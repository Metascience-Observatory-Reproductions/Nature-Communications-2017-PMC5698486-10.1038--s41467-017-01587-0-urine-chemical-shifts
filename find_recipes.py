"""Find, for every block of full-precision cells in the supplementary sheets, a recipe

    cell(row) = const + c1*u[o1 + k] + c2*u[o2 + k] + ...        (k = row - first_row)

where u is the stream of MATLAB's default generator (np.random.RandomState(5489).random_sample).

Method (numpy only, reads supplementary_values.csv and sheets.csv):
  1. A block is a maximal run of rows in which every value column of the sheet (B-E in Supplementary
     Data 2, B-C in Data 3 and 4) is printed with 10 or more decimals (the 15-significant-digit
     cells; the other cells of Data 3 and 4 are printed with 4 decimals).
  2. For each column of a block: correlate it with every window of the first 100,000 stream values
     (FFT), take the best window, fit by least squares, correlate the residual with every window,
     and so on (at most 6 terms) until the residual is below 3e-13.
  3. Round the coefficients to the fewest decimals (3 to 12) that still reproduce every cell to
     within TOL of the published value.
A block column that does not converge, or whose rounded recipe misses a cell, gets no recipe and is
listed in unexplained_blocks.csv. Output: recipes.csv (one row per reproduced block column).
Takes about two minutes.
"""
import csv
import math
from pathlib import Path

import numpy as np

HERE = Path(__file__).resolve().parent
TOL = 2e-14          # two units of the 14th decimal (cells carry 15 significant digits)
LSTREAM, NFFT, MAXTERMS = 100000, 1 << 18, 6
S = np.random.RandomState(5489).random_sample(LSTREAM)
FS = np.fft.rfft(S, NFFT)
CS, CS2 = np.concatenate([[0], np.cumsum(S)]), np.concatenate([[0], np.cumsum(S * S)])


def best_window(x):
    n = len(x)
    if x.std() == 0:
        return None
    z = (x - x.mean()) / x.std()
    c = np.fft.irfft(FS * np.fft.rfft(z[::-1], NFFT), NFFT)[n - 1:LSTREAM]
    k = np.arange(LSTREAM - n + 1)
    m = (CS[k + n] - CS[k]) / n
    v = (CS2[k + n] - CS2[k]) / n - m * m
    r = c / (n * np.sqrt(np.maximum(v, 1e-30)))
    return int(np.argmax(np.abs(r)))


def greedy(v):
    n, offs, res = len(v), [], v - v.mean()
    for _ in range(MAXTERMS):
        o = best_window(res)
        if o is None or o in offs:
            break
        offs.append(o)
        X = np.column_stack([np.ones(n)] + [S[x:x + n] for x in offs])
        co = np.linalg.lstsq(X, v, rcond=None)[0]
        res = v - X @ co
        if np.abs(res).max() < 3e-13:
            return offs, co
    return offs, None


def tol(x):
    return TOL


def main():
    sheets = list(csv.DictReader(open(HERE / "sheets.csv", encoding="utf-8")))
    cell, text = {}, {}
    for r in csv.DictReader(open(HERE / "supplementary_values.csv")):
        k = (int(r["sheet_id"]), int(r["col"]), int(r["row"]))
        cell[k] = float(r["value"])
        text[k] = r["value"]

    def full(k):
        t = text.get(k)
        return t is not None and "." in t and len(t.split(".")[1].replace("e", "x")) >= 10

    recipes, unexplained = [], []
    for sh in sheets:
        sid = int(sh["sheet_id"])
        cols = [2, 3, 4, 5] if sh["file"] == "MOESM4" else [2, 3]
        maxrow = max([k[2] for k in cell if k[0] == sid] + [0])
        run = []
        for row in range(1, maxrow + 2):
            if row <= maxrow and all(full((sid, c, row)) for c in cols):
                run.append(row)
                continue
            if len(run) >= 8:
                r0, r1 = run[0], run[-1]
                for c in cols:
                    v = np.array([cell[(sid, c, r)] for r in range(r0, r1 + 1)])
                    offs, co = greedy(v)
                    ok = False
                    if co is not None:
                        X = np.column_stack([np.ones(len(v))] + [S[o:o + len(v)] for o in offs])
                        for dec in range(3, 13):
                            cr = np.round(co, dec)
                            if np.abs(X @ cr - v).max() <= TOL:
                                ok = True
                                break
                    if ok:
                        recipes.append([sid, c, r0, r1, repr(float(cr[0]))] +
                                       [x for o, b in zip(offs, cr[1:]) for x in (repr(float(b)), o)])
                    else:
                        unexplained.append([sid, c, r0, r1, len(v), " ".join(map(str, offs))])
            run = []
    width = 1 + 2 * MAXTERMS
    with open(HERE / "recipes.csv", "w", newline="") as fh:
        w = csv.writer(fh)
        w.writerow(["sheet_id", "col", "row0", "row1", "const"] + [f"{p}{i}" for i in range(1, 5) for p in ("c", "o")])
        for r in recipes:
            r = r + [0] * (5 + 8 - len(r))      # unused terms: coefficient 0, offset 0
            assert len(r) == 13, r
            w.writerow(r)
    with open(HERE / "unexplained_blocks.csv", "w", newline="") as fh:
        w = csv.writer(fh)
        w.writerow(["sheet_id", "col", "row0", "row1", "n", "best_windows_tried"])
        w.writerows(unexplained)
    print(f"{len(recipes)} block columns with a recipe, {len(unexplained)} full-precision block columns without")


if __name__ == "__main__":
    main()
