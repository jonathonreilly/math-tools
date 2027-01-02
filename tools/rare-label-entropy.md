---
name: Rare jump labels obstruct defective log Sobolev bounds
does: Turn bounded energy per occupied label into a diverging entropy quotient even when variance decays exponentially.
use_when: Motion changes jump heights while the jump labels remain fixed within a stratum.
kind: counterexample
field: Functional inequalities
status: proved
checked: CHECKED the conditional entropy estimate and the face derivative by hand.
source: https://arxiv.org/pdf/2612.37162v1 §6.3, Lemma 6.7 and Prop. 6.8, pp. 52–54 and §7.6, pp. 60–61
found: 2026-12-28
---

## Statement

PROVED. On a probability space with Dirichlet form $\mathcal E$, suppose there are domain functions $U_A$ indexed by sets of arbitrarily small positive size $s=|A|$ with
$$\Pr(U_A\ne0)\le K s,\quad \mathbb E U_A^2\ge c s,\quad \mathcal E(U_A,U_A)\le C s$$
for fixed $c,C,K>0$. Then no finite nonnegative $B,D$ give $\operatorname{Ent}(U^2)\le D\mathcal E(U,U)+B\mathbb E U^2$ throughout the domain. Here $\operatorname{Ent}(X)=\mathbb E[X\log(X/\mathbb E X)]$ for nonnegative integrable $X$ of positive mean.

## Why it works

CHECKED. Conditional Jensen on the support gives entropy divided by second moment at least $\log(1/(Ks))$ while the proposed upper bound is at most $DC/c+B$.

PROVED construction. For a nondecreasing step profile with heights $x_i$, positive interval masses $m_i$ and interior division labels $q_j$, sum $\phi(x_{j+1}-x_j)$ over labels in $A$ using a smooth nonzero cutoff supported inside positive jump sizes. Write $b_j=1_A(q_j)\phi'(x_{j+1}-x_j)$, with endpoint coefficients zero. The gradient norm squared in metric $\sum m_i\,dx_i^2$ is $\sum(b_{i-1}-b_i)^2/m_i$. To justify this discontinuous selection, approximate the sum by integrating $\phi(g(u+\epsilon)-g(u-\epsilon))/(2\epsilon)$ over $A$ away from endpoints. The paper controls adjacent inverse masses, then uses two-cluster configurations alone for the lower bound.

## Limits

Domain approximation across merging faces is essential. I did not check all weighted simplex integrals. Small supports alone are insufficient, and failure does not contradict a Poincaré inequality.

## Tried on

- Yang–Mills mass gap (2026-12-28) — ARGUED. Test any cutoff-uniform entropy approach with rare discrete labels. A discontinuous flux indicator with unbounded smoothing cost fails the domain test. No physical-time gap conclusion seen.
