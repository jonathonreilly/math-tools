---
name: Sharing separator degree across disjoint extensions
does: Bound the total point-interpolation degree on several restrictions by the size of their common core.
use_when: A forbidden configuration makes a low-degree polynomial isolate one tuple on a product.
kind: counting
field: Extremal set theory
status: proved
checked: CHECKED by Codex for repeated sets and the tensor annihilator
source: https://arxiv.org/pdf/2612.41326 · §2 Lemmas 2.2–2.3 and proof of (6), pp. 4–5
found: 2026-12-26
---

## Statement

**PROVED.** Let $\mathcal F\subseteq 2^{[n]}$ be an antichain without $k\ge3$ distinct sets having identical pairwise intersections. For $A\in\mathcal F$ choose disjoint $R_i\subseteq[n]\setminus A$ and set $H_i=A\cup R_i$. Let $d(A,H)$ be the least rational polynomial degree representing the point indicator at $A$ on characteristic vectors of $\mathcal F(H)=\{B\in\mathcal F:B\subseteq H\}$. Then
$$\sum_{i=1}^k d(A,H_i)\le(k-2)|A|.$$
For $0<z<1$, $\sum_{A\in\mathcal F(H)}z^{d(A,H)}\le(1+z)^{|H|}$ even without the two family assumptions.

## Why it works

**CHECKED.** At each coordinate of $A$ form $\frac{1}{(k-2)!}\prod_{j=2}^{k-1}(s-j)$ where $s$ counts inputs containing that coordinate. Multiply over $A$. A nonzero tuple has counts $0,1,k$ everywhere by disjointness outside $A$. Either the inputs are distinct, forbidden, or a repeated set is contained in all the others, so by the antichain condition they all equal it. It lies inside $A$, hence equals $A$. The polynomial therefore equals the tensor of point indicators. In each factor take a linear functional killing degrees below its separator degree and evaluating to one on that indicator. Their product kills every monomial of total degree below the sum, proving the bound. For the second inequality count independent indicators of degree at most $r$ by the number of squarefree monomials of degree at most $r$, then weight cumulative counts by $(1-z)z^r$ and sum.

## Limits

The argument can fail on a chain. A coordinate shared by only two extensions also invalidates the support argument. The polynomial is an indicator only on the restricted product. I did not check the asymptotic optimization.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No direct use. Coincidence constraints alone do not force an antichain of gauge configurations.
- **PROVED · Sunflower extremal bounds (2026-12-26).** Randomly assign the complement to the $k$ petals and use the arithmetic-geometric mean inequality before summing over $A$ (§2).
