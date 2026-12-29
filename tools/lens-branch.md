---
name: Counting reflected roots on a monotone implicit branch
does: Certify ten exterior lens images by bracketing a single real residual on one implicit branch.
use_when: Reflection doubles off-axis roots and one component of a complex equation is monotone after division.
kind: counterexample
field: Harmonic mappings and gravitational lensing
status: proved
checked: Codex checked the branch and exterior bounds by hand and a new integer Taylor table with Lean 4.33.1, no axioms. Root uniqueness for the residual and the author's code were not checked.
source: https://doi.org/10.5281/zenodo.25619911 §2, pp. 1–2, Theorem 1 and Tables 1–2
found: 2026-12-28
---

## Statement

**PROVED.** With principal arcsine, $c=2.028,\ \alpha=-0.132,\ w=0.927$, the equation
$$\zeta=\arcsin(c/\bar\zeta)+iw+\alpha\bar\zeta$$
has at least ten distinct solutions outside the ellipse centered at zero with real foci $\pm c$ and semiaxis ratio $b/a=1/40$. In particular $a^2=1600c^2/1599$.

## Why it works

**PROVED / CHECKED.** Write $p=1-\alpha,\ q=1+\alpha$. On the axis use $y\sinh(qy-w)=c$. Residual signs at $-.85,-.8,2,2.1$ are $+,-,-,+$. Off-axis set $\zeta=x-it$, $x,t>0$, $T=qt+w$. In the principal strip $0<px<\pi/2$ the sine equation splits into
$$x\cot(px)=t\coth T,\qquad R=x\sin(px)\cosh T+t\cos(px)\sinh T-c=0.$$
The left side of the first equation decreases from $1/p$ to zero (use $\sin(2u)<2u$), the right side increases since $\sinh T\cosh T>qt$. Thus its solution $x(t)$ is continuous decreasing wherever it exists. The last bracket below guarantees existence all the way to $.81$. The four sign changes give four roots, mirrored by $\zeta\mapsto-\bar\zeta$.

**CHECKED · replacement brackets.** In each column take $x\in10^{-8}[k-1,k+2]$.

| $t$ | .043 | .09 | .22 | .50 | .81 |
|---|---:|---:|---:|---:|---:|
| $k$ | 134994255 | 130827246 | 118839391 | 87929007 | 15196497 |
| $R$ | − | + | − | + | − |

At the two ends $x\cos(px)\sinh T-t\sin(px)\cosh T$ has signs $+,-$ and $R$ has the displayed sign at both. It holds in between since $\partial_x R=\sin(px)(\cosh T-pt\sinh T)+px\cos(px)\cosh T>0$. The first root has $x>1.30,\ t>.043$, giving $x^2+1600t^2>a^2$ directly. Every remaining root has $|y|\ge.09>b$.

**CHECKED.** The batch's work/Lens.lean checks these integer comparisons with margin $10^{-11}$, including the two axial brackets. Each sine, cosine or hyperbolic value uses degree 24, flooring each unsigned term at scale $10^{20}$ before summing by degree modulo four. On these arguments ($<2$), Taylor error is at most $8\cdot2^{25}/25!$, plus $25\cdot10^{-20}$ rounding, together below $2\cdot10^{-17}$. Circular sine and cosine are nonnegative in the chosen strip, so truncating a negative rounded difference to zero cannot increase error. With function magnitudes below eight and coordinates below three, errors in either comparison are below $10^{-14}$. This error analysis is by hand.

## Limits

**CHECKED.** No root count upper bound follows. A wrong inverse branch or checking the ellipse only at a rounded approximate zero can invalidate a count.

## Tried on

- **ARGUED · Maximum image count with shear (2026-12-28), open in §3.** To exceed ten on the same branch seek two additional alternating signs while retaining the exterior margin.
- **ARGUED · Yang–Mills (2026-12-28), no use seen.** There is no corresponding one-parameter monotone elimination in the real Wilson integral.
