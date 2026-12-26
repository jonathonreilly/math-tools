---
name: Conditional bounds after two rounds of sparse selection
does: Turn a mutual information bound into a pointwise conditional probability ceiling after adding and coarsening labels.
use_when: The numerator survives restriction but its conditioning event may have become much smaller.
kind: concentration
field: Kakeya theory and probability
status: proved
checked: Codex derived finite deletion costs and checked a rare-event obstruction.
source: [Manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Every-four-dimensional-Kakeya-set-has-full-Hausdorff-dimension-September-24-2026/paper.pdf) §4, likelihood truncation and finite-state conditioning [TeX lines 858–993](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Every-four-dimensional-Kakeya-set-has-full-Hausdorff-dimension-September-24-2026/build/sections/04-critical-paths.tex#L858-L993)
found: 2026-12-22
---

## Statement

PROVED (finite version). In a finite mixture with probabilities $p_A$, let $R_A(E,b)$ be probability tables with marginals $\lambda_A,\pi_A$. Put $I=\sum p_A D_{\rm KL}(R_A\Vert\lambda_A\otimes\pi_A)$ in nats. Fix $K>1,\ K_1,K_2\ge1$.

1. Remove total mixture mass at most $(I+1/e)/\log K$ to obtain $R'_A(E,b)\le K\lambda_A(E)\pi_A(b)$.
2. Take any submeasure of this result with appended label $d$ having at most $D$ possibilities per $E$, meaning its $(E,b)$-marginal is dominated by $R'_A$. Remove whole $(E,d)$ entries at mixture cost at most $D/K_1$.
3. Coarsen to any $C=C(E,d)$, and take any further restriction $T_A$. Remove whole states at mixture cost at most $1/K_2$. At every surviving positive state
$$
 T_A(b\mid C)\le KK_1K_2\,\pi_A(b).
$$
All costs are in the original units. No normalization between steps.

## Why it works

CHECKED. The expectation of the negative part of the log likelihood ratio is at most $1/e$ by integrating $x\log(1/x)\le1/e$ under the product law on $x<1$. Remove ratios above $K$. Save the masses $m_A(E,d)$ before step 2 deletion. Drop entries below $\lambda_A(E)/K_1$. There are at most $D$ per $E$. The remaining numerator is $\le KK_1\pi_A(b)m_A(E,d)$. Sum to $C$ using the original weights $w_A(C)=\sum_{C(E,d)=C}m_A(E,d)$. Restrictions preserve that numerator bound. Divide only on states where $T_A(C)\ge w_A(C)/K_2$.

## Limits

CHECKED. Restrict an independent uniform $b$ on $n$ labels to $b=1$. Even with zero information and a single state the conditional inflation is $n$. The last floor cannot be suppressed. Mixture losses are not per-component guarantees. For $I=o(\log N)$ one can first choose $\log K=o(\log N)$ with vanishing first loss, but this need not protect a rare event chosen before truncation.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, open as a companion to [the refinement test](refinement-information.md). Use a fixed reference mass for return histories before conditioning on a rare seam sector. Kill the proposal if the discarded mass is small only in probability and large in the squared return density.
- Multiscale incidence estimates — PROVED use in the source for a velocity label under repeated conditioning.
