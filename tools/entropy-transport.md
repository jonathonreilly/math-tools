---
name: Uniform marginal transport by tensorizing tests
does: Convert universal graph density comparison into a fixed distribution of edge maps with an entropy budget.
use_when: The best copying map depends on the input law and identifying repeated variables wastes entropy.
kind: comparison
field: Graph homomorphism inequalities
status: proved
checked: Codex checked product separation, load signs and entropy defect cancellation.
source: https://hexagonmath.org/2612.08224v1 §§1.2, 3 and 4, uniform transport and decorated comparisons
found: 2026-12-26
---

## Statement

PROVED. Let $F,G$ be finite simple graphs without isolates, each with an edge, $c>0$. For a symmetric measurable $0\le W\le1$ on the unit square let $t(H,W)$ be the expectation of its edge product on independent uniform vertex labels. Then $t(F,W)\ge t(G,W)^c$ for every $W$ iff there is one distribution $w$ on homomorphisms $\phi:F\to G$ satisfying both tests below.

1. Expected numbers of preimages of each vertex and each unordered edge are at most $c$.
2. Give the vertices of $G$ arbitrary nonempty finite spaces with positive reference probabilities $\mu_i$. For every edge table $\beta$ admitting a joint extension, write $I_G(\beta)=\min_Q D(Q\Vert\otimes_i\mu_i)$ over such extensions, using natural logs. Require $\sum_\phi w_\phi I_F(\phi^*\beta)\le c I_G(\beta)$. On $F$ use separate copies of the pulled-back spaces and references. Impose only edge laws, even when several vertices have the same image.

## Why it works

PROVED. For positive edge tests $K_b\le1$ on the target spaces, $Z$ denotes their product integral. Make a graphon with one positive-mass part per target vertex, internal sample space its $N$-fold product and cross kernels $K_b^{\otimes N}$, zero off the graph. Keep the identity summand on $G$ and take $N$th roots. At least one coordinate of $d_\phi=\log Z_F(\phi^*K)-c\log Z_G(K)$ is nonnegative.

CHECKED. Independent products add these finite vectors. A negative vector in their closed conic hull could be approximated by rational coefficients and cleared to give a single forbidden test. Separation gives one nonnegative functional, normalized to $w$. Constant tests and common vertex indicators give the upper loads since $\log s<0$ for $0<s<1$. PROVED. Empirical edge-table tests with tolerance $N^{-1/3}$ give the information costs by types. Conversely take target Gibbs marginals and minimizing extensions. The pulled-back log energy is at least $c$ times the target after averaging since $\log K_b\le0$. Gibbs variation gives the comparison.

## Limits

ARGUED. Consistent one-site marginals need not imply a feasible table. At equal total loads each load must saturate. The theorem concerns all graphons and pair factors. I did not check every replacement theorem or the infinite-space approximation.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED — open for the Wilson law alone. Use a trial joint law on the sixteen-sheeted cover with the same average plaquette action. It suffices that its divergence from product Haar be at most sixteen times the small Gibbs divergence plus $0.01$. See the sign-pattern obstruction and the exact trial budget. CHECKED by hand. Tiling independent copies pays order $\beta D^3$ in action at weak coupling despite the correct entropy. See the seam calculation.
- Sidorenko’s conjecture (2026-12-26) — open application. Take $G=K_2$, $F$ bipartite and $c=e(F)$. The information test now asks for joint extensions with a per-edge divergence budget.
