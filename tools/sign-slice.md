---
name: A central cube slice for weighted sign changes
does: Control a sum of deletion effects by evaluating the density of uniform noise at a Rademacher sum.
use_when: Deleting one coordinate changes a sign and direct small-ball estimates lose a harmonic constant.
kind: bound
field: Random polynomials
status: proved
checked: CHECKED by Codex (deriving the slice normalization, negative cross terms and boundary factor four).
source: https://hexagonmath.org/2612.07471v2 §3 and supplement S, Kicks at random times, key inequality and increments
found: 2026-12-27
---

## Statement

PROVED. For $k\ge2$, $a_i>0$, take independent fair signs $\epsilon_i$, independent uniforms $U_i$ on $[0,1]$ and $U'_i$ on $[-1,1]$, all independent. Write $\Sigma=\sum a_i\epsilon_i$, $Y=\sum a_i\epsilon_i U_i$, $Z=\sum a_i U'_i$ with continuous density $f$, $M=f(0)$, and $Y_{-i}$ for deletion. Then
$$
\mathbb E f(\Sigma)=M/2,\quad
\mathbb E|\Sigma|f(\Sigma)\le1/4,\quad \Pr(Z>|\Sigma|)\le1/4,
$$
$$
\sum_i\mathbb E[\operatorname{sgn}Y-\operatorname{sgn}Y_{-i}\mid\epsilon]=4\Sigma f(\Sigma).
$$
For magnitudes with every nonempty signed subsum nonzero, the expected number of passages through zero by a particle at rest at zero receiving these signed velocity increments at independent uniform times in $[0,1]$, then coasting forever, is at most $(H_k-1+1/2)/2$.

## Why it works

CHECKED. Write $\langle\cdot\rangle$ for the unnormalized slice at $Z=0$ (slab limit divided by thickness). The uniforms $(\epsilon_i+U'_i)/2$ have signs $\epsilon_i$, so $\mathbb E\Psi(\Sigma)f(\Sigma)=\langle\Psi(\sum a_i\operatorname{sgn}u_i)\rangle/2$. Integration by parts with $1-U_i$ against a smoothed sign gives the deletion formula since $Y$ has conditional density $2f(2y-\Sigma)$. Multiplication by $\operatorname{sgn}\Sigma$ and averaging over last deletions telescopes the tail probabilities with weights $1/k$.

PROVED. If $2a_iM\ge1/2$ for some $i$, unimodality of the remaining sum gives $f(1/(2M))\le M/2$. A supporting exponential there and $1+x\le e^x$ give the first absolute moment bound. Otherwise subtract $u_i$ from each sign on the slice. For $g(u)=\operatorname{sgn}u-u$ the diagonal slice means $\langle g(u_i)^2\rangle\le M/2$ follow by integrating against the remaining density $h$, using $h(a_i)\ge h(0)/2$ by log-concavity. CHECKED. Off-diagonal terms are nonpositive since solving for $u_i$ introduces a minus sign and translating an even unimodal remaining density right makes the mean of the odd, positive-on-the-right truncated $g$ nonnegative. Cauchy–Schwarz gives $\|a\|_2M/(2\sqrt2)$, at most $1/4$ by Ball's cube slicing bound (CITED). The log-concave tail is at most $f(x)/(2M)$ for $x\ge0$.

## Limits

Random times matter. The discrete comparison and the source's reported formal constant 27 were not replayed. No zero additive error follows.

## Tried on

- Chad conjecture (2026-12-27). ARGUED, open. Compare deterministic times to the slice deficit at each deletion. A positive accumulated excess larger than that deficit defeats this route.
- Yang–Mills (2026-12-27). ARGUED, no use seen. Independent signs and a product uniform slice already fail for constrained plaquettes.
