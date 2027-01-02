---
name: Greedy differentiation with single-use bases
does: Find a nonzero full mixed derivative using few arbitrary bases under a coordinate degree cap.
use_when: The same coordinate must be differentiated repeatedly but each available direction has only one witness.
kind: algebraic
field: Combinatorial polynomial method
status: proved
checked: CHECKED by hand the complementary subspace argument and a sharper round count.
source: https://arxiv.org/pdf/2612.36785v1 §3.2 p. 10 Lemma 3.2 and §3.3
found: 2026-12-29
---

## Statement

PROVED. Let $F\ne0$ be homogeneous of degree $k$ over $\mathbb R$ in $r\ge1$ variables, of degree at most $m-1$ in each coordinate, $m\ge2$ an integer. Given $m+\lceil m\log r\rceil$ arbitrary bases of $\mathbb R^r$, there are $k$ occurrences, each used only once, whose iterated directional derivative of $F$ is a nonzero constant. Repeated vectors in different bases count separately.

## Why it works

CHECKED. Within one basis keep taking a nonzero directional derivative along a fresh member until no such choice remains. If the starting degree was $n$ and $\ell$ vectors were used, the result is invariant along the span of the $r-\ell$ unused ones. Choose $\ell$ original coordinate axes complementary to this span. Restriction to those axes preserves nonvanishing and degree by translation invariance and homogeneity. Coordinate degree caps survive differentiation. Hence $n-\ell\le\ell(m-1)$, so remaining degree is at most $(1-1/m)n$. Starting from $k\le r(m-1)$, $\lceil m\log r\rceil$ rounds leave at most $m-1$. Even $m-1$ more bases suffice.

## Limits

CHECKED. Positive characteristic can kill all first derivatives of a nonconstant power. In incidence applications a direction may be a linear combination of point derivatives. To select one actual point per derivative by multilinearity, disjoint witness pools or a separate collision argument are needed. I have not checked the full probabilistic construction.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED no direct use. Nonvanishing does not give a uniform lower bound on a matrix element or an upper bound on excited weight.
