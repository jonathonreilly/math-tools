---
name: Freeing a formal parameter by sparse substitution
does: Deduce coefficientwise vanishing after substitution into a sufficiently sparse power-series subring.
use_when: A high Frobenius power constrains one set of variables while another parameter must move independently.
kind: algebraic
field: Positive-characteristic geometry
status: proved
checked: CHECKED by Codex by a minimum-valuation proof avoiding the closed-ideal step
source: https://doi.org/10.5281/zenodo.25649589 p. 3 Lemma 2.1 and pp. 5–6 §4
found: 2026-12-26
---

## Statement

PROVED. Let k be a field and Z a finite tuple. For a finite list \(H(t,Z)=\sum_{i\ge0}t^i H_i(Z)\in k[[t,Z]]\), choose a common \(b\ge1\) such that for each series its first b coefficients generate its coefficient ideal in \(k[[Z]]\). Such b exists by Noetherianity. For integer \(Q>b\), \(z\in(t^Q k[[t^Q]])^{|Z|}\),
\[
 H(t,z)=0\ \Longrightarrow\ H_i(z)=0\quad\text{for every }i .
\]
Thus the first slot may be replaced by zero or by any positive-valuation series in a common complete valued extension while holding z fixed.

## Why it works

CHECKED. If some evaluated coefficient is nonzero, the smallest finite valuation is achieved by some \(H_i(z)\) with \(i<b\) since every generator multiplier evaluates integrally. Contributions to its residue class modulo Q occur only at \(i+jQ\), \(j\ge0\). After dividing that part by \(t^i\), the first term has strictly smaller valuation than the entire tail. Contradiction.

PROVED use in §4. Over \(\mathbb F_q\) place both the powered equation parameter and a small remainder in Z. In \(H(U,y(t)\oplus z)\) this allows y alone to be replaced by zero or a Frobenius iterate. To force a dimension drop, choose minimal return depth modulo the subgroup all of whose iterates stabilize X. The remainder then lies in the intersection of X with its translates by the negative orbit of y. If that intersection were X, y would be a stabilizer in the excluded subgroup.

## Limits

High valuation alone fails. For \(H=Z_1-t Z_2\) take \(z=(t^{Q+1},t^Q)\). The same residue lattice for both slots is essential. This check does not certify Theorem A, its formal-group trivialization, descent or the CITED arithmetic inputs.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen. A small correction in the cutoff parameter need not be supported on a sparse exponent lattice.
- Positive-characteristic Mordell–Lang beyond the ordinary case (2026-12-26) — ARGUED, untested. First test whether the group law and compact module permit simultaneous sparse coordinates after powering.
