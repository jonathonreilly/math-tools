---
name: Two-sided prediction under block redraws
does: Converts a lower bound on an averaged block update in a restricted Fourier window to a transfer-energy exclusion.
use_when: Local stiffness varies sharply and the physical time scale differs from the rate of single-site dynamics.
kind: decay-and-gaps
field: Reflection positivity and conditional expectation
status: conditional
checked: CHECKED by hand in the scan, including continuous spectrum, the two-endpoint Schur complement and the Gaussian control. No kernel check.
source: https://doi.org/10.5281/zenodo.25556016 Thm. 1, Lemmas 4–5 and Prop. 9. https://doi.org/10.5281/zenodo.25555955 fixed-section comparison. https://doi.org/10.5281/zenodo.25552311 Lemma 3 and Thm. 9. Scan §§1.3, 3 and 6 for the extension.
found: 2026-12-24
---

## Statement

**CHECKED.** Use a translation-invariant reflection-positive infinite-volume Wilson limit of even periodic lattices at fixed finite nonnegative coupling, compact metrizable group in a finite-dimensional unitary representation, $`d\ge2`$. Let $`T`$ be the positive transfer contraction for the time-zero reflection. Fix integers $`h,\ell\ge1`$. Use blocks of all links starting in $`h`$ consecutive time slices and spatial cubes of side $`\ell`$ separated by one omitted site per axis. Tile time without gaps. For each offset redraw all even time blocks conditionally on the rest, and separately all odd ones. Let $`B`$ be the offset average of the sum of the two projection losses. If $`B\ge b>0`$ on time frequencies in an open punctured set accumulating at zero and spatial momenta in an open $`U`$, then there are no joint spectral points of $`T`$ at $`k\in U`$, $`0<t<1`$, for which

```math
1-\frac{2\sum_{i=1}^{h}t^i}{h(1+t^{h+1})}<b .
```

The same exclusion holds for continuous spectrum.

## Why it works

**CHECKED.** The adjoint $`G`$ of the future quotient maps a narrow transfer band about $`t`$ into predictions fixed by all links outside slice zero. Pick unit vectors attaining at least half the restricted norm of $`G`$ before normalizing their images. Their translation correlations tend to $`t^{|j|}`$. For an active interval $`1,\ldots,h`$, subtract the best linear combination of times $`0,h+1`$ from the entire weighted sum. Both are fixed by this interval's projection. The residual Gram matrix satisfies $`C^{-1}=\operatorname{tridiag}(-t,1+t^2,-t)/(1-t^2)`$. Losses for different active intervals are orthogonal. Offset averaging and localization at temporal frequencies approaching zero give $`b\le \mathbf1^* C\mathbf1/(hP_t(0))`$, with $`P_t(0)=(1+t)/(1-t)`$. The normalized row sums are $`1-(t^i+t^{h+1-i})/(1+t^{h+1})`$.

## Limits

**ARGUED.** This requires the actual joint conditional redraw of each finite block. It gives no bound on the zero-energy subspace or the finite-temperature trace. A spectral hole in a lattice window needs a convergent relativistic limit for a continuum inference.

## Tried on

- Yang–Mills mass gap (2026-12-24) · **ARGUED.** Try $`ah\to R>0`$, $`a\ell\to R_s>0`$. For fixed $`0<b<1`$ the limiting threshold is $`x/R`$ where $`1-2\tanh(x/2)/x=b`$. Look for nearly fixed boundary observables after averaging offsets. Open.
