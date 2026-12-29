---
name: Separating independent tags by forest differences
does: Encode tags on a torus so any translate corrupts only logarithmically many ordered pairs of distinct slots.
use_when: Independent choices must agree except for one possible wrong pair and shifts of the observation origin are uncontrolled.
kind: construction
field: Additive combinatorics
status: proved
checked: CHECKED by Codex — the reversal obstruction, perturbation margins and spanning forest count by hand
source: https://github.com/openai/math/blob/25d68c071b/preprints/Generalized-Star-Height-at-Most-Three-September-25-2026/article.pdf §3, Robust tag clock, and §8 and https://github.com/openai/math/blob/25d68c071b/preprints/Finite-Monoid-Computations-and-a-Uniform-Generalized-Star-Height-Bound-September-25-2026/Finite-Monoid-Computations-and-a-Uniform-Generalized-Star-Height-Bound-September-25-2026.pdf §3
found: 2026-12-27
---

## Statement

PROVED. For a set of $m\ge1$ tags and any finite nonempty slot set $P$ there exist a finite-dimensional torus $\mathbb T^C$ with sup circle distance, sets $I_\alpha,J_\alpha,W$, points $v_p$ and $\rho,\eta>0$ such that

1. For every $z$, the pairs with $z\in I_\alpha+J_\lambda$ are a subset of the diagonal or exactly one off-diagonal pair.
2. Off $W$, every $I_\alpha\cap(z-J_\alpha)$ contains a ball of radius $\rho$.
3. For every translate $a$ and every perturbation $d(\tilde v_p,v_p)<\eta$, at most $10^7\log(2m)$ ordered pairs $p\ne p'$ satisfy $a+\tilde v_{p'}-\tilde v_p\in W$.

## Why it works

PROVED. Take $\lceil64\log(2m)\rceil$ bipartitions separating each ordered unequal pair left/right while putting a specified competitor with different unordered pair on one side. A random partition succeeds per constraint with probability at least $1/16$. In its coordinate use near ($\le\epsilon$ from zero) and far ($\ge4\epsilon$) for left $I,J$, interchanged for right. Sums distinguish $\le2\epsilon$ from $\ge3\epsilon$. Use tiny scaled powers of two for slot positions, then choose $\epsilon$ so ordered differences have spacing $>12\epsilon$. Declare totals within $6\epsilon$ bad.

Separate reversals by $\lceil\log_2 m\rceil$ additional binary partitions, each with an odd batch of coordinates. On side one require $I,J$ within $1/16$ of $\{0,1,3\}/6,\{2,4,5\}/6$ respectively in every coordinate. On side two require each vector near zero within $1/100$ in a strict majority. A batch is bad if no coordinate lies within $1/200$ of zero. Let $W$ be the union of bad events.

CHECKED. Reversals would equate two differences. The first is everywhere at least $1/24$ from zero, the second at most $2/100$ somewhere. The six center sums cover the sixths, so split rounding error equally. For a majority split share one good coordinate and assign zeros on complementary halves of the rest. Thus $\rho=\min(\epsilon/2,1/96,1/400)$ works.

In each batch reserve a coordinate for every ordered, oriented 400-edge forest on slots (pad to odd size). Prescribe successive edge differences $j/400$, $0\le j<400$, by propagation from roots. Any translate makes one of them good if $1/800+2\eta<1/200$. Also keep the first-coordinate spacing strict. The bad graph in that batch has spanning forest size below 400, hence fewer than 800 nonisolated vertices. Each first coordinate costs at most one pair. Summing gives the stated bound.

## Limits

Dimension and margins depend on both sets. This is uniform in translation but supplies no efficient low-dimensional code. I did not check the later discretization into the final period.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED · No direct use. The auxiliary dimension can explode with resolution and finite tag compatibility supplies no suppression of weighted histories.
- Generalized star height (2026-12-27) · PROVED use at height three. ARGUED · To eliminate a further level, test whether the two parts can recognize their shared cut with no exceptional slot. The difference estimate still permits exceptions. Open.
