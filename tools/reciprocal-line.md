---
name: Reciprocal output line of an optimal product formula
does: Recovers a generating two-plane from the output vectors of a sharp multilinear algorithm.
use_when: A rank decomposition has just enough terms for simultaneous kernel substitutions.
kind: rigidity
field: Multilinear algebra
status: proved
checked: CHECKED by Codex by dimension counting and diagonal evaluation, including degree two.
source: https://hexagonmath.org/2612.08207v2, §5, Recovering a projective line from the outputs
found: 2026-12-26
---

## Statement

PROVED. Let $K/F$ be a field extension of finite degree $d\ge2$, $n\ge2$, $s=n(d-1)+1$. Suppose for all $x_i\in K$,
\[
\prod_i x_i=\sum_{j=1}^s v_j\prod_i\ell_{ij}(x_i)
\]
with $v_j\in K$ and $\ell_{ij}:K\to F$ linear over $F$. Then every $v_j\ne0$, and $u_j=v_j^{-1}$ represent distinct projective points in a single two-dimensional $F$-space $W\subset K$. For any basis $e,f$ of $W$, $K=F(f/e)$. In particular a finite $F$ permits at most $|F|+1$ rows at this length.

## Why it works

CHECKED. An input can kill any $d-1$ rows and cannot kill $d$ without vanishing, as the remaining rows could be killed on the other inputs. Thus each such kernel specifies a line $X_i(S)$. Kill all rows except one to see each output is nonzero. For a fixed $d$-set $T$, kill its complement using other inputs, with product $a$. Then $X_i(T-j)=[v_j/a]$. Dividing by $\prod_{k\in T-j}[u_k]$ gives the same ratio for every $j$. Exchanges connect all subsets of size $d-1$, giving $X_i(S)=[c_i\prod_{k\in S}u_k]$.

For any three rows choose $d-2$ others. Multiplying the three reciprocals by the same factor places them on different lines in the common two-dimensional kernel of those others. Hence all lie in one plane. The products for $T-j$ form a basis by diagonal evaluation on $T$. Dividing that basis by $c_i e^{d-1}$ puts it in $F(f/e)$.

## Limits

The count of spare rows uses $s\ge d+1$. For $d=2$ the auxiliary set is empty. Extra terms break isolation. I did not check the full classification or the finite-field doubling theorem.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no direct use. Matrix products admit zero divisors, and a real quaternion model loses the commutative exchange identity.
