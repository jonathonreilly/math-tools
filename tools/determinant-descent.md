---
name: Descending the first variation of a determinant cocycle
does: Remove lift-dependent translation coordinates from a degree-three group cocycle by a two-cochain in characteristic three.
use_when: An affine action has a finite quotient but integral periods see lattice translations.
kind: algebraic
field: Group cohomology and algebraic geometry
status: proved
checked: CHECKED the two coboundary expansions directly. The integer period certificate was not replayed.
source: https://hexagonmath.org/2612.08246v2 §8 Detecting a denominator on the third lattice, removing mixed arguments
found: 2026-12-26
---

## Statement

PROVED. Put $R=\mathbb F_3[\pi]/(\pi^2)$. Suppose a group $\Gamma$ acts via $m_g=U_g+\pi V_g\in SL_3(R)$ and $v_g=a_g+\pi b_g\in R^3$ satisfies $v_{gh}=v_g+m_g v_h$. Suppose $a,U,V$ factor through $\Gamma/L$ for a normal subgroup $L$. Let $[D]_\pi$ denote the linear coefficient of
$$D(g,h,k)=\det(v_g,m_gv_h,m_{gh}v_k).$$
Then $[D]_\pi+\delta J$ is a normalized cocycle inflated from $\Gamma/L$, for
$$J(g,h)=\det(b_g,a_g,U_ga_h)+\det(a_g,U_gb_h,U_ga_h).$$

## Why it works

CHECKED. The determinant is the invariant image of a triple cup product of crossed homomorphisms. Write $B_i$ for replacing the $i$th $a$ by $b$ in $\det(a_g,U_ga_h,U_{gh}a_k)$. Using $\delta J=J(h,k)-J(gh,k)+J(g,hk)-J(g,h)$, substitute $b_{gh}=b_g+U_gb_h+V_ga_h$. The terms involving $b$ from the first determinant of $J$ are $-B_1+B_2$, and from the second are $B_2-B_3$. Adding $B_1+B_2+B_3$ leaves $3B_2=0$. All remaining terms use quotient data. Normalization follows at the identity and then on $L$.

## Limits

This proves descent of a representative, not injectivity of inflation. The source relates affine bar-simplex integrals to $D$ divided by a factorial and a lattice scale, then tests coboundaries by a separate integral obstruction. I did not verify the full classification, descent to a number field or the finite certificate.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no use for pressure. Descent modulo three does not preserve a real-valued partition function, even in a group with a centre of order three.
