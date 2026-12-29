---
name: Four-wave obstruction to a two-level law
does: Force a non-paired additive resonance from a small quartic error to two values.
use_when: The Fourier support is sparse but a real signal is nearly bimodal.
kind: rigidity
field: Fourier analysis
status: proved
checked: CHECKED the paired quartic, component decomposition and the two elementary maxima by hand.
source: https://github.com/pxawtyy/math/blob/8cfa7f518609080d224b51427bc765d32bd3c69a/Erdos28/papers/paper12/paper12.pdf Theorem 5.1 pp. 19–20
found: 2026-12-28
---

## Statement

PROVED (finite version). On a finite abelian group with uniform law let real $R$ have mean 2 and variance 2. The Fourier support of $Y=R-2$ must contain no elements of order two or three for this test. If every zero-sum quadruple in that support is two opposite pairs, then
$E[(R-1)^2(R-4)^2]\ge(833-153\sqrt{17})/128$.
If the support also contains no pair $\xi,2\xi$, the bound improves to $8-8/\sqrt3$.

## Why it works

CHECKED. Write $x_i=|\widehat Y(\xi_i)|^2$ for one representative per opposite pair with normalized Fourier coefficients. Then $\sum x_i=1$, $EY^4=12-6\sum x_i^2$ and the loss is $10-6\sum x_i^2-2EY^3$. Two inequivalent triples sharing a pair would, after orienting and subtracting, give a forbidden quadruple. Thus components are singletons, triangles or doublets. Normalize their weights to sum one inside each component. Bounding powers $W^{3/2},W^2$ by its mass $W$, the cost per mass is at most 6, $6\sum t_i^2+24\sqrt{t_1t_2t_3}$ or $6(y^2+(1-y)^2)+12y\sqrt{1-y}$. An unequal interior stationary pair for the triangle would force the third coordinate equal to the square root of the product. Applying this to all unequal pairs excludes any unequal interior optimum. The boundary costs at most 6, equality of coordinates gives $2+8/\sqrt3$. In the doublet substitute $u=\sqrt{1-y}$, obtaining derivative $12(u-1)(4u^2+u-1)$, maximal value $(447+153\sqrt{17})/128$.

## Limits

ARGUED. A single resonance voids the hypothesis. No quantitative stability for many tiny coefficients is asserted.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · No direct use. The center already has order two and a generic transfer observable has many resonances.
- Erdős–Turán on additive bases (2026-12-28) · ARGUED. A near {1,4} representation law needs phase correlations beyond sparse paired frequencies.
