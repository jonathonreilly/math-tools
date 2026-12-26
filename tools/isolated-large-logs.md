---
name: Isolating large random log weights
does: Finite dependence and all-size local transfer turn a nonuniform Taylor expansion into a contracting moment recursion.
use_when: Rare large logs invalidate a uniform expansion and only a fixed moment is available.
kind: multiscale
field: Quenched lattice systems
status: proved
checked: Codex, verified the independent trigger estimate and log background removal by hand
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Quenched-SLE-Universality-for-Weakly-Disordered-FK-Ising-Interfaces-October-5-2026/quenched-fk-ising.pdf §4 · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Quenched-SLE-Universality-for-Weakly-Disordered-FK-Ising-Interfaces-October-5-2026/build/sections/polygon.tex#L322
found: 2026-12-22
---

## Statement

**PROVED** (sufficient form of the boundary recurrence). For each scale take the maximum of individual \(L^P\) norms of the supremum norms of boundary logs, \(Z_k\), and of bulk logs, \(X_k\), \(P>2\). Fix block size \(L\). Each output depends on at most \(N_L\) inputs including isolation tests. Put \(Y_i=\|f_i\|_\infty,\ X=Z_k+X_k\). Flag by local rules implying \(Y_i\ge b\) if flagged and \(Y_i\le2b\) if unflagged. Require:

1. On no flags the linear part has absolute coefficients summing to \(o_L(1)\) for boundary terms and \(O_L(1)\) for bulk. The remainder is bounded by \(C_L(\sum Y_i)^2\).
2. On flagged patterns terms bounded by \(C_L Y_i\) can each be assigned a flagged \(h\) whose flag event is independent of \(Y_i\), except for isolated local groups. Sum over the finite possible assignments.
3. The remaining isolated groups are centered conditional log averages of \(e^{G_A}\). After summing over possible anchors, their bounds \(a_A\sum_{i\in A}Y_i\) have total boundary coefficients \(o_L(1)\) and bulk coefficients \(O_L(1)\), including multiplicities. A background removed from the log must itself be chargeable as in 2.

Then for large fixed \(L\), then small fixed \(b>0\),
\[
 Z_{k+1}\le q_* Z_k+C_L' X_k+C_{L,b}(Z_k+X_k)^2,\qquad q_*<1 .
\]
If \(Z_0,\sup X_k\) are sufficiently small and \(X_k\to0\), then \(Z_k\to0\). With finitely many terminal logs uniformly in mesh and the **same** extracted scalar for both boundary choices, their log partition ratio differs from its reference by a quantity tending to zero in \(L^1\).

## Why it works

**CHECKED.** The regular remainder is \(\le2b C_L N_L\sum Y_i\). For a distant trigger, \(\|Y_i1_{\{h\ \mathrm{flagged}\}}\|_P\le X^2/b\). For a dependent cluster use
\[
 |\log P_0 e^{B+G}-\log P_0 e^B-\log P_0 e^G|\le2\|B\|_\infty
\]
by sandwiching both affected integrals, for any probability \(P_0\). Apply the all-size estimate only to \(G\). Sum before taking a maximum over outputs. Choose a small invariant interval where the quadratic term consumes less than half the contraction margin. The limsup must vanish. The partition comparison follows by bounding each terminal log integral by the sum of its input norms.

## Limits

The source gets 3 from shell transfer and uses **CITED** small, vanishing bulk moments. I did not reconstruct the imported bulk algorithm. Rarity alone gives no extra moment for a log triggering itself. Shared disorder on different sheets is allowed only because each entire dependence neighborhood projects injectively.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open with a specific obstruction.** Try a split into independent auxiliary noise and a conditional gauge field. Test independence of a distant trigger and a charged log after conditioning. Wilson plaquette events alone do not supply it. Verify identical bulk constants per site on both tori before estimating residuals. A loss proportional to the number of fine plaquettes fails.
- **ARGUED · Disorder relevance in the random-bond Potts model (2026-12-22), untested.** Check whether bulk moments actually decrease. The boundary recurrence cannot cure a relevant bulk perturbation.
