---
name: Matching short returns while separating the periodic box defect
does: Construct positive local transfer models with identical observed histories, row histograms and short traces but opposite finite size tests.
use_when: A certificate uses separate projections of a history plus bounded lengths of closed walks.
kind: counterexample
field: Transfer operators and graph covers
status: proved
checked: Codex derived the counterexample by hand and checked the short return identity and integer witness in Lean 4.37.1.
source: https://hexagonmath.org/2612.07526v1 §§1–3, pp. 1–2 and https://hexagonmath.org/2612.07532v1 §§3–4 for the two ideas. New derivation here. See also library cycle-closure-2026-12-25-b06.md.
found: 2026-12-27
---

## Statement

**CHECKED · Derived here.** Fix m ≥ 3 and 0 < ε < 1. On G=ℤ/(2m) let P_s hold with probability 1/2 and add ±s with probability 1/4 each, s=1,2. Set K_s=(1−ε)P_s+εΠ, Π the uniform row matrix. These symmetric, strictly entrywise positive stochastic matrices are positive semidefinite by the Fourier eigenvalues cos²(πsj/(2m)) of P_s. They have identical weight multisets in each row, identical traces of every positive power k<m, and identical row histograms of the k-th power when 2k<m.

On a periodic four-dimensional cube of side L put four independent copies of a triple of G-valued spins at each vertex, one triple per axis. An edge along axis i uses only that axis's triples at its endpoints. Set h to the sum of a triple in G and give the edge weight K_s(h,h′)/|G|² with counting measure. This is a nearest-neighbour model symmetric under permutations and reversals of the axes. Observing any two members per triple throughout the torus gives the same product uniform law in both models, even for different predetermined choices at different vertices.

Use ε=D⁻² on **both** L=D and L=2D. For fixed m as D grows, Φ_s=16 log Z_s(D)−log Z_s(2D) tends to zero for s=1 while Φ₂/D³ → 32 log 2 for s=2. More generally this holds for m=m(D)≥3 with D/m² ≥ 6 log D eventually. In particular the separating pair can match a growing initial segment of exact return traces. For m=4, D=256 the two defects satisfy Φ₁<1/100<Φ₂.

## Why it works

**CHECKED** The first walk runs on a cycle of length 2m, the second on two m-cycles. Before m steps return means zero unwrapped displacement for either. Before m/2 steps distinct attainable displacements do not collide in either cycle. Refreshment preserves the identities because K_s^k=Π+(1−ε)^k(P_s^k−Π). For any prescribed h and two shares there is exactly one completion. Thus integrating the shares cancels the edge divisor once per vertex and axis. The unobserved measure factors into 4L³ periodic chains. With z_s(k)=tr K_s^k,
\[
 Z_s(L)=z_s(L)^{4L^3},\quad Φ_s=32D^3\log \frac{z_s(D)^2}{z_s(2D)} .
\]
Every nonconstant mode of P₁ is at most 1−1/m² by the chord bound for sine. P₂ has one extra unit mode, and its other nonconstant modes satisfy the same bound. At k=D,2D the combined remainder is bounded by 2m exp(−D/m²)=o(D⁻³) in the stated regime. The extra term (1−D⁻²)^k tends to one. These estimates give the two limits, using log(1+x) ≤ x for the fast case.

**CHECKED · Finite witness.** [Lean](../work/MatchedCycles.lean) and [axiom log](../work/lean.log) check no wrap, the share completion modulo eight and the square of an even circulant row. Scale K by 8D² to get row entries 4u+1 at zero, 2u+1 at ±s, one elsewhere, u=D²−1. After eight and nine squarings let A be the square of the first trace and B the second trace. The common scale cancels. Lean proves B>0 and B≤A with 3200D³ A < (3200D³+1)B for the fast matrix, and B>0 with 3B<2A for the slow one. Apply 1−1/x ≤ log x ≤ x−1. The two integer checks have no axioms. The Fourier, matrix-power interpretation, counting measure and logarithm steps are hand arguments.

## Limits

**ARGUED** This combines the masked observations of paper 26 and the short closure issue of paper 32. The earlier library construction hides an entire slice holonomy in SU(2). Here the action is local and axis symmetric with identical row histograms, but the alphabet is finite and the observation rule omits a share in every triple. It is not a Wilson action. Growing m changes the alphabet. The equality is for the specified short chain traces and hence also cube partition functions of side < m at common ε. Arbitrary longer periods can resolve the models.

## Tried on

- Yang–Mills (2026-12-27) — CHECKED, worked as a negative test for a proposed inference from the matched information alone. Inspect the parity of h. Its eigenvalues under K₁ and K₂ are 0 and 1−ε, so a single appropriate full-channel measurement kills this counterexample. ARGUED, test whether a proposed Wilson argument has such a measurement and a bound summing over all unresolved modes. No Wilson inequality follows.
