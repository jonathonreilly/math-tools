---
name: Random reflection with a budget for deleted tests
does: Disseminates a local label on a periodic rectangle while controlling the expected area lost at the cuts.
use_when: A reflection inequality is available but the mesh does not divide the period or a test crosses a reflection plane.
kind: local-to-global
field: Statistical mechanics
status: proved
checked: Codex checked the odd and even edge counts, stopping and loss accounting. The seam tension estimates are external.
source: https://doi.org/10.5281/zenodo.25646301 §2, Lemmas 2.1–2.3 and §3, pp. 3–6
found: 2026-12-27
---

## Statement

**PROVED** On a periodic \(L\times M\) lattice use a product partition into \(q_1,q_2\) consecutive labelled intervals. Store nonnegative local test factors in \([0,1]\) with their data. Suppose a bond reflection through an unlike edge can delete all tests meeting the reflection planes and copy either half, giving normalized weights \(0\le W,W_\pm\le1\) with \(W^2\le W_+W_-\). For odd lengths keep the opposite fixed layer and clear tests meeting it. Assume a nonnegative missing-area fraction \(u\), copied sitewise except for the new deletions, increases beyond the copied value by at most \(b_1/L\) or \(b_2/M\) per cut, respectively.

Choose either half fairly each time until the first label is constant, then do the second coordinate. At termination all surviving data descend from a single original column, and
\[
\mathbb E u_{\rm end}\le u_0+b_1q_1/L+b_2q_2/M,\qquad
-\log W_0\ge\mathbb E[-\log W_{\rm end}].
\]
In particular a terminal lower bound \(A-Bu\) on cost with \(B\ge0\) transfers with the displayed mean loss.

## Why it works

**CHECKED** The chosen unlike edge disappears. Other nonfixed edges are paired and retain their total interface count in expectation. For even periods the opposite edge also becomes equal, for odd periods the two edges at the fixed layer exchange. Stop the resulting unit drift at time \(t\wedge T\) to obtain \(\mathbb ET\le J_0\le q_i\). Old missing area has constant conditional mean under copying. Sum the new costs until stopping. The log inequality follows first at bounded stops and then by Fatou. In the paper, deleting factors increases the numerator and reflection positivity gives Cauchy–Schwarz on the retained halves.

## Limits

**CHECKED** Area must include the buffer needed for enlarged supports. Repeated tests must have the stated local product law. Expected loss does not bound the worst realized loss. A global cost with no lower bound cannot use Fatou as stated.

## Tried on

- **ARGUED** Yang–Mills (2026-12-27), open for local seam comparisons. Reflection gives an upper bound on a weight. For the [loop insertion](../work/2026-12-26/b28/Pin.md) start with the joined path and test the inverse seam ratio, whose mean must be bounded above. Check the transverse reflection inequality with crossing plaquettes present. Then test whether the comparison survives deleting a strip of physical thickness \(b_i\) at mesh pitch \(S\), costing order \(b_i/S\). The inverse factors can exceed one. If making them deletable loses a fixed amount per bare link, stop. A twist estimate alone would miss neutral excitations.
