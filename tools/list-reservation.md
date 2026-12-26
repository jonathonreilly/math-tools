---
name: List-color deletion by reserving colors only where needed
does: Bound the loss of list chromatic number from deleting a small core and an arbitrarily large sparse part.
use_when: The same colors recur in many lists and only a few outside vertices see much of the core.
kind: bound
field: Graph coloring
status: proved
checked: Codex derived a finite version with the small-core choosability input explicit and checked the exceptional-vertex injection.
source: https://github.com/openai/math/blob/25d68c071b/preprints/A-linear-list-coloring-bound-in-terms-of-the-Hadwiger-number-September-23-2026/paper.pdf §§3–4, high-neighbor count and additive list-coloring loss, §7, path histories
found: 2026-12-26
---

## Statement

PROVED. Let $\ell$ denote list chromatic number (zero on the empty graph). For fixed integer $d\ge0$ and all sufficiently large $t$, let $P$ be a finite simple graph with no $K_t$ minor and $X,Y$ disjoint, $|X|\le t^{11/10}$. Require $P[Y]$ to be $dt$-degenerate and every vertex outside both sets to have at most $dt$ neighbors in $Y$. Then
$$\ell(P-X-Y)\ge\ell(P)-(4L+d+5)t,$$
where $L\ge1$ is the paper's absolute integer for $Lt$-choosability of such small minor-free cores.

CHECKED finite version. For $t\ge2$ it suffices to assume directly that $\ell(P[X])\le Lt$, that $P$ has no subdivision of $K_t$ and that
$$(|X|+\tbinom{|X|}{2})e^{-2\eta Lt}<1,\quad
\eta=\min((1-\log2)/2,2\log2-1).$$

## Why it works

PROVED. Assign each outside vertex with at least $t$ neighbors in $X$ a fresh unordered pair among them. Failure gives a subdivision through previously assigned distinct vertices, so there are at most $\binom{|X|}2$ exceptional vertices. Trim every list to $u=\ell(P-X-Y)+(4L+d+5)t$. Reserve each color globally with probability $2Lt/u$. Each list has binomial reserved count of mean $2Lt$. The exponential moment at $\pm\log2$ gives the displayed failure bound for having fewer than $Lt$ anywhere in $X$ or more than $4Lt$ at any exceptional vertex.

## Limits

CHECKED. Color $X$ using reservations. Elsewhere remove only colors actually used on neighbors. Exceptional lists lose at most $4Lt$, others fewer than $t$. Greedily color $Y$ in reverse degeneracy order. The final lists lose at most another $dt$. Discarding all reserves everywhere would need a union bound depending on the graph order. The paper's small-core argument uses CITED fractional coloring, connectivity extraction and terminal grouping. I did not audit its entire recursive minor construction.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. Wilson interactions do not supply a global palette or a minor-exclusion bound at the needed scale. The idea to test only high-load sites would need a separate weighted incidence lemma.
