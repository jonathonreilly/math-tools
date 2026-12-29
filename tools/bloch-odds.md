---
name: Matrix concavity after changing Bloch radius to odds
does: Lift a scalar decreasing concave weight to a matrix inequality controlling the drift of a quadratic perspective.
use_when: A positive two-dimensional state moves as a martingale while a singular value loses or regains balance.
kind: comparison
field: Matrix analysis
status: proved
checked: CHECKED scalar Hessian, hinges and perspective inequality by hand. Specialized weight and rational certificate not checked.
source: https://github.com/diegoxfx/quantum-spin-preprints/blob/aa09278d736df9a3bc8766fed7d20906d8c2c20f/papers/bell-posteriors/bell-posteriors.pdf §7.1, (39), pp. 17–18
found: 2026-12-28
---

## Statement

PROVED. For $0<r<1$, write $G(x)=(I+x\cdot\sigma)/2$ for the qubit state with Pauli matrices $\sigma$, $x\in\mathbb R^3,\ |x|\le r$, and $\omega(s)=s/(1-s)$. If $g$ is continuous, concave and nonincreasing on $[0,\omega(r)]$, then $A(x)=g(\omega(|x|))G(x)$ is concave in positive semidefinite order. For $g>0$ and simultaneous bounded martingales $x,Z$ with $Z$ a matrix with two rows, $Z^*A(x)^{-1}Z$ has nonnegative conditional drift.

## Why it works

CHECKED. Scalarize against unit spinors with Bloch vector $u$. For $s=|x|>0$ and a direction with radial component $a$ and tangential length $b$, put $c=u\cdot x/s$. The second derivative of $(1+u\cdot x)/(1-s)$ times $(1-s)^2$ is bounded below by
$2(1+c)a^2/(1-s)-2\sqrt{1-c^2}|ab|+(1+sc)b^2/s$.
This is nonnegative by $2(1+sc)\ge s(1-s)(1-c)$. Slopes jump upward at zero. Subtract an affine term to get convexity for $\omega G$, then take a scalar maximum with zero for each positive hinge $(\omega-d)_+G$. Approximate $g$ by an affine constant minus nonnegative combinations of these hinges and $\omega$. Finally for fixed $w$, the perspective is the supremum over $y$ of $2\Re(y^*Zw)-y^*A(x)y$.

## Limits

ARGUED. Concavity is in the odds coordinate. The inverse needs positive weight and a nonsingular state. Uniform bounds may fail as r approaches one.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · Untested. A normalized fundamental two-channel conditional state could use this weight if the reference law makes the state and numerator martingales. Test the Haar average first, as a scalar color block gives x = 0 identically.
