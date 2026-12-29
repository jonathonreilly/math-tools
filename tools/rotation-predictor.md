---
name: Maximal correlation by a rotation fixing one observation
does: Bounds the best nonlinear prediction of one projection of a tilted uniform quaternion from another.
use_when: Two scalar observations share one link and the link has at least one unused rotation direction.
kind: bound
field: Probability and lattice gauge theory
status: proved
checked: Read Proposition 4.1 and checked the conditional-expectation identities by hand in the 27 December scan. No kernel replay.
source: https://doi.org/10.5281/zenodo.25690991 §§3–4, Proposition 4.1
found: 2026-12-27
---

## Statement

PROVED in the cited paper. Give $U\in S^3$ normalized surface law tilted by $e^{h\cdot U}$ for $h\in\mathbb R^4$. For unit vectors $a,b$, put $X=a\cdot U,\ Y=b\cdot U,\ c=a\cdot b,\ s^2=1-c^2>0$. Let $\rho$ be the supremum of the correlation of real square-integrable nonconstant functions of $X$ and $Y$. Put $A=h\cdot a,\ H=|h-Aa|$. Then
$$
 (1-\rho^2)^{-1}\le (69+4H)/s^2.
$$
If $h=\beta(a+b+a_3+a_4)$ with unit $a_3,a_4$ and $\beta\ge1$, the inverse loss is at most $122000(1+4\beta-A)^3/(\beta s^2)$.

## Why it works

CHECKED. Write $e=(a-cb)/s$, take unit $z\perp a,b,h$, and rotate in their plane with $\Theta X=s\zeta$ for $\zeta=z\cdot U$. For smooth compactly supported centered $f$ of norm one define $\phi$ by $(p\phi)'=pf$ with zero boundary flux, using marginal density $p$ of $X$. Then
$$
 D=e^{-h\cdot U}\Theta\left(e^{h\cdot U}\frac{\zeta\phi(X)}{s E(\zeta^2\mid X)}\right)
$$
has conditional means zero given $Y$ and $f(X)$ given $X$. Thus $\|f(X)-g(Y)\|_2\ge1/\|D\|_2$. The paper bounds the cost by the marginal identity $\int[(\phi')^2-(\log p)''\phi^2]p=1$ and conditional spherical moments. Density extends the estimate.

## Limits

The axes can nearly agree. No uniform strict loss holds for each environment. For the circle, high cosine harmonics can agree arbitrarily well even for two different axes and fixed bounded positive tilt bounded away from zero. Full plaquette matrices sharing a link determine each other conditionally.

## Tried on

- Yang–Mills (2026-12-27), ARGUED, open. For six staples use $H^2\le10\beta(1+6\beta-A)$ in the proof, changing the numerical constant. Reject a transfer step if it also needs full matrix coordinates. See the companion path estimate in the same scan.

