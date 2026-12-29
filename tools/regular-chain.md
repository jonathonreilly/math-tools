---
name: Average on octaves and recover every regular scale
does: Closes a comparison with an unknown integral error even when the inequality is available only at separated regular endpoints.
use_when: Taking a supremum over small scales would assume the finiteness one wants to prove.
kind: multiscale
field: Analysis and geometric flows
status: proved
checked: Codex derived the abstract version below, including the constants and reconstruction. The geometric production of the comparison is an input.
source: https://doi.org/10.5281/zenodo.25643140 §4.2, p. 17 and Appendix C.4, (C.25) and the iteration on pp. 67–68.
found: 2026-12-28
---

## Statement

**CHECKED abstract version of a PROVED step.** Let $R$ have full measure in $(0,2D]$, $D>0$. Let $g\ge0$ be locally integrable there, finite on $R$, and $\phi\ge0$ measurable. For $u,v\in R$ with $2\le v/u\le3$ suppose
$$
g(u)\le g(v)+\int_u^v(g+C)\phi+b(v-u),\qquad b,C\ge0 .
$$
Set $s_j=2^{-j}D$ and take $\epsilon_j\ge s_j\operatorname{ess\,sup}_{[s_j,4s_j]\cap(0,2D]}\phi$ for $j\ge0$, with $\sum_j\epsilon_j\le1/10$. Suppose $M=\sup_{R\cap[D/2,2D]}g<\infty$. Then, with $B=2M+C+4bD$, every regular point satisfies
$$
g(u)\le M+(B+C)/10+2bD .
$$

## Why it works

**CHECKED.** Write $G(s)=s^{-1}\int_s^{2s}g$. For $s=s_j$, $j\ge1$, average the comparison for $(u,2u)$ over $[s,2s]$. Both endpoints are regular almost everywhere. Bound the inner integral on $[s,4s]$ and collect the term containing the unknown average on the left. This gives
$$
(1-\epsilon_j)G(s)\le(1+2\epsilon_j)G(2s)+3C\epsilon_j+3bs/2.
$$
Division bounds the three coefficients by $e^{4\epsilon_j}$, $4\epsilon_j$ and $2s$ respectively. The accumulated product is below two and $\sum_{j\ge1}s_j=D$. Thus every $G(s_j)\le B$.

From any regular $u<D/2$ choose successively regular successors with ratios in $(2,3)$ until reaching $[D/2,2D]$. The intervals have disjoint interiors and their total length is at most $2D$. Telescope once. Each octave contributes at most $\epsilon_j(B+C)$ to the integral, including the end octaves. This recovers exceptional starting points in $R$ that averaging alone would miss.

**PROVED in the paper.** The application takes a positive part of a negative Gaussian average of the logarithmic local scale after subtracting a threshold. Its annular error has octave size bounded by a constant times $(r_0^2/s)^{3/2}\exp(-r_0^2/(80s))$. Starting sufficiently far below $r_0^2$ makes the sum small.

## Limits

**CHECKED.** A fixed positive loss per octave can accumulate indefinitely. For example $g(u)=\log(2D/u)$, $C=1$, $\phi(u)=1/u$ and $b=0$ satisfy the comparison while $g$ diverges. A statement for almost every pair also needs special care because the curve $v=2u$ has planar measure zero.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28), conditional.** Apply only after deriving an adjacent-scale comparison for a nonnegative excess over a bulk-subtracted bound. Test the accumulated error on refinements of one fixed physical box. A constant loss per octave or estimates only at isolated integer sides with no averaging substitute kills this use. The argument cannot make the initial excess small.
