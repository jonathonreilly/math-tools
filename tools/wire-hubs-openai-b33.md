---
name: Simultaneous cut-rank bounds via tensor networks
does: Bound border sums with term-dependent cuts by moving the two supply sites separately in each term.
use_when: A sum has no common low-rank flattening but every term separates many equality wires.
kind: bound
field: Algebraic complexity
status: proved
checked: Codex checked the hub factorization and optimized the displacement, conditional on the paper’s price theorem.
source: "[Cut lemma and pricing assumptions](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Paths-trees-and-grids-separate-Valiants-hierarchy-November-24-2026/build/cuts.tex#L24-L151) · [Euclidean prices](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026/build/intro.tex#L39-L58) · [Earlier library source, §2.2](https://github.com/anthropics/formal-math/blob/main/vp-vnp/paper.pdf)"
found: 2026-12-26
---

## Statement

PROVED. Use base two. For one common placement let a log price $H$ be additive on tensor products, monotone under local maps, give an identity wire of size $n$ on $x,y$ price $d(x,y)\log n$, and charge a sum of $s$ tensors at most their largest price plus $c\log s$. For output indices $p$ of sizes $n_p$ at $x_p$, if a product of wires of total price $\ell$ is such a sum, and term $a$ has flattening rank $\le R_a$ across its own cut $C_a$, then for any auxiliary sites $u_a,v_a$,
$$\ell\le c\log s+\max_a\left[d(u_a,v_a)\log R_a+\sum_{p\in C_a}d(x_p,u_a)\log n_p+\sum_{p\notin C_a}d(x_p,v_a)\log n_p\right].$$
The earlier subadditive multiplicative value gives $c=1$ upon taking logs. Closed price sublevels extend this to border sums.

CHECKED refinement. Let $G$ be a finite loopless graph with $e\ge1$ edges. Its tensor has one size-$q$ equality per edge, $q\ge2$, with all half-edges at each vertex grouped for cuts. Over any field, take Zariski closure over its algebraic closure. If $s$ terms of ranks $\le R$ each split at least $b$ edges, $1\le b\le e$, then with $w=\log q$,
$$ (w\sqrt b-\log R)_+^2\le4ew\,c\log s,\qquad c=\sqrt{2\pi}\,\mathbb E\max_{j\le e}|g_j| $$
for independent standard normals $g_j$. This finite version removes the paper's large-alphabet convention. Its stated regime $s\le2^d$, $e\le2d$, $2\le d=|V|\le w^{1/3}$ gives $\log R\ge w\sqrt b/2$ for large $w$.

## Why it works

CHECKED. Factor each term through one rank wire between hubs, send its separate output legs to the terminals, then sum. Place the two ends of edge $j$ at opposite unit vectors on axis $j$. The target costs $2ew$. The terminal sum on one side of a cut has norm $\sqrt{|\partial C|}$. Move just that hub from zero a distance $t$ along the sum. For unit $x$, $\|x-z\|\le1-x\cdot z+\|z\|^2/2$, so the saving after charging the rank wire is at least $t(w\sqrt b-\log R)-ewt^2$. Maximize for $t\ge0$. The sum penalty sees only the fixed terminals. CITED from the companion for Euclidean prices, the Gaussian sum cost and closure.

## Limits

Keep one price for all terms. The terminals split vertex indices after rank factorization. Arbitrary target tensors need their own price lower bound. Large $s$ can exhaust the saving.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, failed as a gap test. A nearly product two-state transfer matrix can have full rank for arbitrarily small positive second eigenvalue. Counting wires cannot bound its normalized trace tail.
- Matrix multiplication exponent (2026-12-26) · ARGUED, open as a test of structured decompositions. On the triangle a single cheap cut or a large sum charge can erase the bound.
