---
name: Sharp mixed-error quadrature for monotone responses
does: Uses geometric interval widths to bound a nonnegative increasing integral up to a prescribed relative factor and minimax additive loss.
use_when: Point samples of a monotone response are available and both one-sided and additive errors matter.
kind: bound
field: Approximation theory and statistical mechanics
status: proved
checked: CHECKED the telescoping sums and the adaptive adversary inequality by hand.
source: https://zenodo.org/records/25872884/files/Wilson_IV_Tilts_v1_EN.pdf · Ken Umeno, Theorem 2, §§2–3.
found: 2027-01-01
---

## Statement

**PROVED.** Let $g:[0,1]\to[0,M]$ be nondecreasing, $g(0)=0$, $M>0$, and allow at most $m\ge0$ exact deterministic interior queries. For $r\ge1$ the smallest possible $e$ in $P\le\int g\le rP+eM$ is $1/D$, $D=\sum_{i=0}^m r^i$. Use $t_0=1$, $t_{i+1}=t_i-r^i/D$, $P=D^{-1}\sum_{i=0}^{m-1}r^i g(t_{i+1})$.

## Why it works

**PROVED.** Shifting the upper sum by one index gives $rP+g(1)/D$. For the adaptive lower bound reply with $Mt/(1+\alpha(1-t))$, $\alpha=r^{m+1}-1$. After sorting the queries, the jumps between consecutive heights can be anywhere in their respective gaps. For $r=1$ the possible normalized integral width is a sum of squared interval lengths. For $r>1$, set $z_i=(1+\alpha(1-t_{i+1}))/(1+\alpha(1-t_i))$. They multiply to $r^{m+1}$. In the upper extreme minus $r$ times the lower extreme, the surplus over $1/D$ is $(1+\alpha)\alpha^{-2}\sum_i[z_i+r/z_i-(1+r)]$. Each bracket is at least $(r-1)\log(z_i/r)$, which sums to zero.

## Limits

**CHECKED.** Three queries at $8/15,12/15,14/15$ allow factor two and additive allowance $M/15$. At factor one the residual is $M/(m+1)$. The lower bound applies to the whole monotone class. Extra analytic structure can change it.

## Tried on

- Yang–Mills mass gap (2027-01-01) · **ARGUED · Failed for separate pressures.** The lane multiplies a difference of plaquette means by a fourth power of the side. A relative error on each extensive term destroys cancellation. Test monotonicity and positivity of the difference before selecting the grid.
