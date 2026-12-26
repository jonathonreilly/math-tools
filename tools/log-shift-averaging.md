---
name: A logarithmic shift comparison for exceptional lengths
does: Turn averaged insertion costs into density-one bounds without estimating consecutive partition ratios.
use_when: Inserting a random shorter object changes length by a sublinear amount and rewards a rare input.
kind: comparison
field: Combinatorial probability
status: proved
checked: Codex checked the cancellation with a centered boundary bound and the order of limits. The geometric multiplicity estimates were not independently proved.
source: 237.10 plane insertion and logarithmic comparison https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Renewal-and-changes-of-law-for-critical-honeycomb-walks-September-26-2026/build/sections/uniform.tex#L441-L518
found: 2026-12-22
---

## Statement

**PROVED** in the walk setting. **CHECKED** in this abstract form. On dyads \(I=[N,2N)\cap\mathbb Z\) take \(c_j>0\) and \(0\le b_j\le c_j\), including the padding below \(N\) used below. They may depend on the dyad but not the slack \(\eta\). Suppose for some fixed \(\kappa>0\), every sufficiently small fixed \(\eta>0\) and all large \(N\) there is a single shift law on \(0\le l\le D=o(N)\) with
\[
 \sup_{n\in I}\mathbb E[(c_{n-l}+N^\kappa b_{n-l})/c_n]
 \le N^{\eta+o(1)},\qquad
 D\inf_{a\in\mathbb R}\sup_{N-D\le j<2N}|\log c_j-a|
 =o(N\log N).
\]
Then \(b_n/c_n\to0\) off a set of natural density zero, using each \(n\)'s own dyad. The shift and padding may depend on \(\eta\).

## Why it works

**CHECKED** Put \(f_j=\log(1+N^\kappa b_j/c_j)\). Jensen gives
\(\mathbb E f_{n-l}\le(\eta+o(1))\log N+\log c_n-\mathbb E\log c_{n-l}\).
For fixed shift the last difference sums to two end intervals of equal size. Subtracting any common \(a\) costs nothing. Reindexing \(f\) costs \(O(D\log N)\). Thus for every fixed \(\lambda>0\) the upper fraction above \(\lambda\) is at most \(\eta/\kappa\). Send \(\eta\) to zero after taking the limsup. Choose thresholds tending to zero slowly over successive dyads. A vanishing fraction of each dyad has natural density zero even at partial dyads.

**PROVED** The manuscript pays for all input walks by counting two visible labels, and gets an extra small factor for short normal displacement. The inserted bridge law supplies the common shift.

## Limits

Shifts chosen separately at each output can concentrate on favorable indices and destroy cancellation. Independent bounds on the two terms can be added before Jensen. A fixed positive power loss leaves a positive exceptional fraction. There is no all-length conclusion.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested. A density-one result might suffice on the team's infinite-subsequence route if one inserts a slab and averages a positive defect at the same reference couplings. First test whether subtracting the common bulk free energy preserves the insertion inequality and leaves the displayed boundary cost small. Changing the trajectory with the shift invalidates this argument. No such inequality is known here.
- Planar self-avoiding walk endpoint exponent (2026-12-22) — ARGUED, open for all lengths in the cited argument. A density result alone permits isolated bad lengths. A comparison uniform on short windows would have to exclude them.
