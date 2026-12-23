---
name: Stationary polynomial subtraction up to a critical moment
does: Remove regular terms from a singular Lyapunov exponent without expanding the stationary law.
use_when: The invariant distribution has moments strictly below the order of the singularity.
kind: comparison
field: Random matrix products
status: proved
checked: CHECKED triangular system and first omitted integer coefficient by hand
source: https://hexagonmath.org/2612.05837v1 §§4.1–4.4 pp. 10–14, especially (4.3)–(4.11)
found: 2026-12-22
---

## Statement

PROVED. Let $A\ge0$ be nonconstant, $EA^\kappa=1$, $\kappa>0$. Use fresh i.i.d. draws in $F_t(y)=A(t+y)/(1+y)$, $0<t<1$, and the stationary solution $Y_t$ obtained by iteration from zero in the past. Put $d=\lceil\kappa\rceil-1$, $m_j=EA^j$. For small $t$ there is a unique degree-at-most-$d$ polynomial $\phi_t$ with zero constant and coefficients analytic at zero such that
$$R_t(y)=\log(1+y)+E\phi_t(F_t(y))-\phi_t(y)-B(t),\qquad B(t)=E\phi_t(tA)$$
has zero Taylor coefficients through degree $d$. Then $E\log(1+Y_t)=B(t)+ER_t(Y_t)$, with uniform bounds $O(y^{d+1})$ on $[0,1]$ and $O(1+y^d+\log(1+y))$ above. For integer $\kappa$, let $X=\sum_{n\ge1}\prod_{i=1}^n A_i$. Then
$$[y^\kappa]R_0=(-1)^{\kappa+1}E[(1+X)^\kappa-X^\kappa]/\kappa.$$

## Why it works

Match coefficients of $y^i$ for $1\le i\le d$. At zero the matrix is triangular with diagonal $1-m_i>0$. Continuity gives the uniform Taylor bounds. Iteration is dominated by $tX$, whose moments below $\kappa$ are finite by geometric summation. Stationarity cancels the added difference. CHECKED at zero that $\phi_j(0)=(-1)^{j+1}E(1+X)^j/j$ by $X\overset d=A(1+X')$ with an independent copy. The binomial expansion then stops just before $EX^\kappa$, giving the displayed difference.

## Limits

Never separate the two expectations in the last difference. At the critical degree the diagonal is zero. The paper also uses renewal theory and, off integer orders, reverses a tilted product to cancel the corrector. I did not reprove those limits or its statistical experiment results.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. Untested. Try subtracting local terms before estimating a winding remainder. Kill the proposal if the two tori need different counterterms or the inverse on the selected polynomial space diverges with refinement. No stationary recursion has been found for that use.
