---
name: Recovering cyclic word relations with individual and common hubs
does: Force every dual relation to act by trace on repeated blocks, then separate cyclic words including periodic ones.
use_when: Use when matrix substitution splits a spectral cluster and a rank bound persists with a scaled derivative column.
kind: algebraic
field: Matrix invariants and free power series
status: proved
checked: Codex reconstructed the finite-dimensional nullspace and counted the rotational stabilizer.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Counterexample-to-Kuroshs-Division-Ring-Problem-September-23-2026/paper.pdf §9, splitting repeated blocks, limiting columns, nullspace and directed cycle test
found: 2026-12-28
---

## Statement

**PROVED.** The following is the limiting matrix criterion in §9. Work over a splitting field of characteristic zero. For each leaf \(i\) take \(a\) coordinates \(h\), a loop space \(L_i\subseteq E^a\), and isomorphisms \(p_i:G\to L_i^\perp\), with \(g=\dim G\). Use the same data for \(L\) individual hubs and a common hub \(*\). For every leaf–hub pair \(i,k\) take a subspace of pairs \((x,y)\) in their coordinate spaces whose image modulo the loops has annihilator \(\{(p_i(c),p_k(c)):c\in G\}\).

For each \(i,h\) take \(L\) mutually orthogonal rank-one idempotents \(\Pi_{ihj}\) summing to \(I_L\), and \(B_{ih}=\sum_j\theta_{ihj}\Pi_{ihj}\). A leaf vector \(x\) inserted with matrix \(T\) gives rows \(x_h\operatorname{tr}(\Pi_{ihj}T)\). Hub vectors use ordinary rows. Use these columns, zero on all unmentioned rows.

- Every leaf loop with arbitrary \(T\) and all hub loops.
- For each pair at individual hub \(p\) and every \(r\), insert \(x\) with \(E_{pr}\) and put \(\mathbf1_{p=r}y\) at that hub.
- For the common hub use \(\sum_p E_{pr}\) and \(y\) for every \(r\).
- Include one column of \(\theta_{ihj}\) on leaves, zero on hubs.

If total rank is at most the number of rows minus \(g\), then
\[
 \sum_{i,h}p_i(c)_h\operatorname{tr}B_{ih}=0\quad(c\in G).
\]

## Why it works

**CHECKED.** From a left null vector \(\mu\) form \(T_{ih}=\sum_j\mu_{ihj}\Pi_{ihj}\). The loop columns put each vector of entries across \(h\) in \(L_i^\perp\). For \(p\ne r\) the individual hub has zero contribution, forcing the \((r,p)\) vector to vanish by surjectivity onto the leaf quotient. The common hub now pairs each diagonal vector with one fixed dual weight. The isomorphisms identify them all, across repeats and leaves. The individual hub weights are then determined. The nullspace thus injects into \(G\) and the rank bound makes it onto **even with the last column included**. Pair with that column.

**PROVED.** In the application at degree \(\ell\), substitute \(s_c=\delta S_c\) with arbitrary \(L\times L\) matrices. A loop of order \(\delta^\ell\) separates slopes simultaneously since each loop functional is nonzero and there are finitely many discriminants. The last column comes from \(\delta^{1-\ell}\partial_\delta/\ell\). Inverses use separated hub and leaf spectra. Rank survives by specialization of minors. If \(B_{ih}=\sum_{|w|=\ell}e_{ihw}S^w\) plus matrix-valued loop terms, the latter vanish after weighting and tracing. Take \(L=\ell\) and place \(E_{j,j+1}\) in \(S_c\) exactly where the chosen cyclic word has letter \(c\), indices modulo \(\ell\). The trace reads zero off its orbit and \(\ell/|\mathcal O|\) on every distinct rotation. Cancel this integer to get
\[
 \sum_{w\in\mathcal O}\sum_{i,h}p_i(c)_h e_{ihw}=0.
\]

## Limits

The rank bound after adjoining the extra column is essential. The cycle test needs only the matrices just described. Commuting substitutions collapse many distinct orbits. I checked the column argument after taking limits, without a full independent check of the splitting fields and all projection limits.

## Tried on

- **Yang–Mills (2026-12-28), no direct use seen.** Fundamental SU(2) traces already obey cyclicity. Here one needs matrices of increasing size to separate word orbits. At fixed size test the extra relation \(\operatorname{tr}(U^2)=(\operatorname{tr}U)^2-2\), and check any claimed inverse against [rotation correction](rotation-correction.md).
