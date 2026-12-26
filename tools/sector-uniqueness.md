---
name: Quasianalyticity with summable angular loss
does: Rule out nonzero bounded holomorphic remainders flat to all exponential orders on a sector approaching a half-plane.
use_when: Changes of asymptotic parameter shrink a complex domain differently on successive dyadic shells.
kind: rigidity
field: Complex analysis
status: proved
checked: Codex verified the shell rotation estimate and harmonic measure by reflection and supplied a fixed-angle counterexample.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Path-selection-and-an-elliptic-inequality-on-degenerating-Ricci-flat-trees-September-24-2026/paper.pdf §3, sector uniqueness lemma
found: 2026-12-22
---

## Statement

**PROVED.** For large $r$ let $\omega$ be positive continuous, $\omega(r)\ge(\log r)^{-2}$ and $\sum_{n\ge n_0}\sup_{2^n<r<2^{n+2}}\omega(r)<\infty$. Let $f$ be bounded and holomorphic for $|z|>R$, $|\arg z|<\pi/2-\omega(|z|)$, taking $R$ sufficiently large. If on $|\arg z|\le\pi/4$ one has $|f(z)|=O_B(e^{-B|z|})$ for every $B>0$, then $f$ vanishes identically there and on the connected sector.

## Why it works

**PROVED.** Take a positive summable sequence $a_n$ dominating the suprema on enlarged neighboring shells by ratios tending to infinity. On the right half-plane put
\[
 A(z)=\sum_n a_n/(1+z/2^n),\qquad \Phi(z)=z\exp A(z).
\]
Dominated convergence gives $A=o(1)$ uniformly at infinity. Above the axis the imaginary parts all have the same negative sign. For $2^n\asymp|z|$ and $\arg z\ge\pi/4$, the magnitude of the $n$th imaginary part is $a_n(\Im z/2^n)/|1+z/2^n|^2\gtrsim a_n$. The map rotates far points inward enough. Translate the argument far right and pull back $f$.

**CHECKED.** In a right half-disk of radius $r$, scale an axial point to $x=x_*/r$. The Poisson kernel difference for $x$ and $-x$ on the unit circle equals $(1-x^2)4x\cos\theta/(2\pi|e^{i\theta}-x|^2|e^{i\theta}+x|^2)$ by reflection. The central arc thus has harmonic measure $\gtrsim1/r$. Apply the subharmonic bound to the log modulus there, with central decay $-cBr+O_B(1)$ and bounded remainder elsewhere. Let $r$ and then $B$ tend to infinity. The pullback is zero, and the map is nonconstant.

## Limits

**CHECKED.** Fixed angular shrinkage can fail. On $|\arg z|<\pi/3$ the branch $e^{-z^{4/3}}$ is bounded, nonzero and superexponentially small on $|\arg z|\le\pi/4$. No necessity of the stated summability condition is claimed.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), no present application.** A perturbative cancellation to all algebraic orders in $\beta^{-1}$ permits $e^{-c\beta}$ and fails the decay test. Also verify a zero-free domain before forming logarithms of complex partition functions.
