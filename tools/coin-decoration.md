---
name: Normalized coin decoration for disjoint block updates
does: An arbitrary sum of overlapping local log weights moves to separated sites plus local normalizers without changing the original marginal.
use_when: Parallel integration requires strictly separated blocks and naive random thinning changes the Gibbs weight.
kind: construction
field: Disordered statistical mechanics
status: proved
checked: CHECKED by Codex — verified marginal preservation, separation of surviving normalizers and the size of the inflation factor. No moment iteration checked.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Quenched-SLE3-Universality-for-the-Weak-Random-Bond-Ising-Model-October-5-2026/build/sections/local-map.tex#L66-L125 §3, selection and separation | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Quenched-SLE3-Universality-for-the-Weak-Random-Bond-Ising-Model-October-5-2026/build/sections/local-map.tex#L318-L364 §3, reversal
found: 2026-12-22
---

## Statement

**PROVED.** On finitely many parent sites of a square grid join every pair at max distance at most 100. Let \(F_j\) be bounded functions of old variables, and \(I_j\) integration regions such that \(F_i\) can meet \(I_j\) only for distance at most 6. Put a fair independent coin on each comparison edge choosing one endpoint. Let \(A_j\) indicate that \(j\) wins all comparisons and \(p_j=2^{-\deg j}\). Reveal in increasing order of edge length with fixed tie breaks independent of the coins. Let \(d_e A_j\) denote the change of conditional expectation at that reveal. Set \(U_e=\sum_j p_j^{-1}F_j d_eA_j\).

Relative to the reference fair coins, replace the old log weight \(\sum_j F_j\) by
\[
 \sum_j p_j^{-1}A_jF_j-\sum_e\log E_e e^{U_e},
\]
where \(E_e\) integrates the current coin only with its past fixed. Integrating the coins restores the original weight pointwise. For fixed coins every displayed local factor touches at most one selected \(I_j\). With a reference specification conditionally factoring over the separated interiors this permits independent integration.

## Why it works

**CHECKED.** The difference of log weights is a sum of normalized log likelihood increments because \(\sum_e d_e A_j=A_j-p_j\). Integrate in reverse order. A coin affects only its endpoints. A comparison of length at most 12 cannot touch neighborhoods of two winners, since these would be at distance at most 24. For a longer edge an endpoint near a different winner has lost a shorter comparison already. Its martingale increment vanishes for either outcome. Two surviving endpoints near different winners would have to be winners themselves, impossible on a common edge.

## Limits

**CHECKED.** In the full grid \(1/p=2^{201^2-1}\). This is an existence construction with expensive constants. The coin likelihoods are part of the extended field. Treating their posterior as independent fair coins would break the identity.

## Tried on

- **ARGUED · SU(2) (2026-12-22), open as bookkeeping.** Try a bounded gauge-invariant residual and chart-local integrations on the two tori with matching rules. Test whether the inflated norm fits the very next analytic estimate and whether the log normalizers cancel per cell. Failure of either blocks this route. Separation itself works for U(1) too.
