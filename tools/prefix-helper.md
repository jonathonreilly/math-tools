---
name: Resetting prefix discrepancy with a unit-weight helper
does: Force two blocks of assignments by combining one-sided discrepancy bounds with an integer reset.
use_when: An adversary can assign outside fractional support and the desired obstruction is barely above one.
kind: counterexample
field: Discrepancy theory
status: proved
checked: CHECKED by Codex via an independent Lean prefix search and a feasible assignment in work/Checks.lean
source: https://doi.org/10.5281/zenodo.25657651 pp. 3–5 Table 1 and Lemmas 2.1–2.4
found: 2026-12-26
---

## Statement

**PROVED.** For shares summing to one per job and \(0<d_{ij}\le1\), charge machine \(i\) the prefix sum of \(d_{ij}(x_{ij}-1_{\sigma(j)=i})\). The following three-machine instance has minimum possible maximum absolute prefix charge **exactly** \(201/200\). **CHECKED** the upper witness as well as the lower bound. All jobs allow any machine \(A,B,H\).

Use thousandths for every entry below. Start with shares \((529,471,0)\), weights \((1000,1000,1)\). In a pair \((p,q)\) on primary \(i\), give it shares \(p,q\), weights \(p,1000\). Helper \(H\) gets the complementary shares and both weights 1000. The remaining machine has zero shares and weights 1. Use three pairs on \(A\), \((690,304),(625,375),(500,500)\). Insert one job of shares \((11,0,989)\) and weights \((1000,1,1000)\). Finish with pairs on \(B\), \((736,254),(695,305),(625,375),(500,500)\).

## Why it works

**PROVED.** Assume all absolute charges stay strictly below \(1.005\). For a pair with incoming lower bounds \(a,h\), put \(u=p/1000,v=q/1000\). If \(a+u^2\) and \(h+2-u-v\) both reach \(1.005\), the choices must be \(i,H\), giving bounds \(a+u^2-u+v,\ h+1-u-v\). Skipping \(A\) initially starts at \((.529,-.001)\) and forces \(A\) past the bound. Taking \(A\) initially leaves \(B\ge.464\) by job eight. The helper then has charge \(3.995\) minus an integer, hence at least \(-.005\). This reset allows the second block to force \(B\) past the bound.

**CHECKED** by a different method. The Lean recursion retains all three branches until a prefix exceeds 1004999 millionths. Completeness follows by induction on the job list. No branch survives. At 1005000 millionths the assignment AAHAHAHHBBHBHBHH survives.

## Limits

Strictness matters at the helper reset. Integrality of the helper weights is needed through the bridge after the initial choice. No minimality of job count is implied. **CITED** the authors credit earlier work by Muffatti for the helper idea.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, no use seen.** Continuous trace weights do not have this reset.
- Optimal prefix discrepancy for unrelated machines (2026-12-26) — **ARGUED, open.** Optimize the pair recurrence and bridge jointly. A failure of a skip inequality breaks the forcing certificate.
