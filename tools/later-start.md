---
name: Matching at the later segment start
does: Turn cancellation at a cut into a squared saving in a segment representation cost.
use_when: Intervals crossing a boundary have comparable starts but may have unrelated endpoints.
kind: bound
field: Banach space geometry
status: claimed
checked: CHECKED by Codex by recovering the difference with both labels, improving the paper's coefficient.
source: [Start costs and positive energy](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Midpoint-convexity-from-bounded-tree-potentials-and-path-costs-September-27-2026/build/sections/segments.tex#L10-L85) · [Matching across the cut](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Midpoint-convexity-from-bounded-tree-potentials-and-path-costs-September-27-2026/build/sections/segments.tex#L185-L299)
found: 2026-12-22
---

## Statement

PROVED · Use the disjoint rooted word trees $\mathbb N^{\le n}$, $n\ge1$. A list of signed real multiples of ancestor interval indicators has start mass $m_t$ equal to the total absolute weight starting at $t$. Recursively put $q_t=m_t+(\sum_{c\ {\rm child}}q_c^2)^{1/2}$ and let $M(m)$ be the Euclidean norm of the root values. Define $N(z)$ by infimizing $M$ over countable lists giving $z$ of finite cost. For $p$ supported on a finite ancestral set $C$ and $y$ zero there, the paper obtains $\max_\pm N(p\pm y)^2\ge N(p)^2+N(y)^2/64$.

CHECKED · The same construction gives $1/16$ in place of $1/64$.

## Why it works

Halve and concatenate near-minimizing endpoint lists, retaining labels $\ell=\pm1$ separate from coefficient signs. They now synthesize $p$, or $y$ after multiplying weights by $\ell$. At each first exterior vertex pair equal portions of opposite weight. This exhausts the crossing mass since $p$ vanishes there. The starts in each pair are comparable. Save the later weight in absolute value at its start, breaking ties arbitrarily, plus all mass starting strictly below the frontier. Call this array $r$. Shortening the earlier interval to just before the later start and dropping both on ties recovers $p$ with start mass at most $m-r$. The recursion gives $M(m)^2\ge M(m-r)^2+M(r)^2$ by the two-dimensional triangle inequality up the tree.

For $y$ use **both** relabeled lists on the exterior. In each pair start each piece at the later start, subtracting the interval from there through the last head vertex if needed. This realizes both exterior pieces at cost at most four times the saved weight at that same start. Deeper pieces stay in place. Thus $N(y)\le4M(r)$ with no final doubling. Let the cost errors vanish.

## Limits

Each interval meets at most one first exterior vertex. Countable matching uses intersections of consecutive intervals of positive and negative weights on equal finite mass lines. This cost differs from disjoint-segment duality and from a root-path cost.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED No direct application seen. Two sheets crossing the same cut need not have comparable histories, and shortening a sheet can change its gauge boundary.
