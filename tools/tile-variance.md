---
name: A dyadic variance bound from boundary-sized fluctuations
does: Makes a centered cutting error subextensive in variance even when a perimeter bound is at the fluctuation scale.
use_when: A square has independent inputs and its core cancels exactly when isolated in two energies.
kind: concentration
field: Disordered quantum systems
status: proved
checked: CHECKED the martingale normalization, scale budget and critical dimension by hand.
source: https://hexagonmath.org/2612.05758v1 appendix, variance of cutting the torus
found: 2026-12-22
---

## Statement

PROVED. On the honeycomb torus with $L\ge4$ use cells $r\in(\mathbb Z/L)^2$ with spins $A_r,B_r$ and bonds from $A_r$ to $B_r,B_{r+e_1},B_{r+e_2}$ of colors $z,x,y$ respectively. Set $H=-\sum J_e\sigma_i^{\alpha(e)}\sigma_j^{\alpha(e)}$ with Pauli matrices of bond color and iid real couplings of finite second moment. For fixed $\beta\in(0,\infty]$ use $F=-\beta^{-1}\log\mathrm{Tr}\,e^{-\beta H}$ or the minimum energy at infinity. Take a regular grid of $\lfloor L/R\rfloor^2$ complete free squares of dyadic side $R\le L$, omitting all wrapping bonds. Let $W$ be $F$ on the torus minus the sum of free-square energies. Then
$$\mathrm{Var}(W)\le C L^2\left(\frac1{\log(2+\log R)}+\frac RL\right).$$

## Why it works

PROVED. Expose one tile after its exterior in recursive square order. For each subsquare of side $m$ erase a fixed-width rim in both systems. The isolated core cancels and the rest ignores its inputs. Thus its sum of Doob differences $d_i$ exceeds $C m$ in absolute value with probability $O(1/m)$ by the first two moments of the erased sum. A cell resampling bound and a second independent bound from cutting around the cell give fourth moments off the rim via $\min(A,B)^4\le A^2 B^2$.

CHECKED. Write $q_i=\mathbb E_{i-1}[d_i^2 1_{|d_i|\le R^{1/4}}]$, uniformly bounded. For a random square let $A,D$ be its two successive half averages of $q_i$ and $v$ their combined expectation. Refining averages increases mean square by at least $(A-D)^2/4$, so the expected discrepancies sum to $O(1)$ over dyadic scales.

PROVED decisive step. For $v\ge1/\log(2+\log R)$, $m\ge\sqrt R$, tilt only the last half by the product of $g(ud_i)/\mathbb E_{i-1}g(ud_i)$ with $u=K/(mv)$, $g(x)=e^x$ for $x\le1$ and $1+x$ above. The product preserves the mass of any midpoint event. Its second moment is at most $e^{C K^2/v^2}$. Outside the tail event its log is at most $C K/v-cK^2D/v^2$. If the discrepancy is small, $A\ge v/2$ has probability at least $cv^2$. The tilt forces $D<v/4$ on a subset of probability at least $cv^2e^{-C/v}$ for fixed large $K$. This charges every large scale at least $c e^{-C'/v}$. Summing gives the stated double logarithm. Resampling whole tiles controls the total.

## Limits

ARGUED. The estimate is centered. It gives no mean free-energy bound. I did not audit the CLT. With a four-dimensional block and a raw cubic boundary cost the log of the tilt has an extra power of side relative to a fluctuation-scale normalization.

## Tried on

- Yang–Mills (2026-12-22). CHECKED failure of direct scaling. At side $m$, a tilt of order $m^{-2}$ times a surface cost $m^3$ grows like $m$. Also the Wilson links are correlated. Reconsider only for an independently exposed representation with a reduced boundary cost and a separate mean estimate.
