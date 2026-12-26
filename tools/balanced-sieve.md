---
name: Sieving balanced pairs before summing their marks
does: Bound a narrow balanced-semiprime loss by the harmonic mass of arbitrary supported marks with an absolute coefficient.
use_when: The width of a transition region must be chosen before the weight complexity or its supremum is known.
kind: bound
field: Sieve theory
status: conditional
checked: CHECKED by reader for residue counts, endpoint error and the uniform order of choices. The companion assumes the block sieve, proved in the principal manuscript and not independently audited here.
source: §5 block input https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Simultaneous-primitive-roots-a-conditional-lower-bound-for-prime-bases-October-4-2026/simultaneous-primitive-roots-conditional-lower-bound-prime-bases.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Simultaneous-primitive-roots-a-conditional-lower-bound-for-prime-bases-October-4-2026/build/sections/05-prime-reservoir.tex#L10-L62 | §5 balanced pairs https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Simultaneous-primitive-roots-a-conditional-lower-bound-for-prime-bases-October-4-2026/simultaneous-primitive-roots-conditional-lower-bound-prime-bases.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Simultaneous-primitive-roots-a-conditional-lower-bound-for-prime-bases-October-4-2026/build/sections/05-prime-reservoir.tex#L388-L575 | Principal §11 https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Primitive-roots-for-every-admissible-integer-base-October-4-2026/primitive-roots-all-integer-bases.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Primitive-roots-for-every-admissible-integer-base-October-4-2026/build/sections/11-sieve.tex#L1-L65
found: 2026-12-26
---

## Statement

PROVED given the CITED upper block sieve below · Let \(L=\log x,\ 0<\kappa<.01\). Give positive integers \(r\le x^{.11}\) arbitrary nonnegative weights \(w_r\), zero unless every prime divisor exceeds \(\exp(L^{.1})\). Put \(J=\sum w_r/r\). For sufficiently large \(x\), the total weight \(w_r\) of ordered triples \((r,m,n)\) with
\[
 m,n\text{ prime},\quad x<mn<2x,\quad
 x^{1/2-2\kappa}\le m,n\le x^{1/2+2\kappa},\qquad
 mn-1=4rQ,\quad Q>x^{.9}\text{ prime}
\]
is \(O((\kappa+1/L)xJ/L^2)\) with absolute constant. This abstracts the companion's upper bound. Additional nonnegative factors at most one may be dropped.

CITED · Upper sieve used here. For a finite weighted family, if joint bad masses at squarefree products \(l\) of designated primes \(\le z\) are \(Yg(l)+R(l)\), \(g\) multiplicative, \(g(1)=1,\ 0\le g(p)\le1-\eta,\ \sup_{u>1}\sum_{u<p\le u^2}g(p)\le C\), then survivor mass is \(\ll_{\eta,C}Y\prod(1-g(p))+\sum_{l\le z^{10}}|R(l)|\) up to the same constant, including the error at one.

## Why it works

CHECKED · There are \(O(\kappa L+1)\) dyadic boxes meeting the strip and hyperbola. In one, write side scales \(M_i\le2x^{.54}\), \(k=4r,\ z=x^{.002}\). Count all pairs with \(mn=1\bmod k\), then exclude \(mn=0,1\bmod p\) for odd \(p\le z,\ p\nmid r\). There are \(\varphi(k)\) base pairs and respectively \(2p-1,p-1\) forbidden pairs. Thus \(Y=M_1M_2\varphi(k)/k^2,\ g(p)=(3p-2)/p^2\). Counting endpoints in residue classes yields
\[
 |R(l)|\ll(M_1+M_2)l+kl^2,\qquad
 \sum_{l\le x^{.02}}|R(l)|\ll x^{.58}+r x^{.06}=o(x/(rL^4)).
\]
The identity \(1-g(p)=(1-1/p)^3(1-1/(p-1)^2)\), Mertens (CITED) and \(\sum_{p\mid r}1/p\le .11 L^{.9}e^{-L^{.1}}\) give \(O(L^{-3})\) for the product. Pay \(O(x/(rL^3))\) first, then multiply by \(w_r\). The constant never sees \(\sup w_r\).

## Limits

CHECKED · The excluded conditions rely on primality of all three large quantities. When only a smaller roughness threshold is available, the local density changes. The bound counts ordered pairs and needs no uniqueness of the mark.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use seen. Uniformity before summing weights is desirable, but there is no corresponding local residue product.
- Prime patterns with restricted predecessors (2026-12-26) · ARGUED, untested. Check whether auxiliary congruences preserve a power margin in the boundary error before using a comparable narrow strip.
