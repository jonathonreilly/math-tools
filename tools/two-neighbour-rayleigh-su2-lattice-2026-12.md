---
name: Two-neighbor prediction at finite time momentum
does: Converts transfer energies to a count of slow heat-bath directions at each small time frequency.
use_when: The spatial section is fixed first and the periodic time length can go to infinity.
kind: decay-and-gaps
field: Statistical mechanics
status: proved
checked: Codex checked the predictor, Fourier quotient and finite-circle error, extending the library's chain test.
source: https://doi.org/10.5281/zenodo.25555955 Theorem 4 and Corollary 5, https://doi.org/10.5281/zenodo.25556016 Proposition 9
found: 2027-01-01
---

## Statement

PROVED in the Wilson application. Fix a finite periodic spatial section with even sides at least four in $d-1\ge2$ dimensions, a compact metrizable group, Wilson weight at nonnegative coupling in a finite-dimensional unitary representation. Let $E_i$ be positive finite transfer energies in increasing order with multiplicity and $\kappa=2(d-1)$. On time circle of length $L$ take unit link redraws. At each allowed $0<|\theta|\le\pi/2$ put
\[
 x=\kappa(1-\operatorname{sech}(E_n)\cos\theta)+\epsilon_L,
\]
where $\epsilon_L\to0$ uniformly in $\theta$ at fixed section and fixed $n$. If $x<1$, at least $n$ spectral dimensions of time momentum $\theta$ occur through rate $\kappa x/(1-x)$. A uniform gap $\lambda$ as $L\to\infty$ implies $E_1\ge\operatorname{arcosh}(1/(1-\lambda/(\kappa(\lambda+\kappa))))$.

## Why it works

CHECKED. Divide the transfer by its top and conjugate by the positive ground state. For a unit eigenfunction with ratio $r=e^{-E}$ use the Fourier sum over time slices. The variance per slice tends to $(1-r^2)/(1-2r\cos\theta+r^2)$ by the two tails on the circle. The two-index trace terms with neither index the vacuum are bounded after summing by $O(Lr_1^L)$ with a section-dependent constant, using boundedness of the first $n$ eigenfunctions and summability of the normalized transfer. Predict the central summand by $r/(1+r^2)$ times its two neighbors. Its squared error tends to $(1-r^2)/(1+r^2)$. A single spatial color redraw in that slice costs at most this prediction error. Temporal links cost zero. For any linear combination use the corresponding coefficient separately on each eigenfunction. The leading forms are diagonal and their ratio is at most $\kappa(1-\operatorname{sech}(E_n)\cos\theta)$. Use min–max and the class comparison $L_{\rm class}\succeq H/(H+\kappa)$ with colors chosen separately on each slice. Then take the lowest nonzero frequency.

For a stationary reversible two-sided chain with positive transition and full single-slice redraw form at least $(1-2q)\operatorname{Var}$ on cylinders, $0<q<1/2$, the same test on long sums gives $r/(1+r^2)\le q$ for every centered spectral value. Use approximate eigenvectors at fixed sum length before sending the length to infinity. At $r=1$ the prediction error already tends to zero at fixed length.

## Limits

A uniform error as the section grows is not available from this expansion. The whole-slice variance inequality in the chain test must control centered invariant states too.

## Tried on

- Wilson box (2027-01-01), CHECKED. In 4D $\kappa=6$. A fixed-section rate bound transfers before the spatial limit. It gives no direct bound at time half the width.
