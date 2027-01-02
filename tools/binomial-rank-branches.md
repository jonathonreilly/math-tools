---
name: Bounding the ambiguity of binomial rank rules
does: Count compatible rules by branching only on adjacent even and odd support points.
use_when: The polynomial degree identifies each single component but two alternative choices can have the same leading term.
kind: counting
field: Statistical identifiability
status: proved
checked: Top coefficient, degree loss and simultaneous equality cases by Codex
source: https://github.com/wwLoverZP/math-drafts-ai-assisted/blob/29f9e10e53fa6648b5ef15b8de694bb1c08bccd2/04_ATIVACAO_LATENTE/manuscript.pdf pp. 3–5, Lemma 2.1 and Theorems 2.2–2.3
found: 2026-12-26
---

## Statement

PROVED. Fix a finite support $T$ of positive counts, known masses $p_n>0$ on $T$ and remaining mass $p_0\ge0$. A rule chooses $1\le r(n)\le n$. Observe the polynomial
$$p_0+\sum_{n\in T}p_n\sum_{j<r(n)}\binom nj x^j(1-x)^{n-j}$$
with $j\ge0$, or values determining it. At most $2^{\#\{h\ge1:2h,2h+1\in T\}}$ rules agree. Some positive masses and curve attain the bound for each support.

## Why it works

Descend in $n$ and subtract the chosen terms. The leading coefficient divided by $p_n$ is $(-1)^{n-r+1}\binom{n-1}{r-1}$. A tie requires odd $n$ and reflected ranks. Differentiate the contrast of two ranks $a,b+1$, $1\le a\le b<n$. With $z=x/(1-x)$ the derivative is $n(1-x)^{n-1}$ times
$$\binom{n-1}{a-1}z^{a-1}-\binom{n-1}b z^b.$$
CHECKED. At $z=-1$ any zero is simple. A lost leading degree therefore leaves exactly degree $n-1$, so both branches survive only if that count occurs. Reject every residual above the next available degree and check the final zero polynomial. For equality, on each $2h,2h+1$ pair switch the ranks $(h+1,h)$ to $(h,h+2)$ with $p_{2h}/p_{2h+1}=(2h+1)/(h+1)$. The middle terms cancel by $x+(1-x)=1$.

## Limits

Known masses and determining observations matter. There is no largest degree on an infinite support. CHECKED by [direct polynomial expansion](../work/2026-12-25/b20/finite-checks.py) for all 1,771 rank pairs at counts through 22 and all ten displayed switches for $h\le10$. I did not replay the four-count enumeration.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use seen. A lattice character expansion does not come with finite degree and a one-degree loss bound.
