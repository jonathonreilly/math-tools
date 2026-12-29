---
name: Eliminating endpoint losses before replica compression
does: Turn long alternating two-copy correlations into norm estimates for centered one-copy insertions.
use_when: Endpoint costs depend on the test vector and only differences between replicas admit positive expansions.
kind: decay-and-gaps
field: Transfer operators
status: proved
checked: CHECKED by Codex by a spectral tail contradiction and an independent subset expansion.
source: https://github.com/david44hello/paper_3d-ising-ordered-phase-mass-gap/blob/b81e481f44bcdc27baa104565f934244045b46ac/paper/3d_ising_ordered_phase_mass_gap_v3.pdf Appendix C.2 Theorem C.10 steps 1–3, pp. 50–51
found: 2026-12-26
---

## Statement

PROVED (operator step). Let \(O\) be bounded on \(\mathcal H\otimes\mathcal H\), \(Jv=v\otimes\Omega\) for a unit vector \(\Omega\). Suppose for each \(v\) in a dense set, all positive integers \(q\) satisfy
\[
 \langle Jv,(OO^*)^qJv\rangle\le C_v Q^{2q},\qquad Q\ge0,\ C_v<\infty.
\]
Let \(A\) be a finite mark set. If \(J^*OJ=\sum_{B\subseteq A}(-1)^{|B|}y_B F_{A\setminus B}\) for bounded one-copy operators with known crude bounds \(\|F_D\|\le L_D\), then
\[
 \|F_A\|\le Q+|y_\varnothing-1|L_A+
       \sum_{\varnothing\ne B\subseteq A}|y_B| L_{A\setminus B}.
\]

## Why it works

CHECKED. Any spectral mass of \(OO^*\) above \(Q^2+\epsilon\) outgrows the bound. Thus \(\|O^*Jv\|\le Q\|v\|\), extended by density. Compress and subtract the other terms. The identity comes from expanding each mark as \((s_i-m_i)-(s'_i-m_i)\) before averaging the independent primed copy. With common path weight \(w\) in each copy, \(y_B=E[w\prod_{i\in B}(s_i-m_i)]\) and \(F_D\) inserts the corresponding weighted unprimed product. Alternating the insertion and its reflection builds the powers without expanding the differences first.

## Limits

This controls the compression, not the unrestricted replica norm. With many marks there are \(2^{|A|}\) corrections. The paper separates their spatial projections by at least \(\ell |A|^2\), using an already available slab gap for the scalar errors. I did not verify the multi-source current bounds.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · Open test on a single centered gauge-invariant loop insertion, with \(w=1\), so the one nonempty correction vanishes. Try the doubled Wilson integral with alternating reflected slabs. Kill if its bound has an uncontrolled factor exponential in the repeat count, or needs the desired gap to bound the single-mark case. For a continuum gap one needs a common physical rate on a total family. See [the finite rank test](rank-after-doubling.md) for a variant that takes powers on an antisymmetric space and retains multiplicities.
