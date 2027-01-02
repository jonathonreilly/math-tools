---
name: A bounded factor from high multiplicity at an integer point
does: Extract a bounded-degree bounded-height relation from proportionally high vanishing of a bivariate integer polynomial.
use_when: An auxiliary polynomial grows with an approximation parameter but the exceptional locus should have bounded complexity.
kind: algebraic
field: Diophantine approximation
status: proved
checked: Sylvester column count and integer coefficient obstruction by Codex (hand check)
source: https://hexagonmath.org/2612.09508v1 §11, Lemma 9 on multiplicity at integer points
found: 2026-12-29
---

## Statement

PROVED. Fix $C,\epsilon>0$. For $m\ge1$ let $0\ne W\in\mathbb Z[T,A]$ have total degree plus log coefficient $\ell^1$ norm at most $Cm$. Suppose the total order of vanishing at $(r,a)\in\mathbb Z^2$ is at least $\epsilon m$. For $|r|$ sufficiently large in terms of $C,\epsilon$, some primitive integer factor irreducible over $\mathbb Q$ vanishes there and has degree plus log norm bounded solely in terms of $C,\epsilon$.

## Why it works

PROVED. Mahler measure is multiplicative. Iterating the circle coefficient estimate gives $\|P\|_1\le2^{\deg_TP+\deg_AP}M(P)$. Thus total factor cost with multiplicity is $O_C(m)$. Orders add, so some factor $F$ has positive order $h$ and cost $O_{C,\epsilon}(h)$.

CHECKED. For $h\ge2$, $F(r,A)$ cannot vanish identically since $T-r$ would divide $F$. Hence $d=\deg_A F\ge h$. The nonzero $R=\operatorname{Res}_A(F,F_A)$ has log norm $O(h^2)$ by the Sylvester determinant. After translation to $X=T-r,Y=A-a$, entries in column $Y^i$ have $X$-order at least row weight minus $i$, with row weights $h,\ldots,h+d-2$ and $h-1,\ldots,h+d-2$. The smallest $2h-1$ weights are one $h-1$ and two each from $h$ through $2h-2$. Subtract $0+\cdots+(2h-2)$ to obtain $h(h-1)$. Other columns have nonnegative order. Thus $(T-r)^{h(h-1)}\mid R$ in the integer ring. Its first nonzero coefficient from the low end has magnitude at least $|r|^{h(h-1)}$, bounding $|r|$. This leaves $h=1$.

## Limits

Bound the resultant **before** translating. Translation is for orders only. This bivariate proof does not directly control a higher-dimensional singular locus. I did not audit the paper's multivariate extension or the complete finiteness proof.

## Tried on

- Yang–Mills (2026-12-29), ARGUED. No use seen. High-order analytic cancellation in a real coupling has no corresponding integer height bound.
