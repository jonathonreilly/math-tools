---
name: Charging only the farther switching band
does: Bound a weighted interpolation loss once per base even when both sides switch.
use_when: Two adjacent gaps compete and the amplitudes depend monotonically on nearest distance.
kind: bound
field: Interface geometry
status: proved
checked: Codex integrated the finite-width minimizer and maximized the loss symbolically. Geometric tolerances were not replayed.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/De-Giorgis-conjecture-in-dimension-eight-September-26-2026/article.pdf Part IV §§10.6–10.8, radial interpolant, one-edge estimate and R7
found: 2026-12-26
---

## Statement

**PROVED** (ideal one-base calculation, with the paper's vanishing errors set to zero). Suppose at most two disjoint bands of half-width \(L>0\) are charged to a base of amplitude \(V>0\) and nearest distance \(\ell\). Each is traversed at most once, has gap \(\ell+u,\ u\ge0\), and if both contribute one has \(u=0\). Charge only the part where the partner amplitude \(V'\le V\). Assume there \(V'/V\ge e^{-bu}\), and the weight including the change of variables is at most \(C e^{-a(\ell+u)}\cosh^2(at)\) for \(-L\le t\le L\), with \(a,b,C>0\). For the derivative of the mixing fraction alone, the total weighted cost divided by \(M e^{-a\ell}V^2,\ M>0\), is at most
\[
 \frac{Ca}{2M\tanh(aL)}
 \left(\frac{p}{p+2}\right)^p
 \left(\frac{2}{p+2}\right)^2,\qquad p=a/b.
\]

## Why it works

**CHECKED** Mix by \(F(t)=\int_t^L\operatorname{sech}^2(as)\,ds/\int_{-L}^L\operatorname{sech}^2(as)\,ds\). Its derivative achieves the weighted Cauchy–Schwarz minimum \(a/(2\tanh(aL))\) for the energy. The switching term is \(F'(V-V')\). Assign the nonnegative integral after differentiation to the larger uncut value. The nearest side costs zero. On the other side maximize \(x^{a/b}(1-x)^2\) at \(x=p/(p+2)\) with \(x=e^{-bu}\).

**PROVED** The paper uses \(L=3,\ a=\sqrt2,\ b=1.1G_1,\ G_1\le1.001,\ C=64,\ M=32(4\sqrt2/3)\) at leading order. A receiving sheet accepts the same chord as competitor for its reach. This gives the crucial lower ratio. With uniformly vanishing ratio errors, first truncate \(u\) at a fixed large value and bound the rest by the exponential tail.

## Limits

This bounds only the mixing derivative. Tangential variations, collars, the actual phase tail and the finite slack in R7 are separate estimates. I did not re-establish them. Triple competition or two non-nearest charged sides break the count.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), no present use. A partition between coarse saddles would have to admit the same two-neighbor geometry and a shared nearest barrier. Three comparably accessible saddles already invalidate the proposed count. A more natural trial is stability of layered solutions for other double-well potentials.
