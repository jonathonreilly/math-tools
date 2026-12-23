---
name: Amplifying linear rank ratios with truncated jets
does: Find a short sum of cone elements attaining nearly maximal rank for a polynomial matrix.
use_when: A greedy increase of ordinary rank stalls where minors have high vanishing order.
kind: algebraic
field: Algebraic geometry and complexity
status: proved
checked: Codex by hand, checked the Smith contributions and iteration count
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000159-rank-method-barrier/tex/amplify.tex#L5-L74 (Amplification, generic line and progress in large characteristic)
found: 2026-12-22
---

## Statement

PROVED in the following range. Let $W$ be finite-dimensional over an infinite field $K$, $X\subset W$ nonempty and closed under scalar multiplication. Assume for every linear matrix map $L$ of any size that $\max_W\operatorname{rank}L\le v\max_X\operatorname{rank}L$ with $v\ge1$. For a polynomial matrix $N$ on $W$ of degree $\le a$, integer $a\ge1$, and $0<\delta<1$, put $J=\lceil2a/\delta\rceil-1$. Assume characteristic zero or greater than $J$. A sum of at most $4va^2/\delta^2$ elements of $X$ attains at least $(1-\delta)\max_W\operatorname{rank}N$.

## Why it works

CHECKED. Restrict to a generically invertible maximal minor of size $R$, ignoring the trivial zero case. For generic $z$ take the Smith orders $\sigma_i$ of $N(f+tz)$ over $K(z)[[t]]$. Their sum is at most $aR$. Its rank modulo $t^j$ as a $K(z)$-linear map is $r_j=\sum_i(j-\sigma_i)_+$. If ordinary rank is too small more than $\delta R/2$ orders lie in $[1,J]$.

Take the direct sum of the directional derivative maps from kernel to cokernel at these truncations. In direction $z$ differentiate the Smith decomposition. The two basis derivatives die, and $\sigma t^{\sigma-1}$ contributes rank one exactly at $j=\sigma>0$. The linear ratio therefore finds a direction in $X$ of rank above $\delta R/(2v)$. One can specialize the rational coefficients to the infinite base field keeping a witnessing minor nonzero and increasing no ranks on $X$ (clear common denominators first). A generic scalar step gains at least this much in $\sum r_j$ by bordered minors. That sum ranges over length at most $JaR$. Start at zero.

## Limits

At characteristic dividing an order the derivative can vanish. The source uses separate Hasse-derivative arguments for small characteristic, unchecked here. No bound on numerical conditioning.

## Tried on

- Yang–Mills (2026-12-22) — No direct use. Near-maximal algebraic rank can coexist with arbitrarily small nonleading transfer weights.
- Algebraic circuit lower bounds (2026-12-22) — PROVED application as a barrier. ARGUED, test proposed separating matrices for a polynomial relative gap and low coefficient degree.
