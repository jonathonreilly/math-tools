---
name: Illumination by the largest relative barycentric coordinate
does: Choose one of five fixed contact directions for each boundary point using a diameter test at its antipode.
use_when: A constant-width body nearly saturates the circumradius bound, but the contact simplex inradius alone is insufficient.
kind: construction
field: Convex geometry
status: proved
checked: CHECKED (Codex) by the row defect identity, extremal-coordinate variance inequality and conversion of failed illumination to a scalar inequality. Lean verified the final square identity and discriminant sign.
source: https://github.com/SatoriYoukai/borsuk-illumination/blob/98c0ef133769d0cd2b3e6b01e19bc097ffa5cc6c/main.pdf pp. 2, 4–5, §4, eqs. (5)–(8)
found: 2026-12-28
---

## Statement

PROVED. Let $K\subset\mathbb R^4$ be a compact convex body of constant width one with smallest enclosing ball centered at zero and squared radius $397/1000\le r\le2/5$. Take any minimal set of contact points $p_i$ containing zero in its convex hull. It has five members with positive barycentric weights $\lambda_i$ at zero. For $x\in\partial K$ write $x=\sum\lambda_i a_i p_i$, $\sum\lambda_i a_i=0$. Choose any $j$ maximizing $a_j$. The direction $-p_j$ enters the interior at $x$.

## Why it works

PROVED. For $k$ contacts the variance identity gives $r\le(k-1)/(2k)$, forcing five. The nearest facet distance $h$ satisfies $h^2\ge r-3/8$ by the same bound at the foot. Hence $\lambda_i\ge h/(h+\sqrt r)\ge\ell=.19$. Put $N=|x|^2$, $\kappa=1/2-r$, $M=\max a_i$, $-m=\min a_i$.
CHECKED. The Gram matrix has entries $-\kappa+\delta_{ij}/2+E_{ij}$ with $E_{ii}=0$, $E_{ij}=(1-|p_i-p_j|^2)/2$ off diagonal. Thus $2\sum_j\lambda_jE_{ij}=2\kappa-\lambda_i\le.016$. Using $2a_i a_j\le a_i^2+a_j^2$ yields $N\le\kappa\sum\lambda_i a_i^2\le\kappa mM$ by averaging $(a_i+m)(M-a_i)$.

PROVED. The bounds $M\le\sqrt N/h$ and $2p_i\cdot x\ge N+r-1$ at the minimum give $m\le m_0=(10-14N)/3$. Hence $M\ge M_0=7N/2$ and $p_j\cdot x\ge P=(\ell M_0-.016m_0)/2$. If illumination fails, a supporting unit normal $w$ has $p_j\cdot w\le0$ and constant width gives $y=x-w\in K$. Now $p_i\cdot y\ge-B$ for $B=(1-r-|y|^2)/2$, while $p_j\cdot y\ge P$. Shift all $a_i$ by $m_0$ to obtain nonnegative coefficients. Then $x\cdot y=(N-r)/2-B\ge-m_0B+Z(P+B)$ with $Z=\ell(M_0+m_0)$. Inserting $B\le (N+.103)/2$ after checking the multiplier is positive forces $7705873N^2-3171397N+338620\le0$, impossible by discriminant.

## Limits

ARGUED. The direction choice depends on $x$ but the five candidates do not. The argument uses constant width at $y$ and the small deficit in every Gram row. The paper’s separate small-radius tables were not independently checked.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no contact simplex with an antipode rule.
- Illumination problem for constant-width bodies (2026-12-28) — ARGUED try the same weighted row bounds in the intermediate radius range. Stop when the final quadratic admits a feasible root.
