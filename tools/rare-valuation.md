---
name: Recovering a common valuation from rare conjunctions
does: Convert success and relative comparison bounds for repeated tests into one approximately calibrated monotone Boolean response.
use_when: The success probability is tiny and the conclusion must hold uniformly over supports with very small atoms.
kind: local-to-global
field: Probability and complexity theory
status: proved
checked: CHECKED by Codex — rederived the normalization bound, cancellation and rare-prefix entropy loss. The surrounding hardness reduction was not audited.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Constant-factor-hardness-of-uniform-sparsest-cut-September-24-2026/Constant-factor-hardness-of-uniform-sparsest-cut-September-24-2026.pdf §5, rare-event criterion and proof
found: 2026-12-26
---

## Statement

**PROVED.** Fix finitely many types \(s\) with weights \(\omega_s>0\) summing to one, targets \(p_s\in[0,1]\), and \(p_*=\sum_s\omega_s p_s\in(0,1)\). Type \(s\) has a law \(P_s\) on Boolean predicates on a common finite set. One type \(\top\) is the constant one with target 1. Fix a finite list of comparisons with designated marginal types, each a coupling supported on pointwise \(R\le R'\), including every type against \(\top\). Write \(P_*\) for the mixture.

For fixed \(b,K,B,\zeta>0\), all sufficiently large \(t\) and then sufficiently small \(\epsilon>0\) depending only on those numerical data and lists (and on \(t\) for \(\epsilon\)), suppose \(0<v\le B\) and \(W\) is Boolean on actual conjunction predicates. With independent draws and \(r=\bigwedge_{i=1}^t R_i\), require

1. \(\Pr_{P_*^t}[W(r)=1]\ge bvp\), \(p=p_*^t\).
2. For every type pattern \(\mathbf s\), \(\Pr_{\prod_i P_{s_i}}[W(r)=1]\le v(K\prod_i p_{s_i}+\epsilon)\).
3. Replace one slot by a comparison pair with all remaining slots independent, of any specified types, shared on both sides. For every such experiment \(\Pr[W(r)>W(r')]\le\epsilon v\).

Then a **single** Boolean function \(H\) of the actual predicate satisfies \(|\mathbb E_{P_s}H-p_s|<\zeta\) for each type and \(\Pr[H(R)>H(R')]<\zeta\) for each comparison.

## Why it works

**CHECKED.** Condition the marked product on success of probability \(Z\). Exchangeability makes the prefix relative entropy \(I_j\) convex in \(j\) by the chain rule and conditioning. Put \(j=\lfloor t/2\rfloor,\ L=-\log p_*\). Replacing the suffix by ones loses conditional probability at most \(\delta=t\epsilon/(bp)\). Coarsening to prefix success gives
\[
 (1-\delta)(\log(1/v)+jL-\log(K+\epsilon e^{jL}))-\log2
 \le I_j\le(j/t)(\log(1/v)+tL-\log b).
\]
Use the lower bound when the parenthesis is positive, otherwise it is automatic. For \(t^2\epsilon/p\le\min(1,b/8)\) this forces \(v\gtrsim1,\ I_j\ge jL-O(1)\). Hence the next conditional density \(f_D(R)\) against \(P_*\), given prefix \(D\), has average entropy at least \(L-O(1/j)\).

Compute \(f_D\) as success with \(R\) inserted divided by prefix success probability \(Z_D\). Averaging with prefix weight \(Z_D/Z\) cancels the denominator. In particular the expected descending part across each comparison is at most \(u=\epsilon/(bp)\). Conditioned type sequences are dominated by \((K/b)\pi^{\otimes t}+u\omega^{\otimes t}\), \(\pi_s=\omega_s p_s/p_*\). Suffix frequencies and Jensen give mean absolute error \(O(t^{-1/2}+u)\) for each next-type probability. In particular \(f_D(1)\) is near \(A=1/p_*\).

Clip first at \(f_D(1)\), then at \(A\). Where \(0<Z_D<p^2\), the signed entropy loss of the first clip averages at most \([p^2\log(1/p^2)+p^2/e]/Z\), using \(f_D\le1/Z_D\) and \(x\log x\ge-1/e\). Else the upper derivative bound costs \((1+2tL)u\). The second clip occurs below \(1/\omega_\top\). The clipped density \(g\) thus has small average \(g\log(A/g)\). On \([0,A]\) twice this defect controls distance to \(\{0,A\}\). Restoring the clipped mass gives \(L^1\) error \(O(t^{-1/2}+tp+(1+t)\epsilon/p)\) to \(A\,1_{f_D>A/2}\). Sum calibration and order errors before choosing one prefix.

## Limits

One cannot keep \(\epsilon\) fixed while increasing \(t\). The constants depend on type weights. Equality of predicates has to identify different presentations. No conclusion says the valuation evaluates at a point of the original finite set.

## Tried on

- **ARGUED — SU(2) Wilson theory (2026-12-26), untested.** Attempt a common decision on rare bad-block patterns after conditioning on independent interiors. First duplicate an identical Boolean block test in two slots. If the repeated response still has its one-slot probability while the product upper bound decays, the required uniformity fails. Shared boundary correlations are an additional obstacle.
- **ARGUED — Parallel repetition and the Unique Games conjecture (2026-12-26), untested.** Look for tests whose answers factor through conjunctions. Check the all-pattern upper bound and deletion comparisons before using any entropy estimate.
