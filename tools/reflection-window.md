---
name: Diffusive bound from a finite reflection window
does: Bounds a short-step crossing probability without a Markov property or a contractive transfer.
use_when: A truncated sequence of step-constrained correlations is positive across a reflection plane.
kind: concentration
field: Probability
status: proved
checked: Codex checked the null-space quotient, the final even moment and the exterior Chebyshev tail.
source: https://doi.org/10.5281/zenodo.25552440 Theorem 1 and Lemma 2
found: 2027-01-01
---

## Statement

PROVED. Let $X_{-N},\ldots,X_N$ take values in a separable metric space, $N\ge1$. Require translation invariance of every subinterval law within the window, time reversal symmetry, and
$E[\overline{f(X_0,\ldots,X_N)} f(X_0,\ldots,X_{-N})]\ge0$
for every bounded measurable $f$. For Borel sets $A,B$ at distance $D>0$, $\epsilon>0$, and any $s$-step interval in the window, $1\le s\le2N$, the probability of starting in $A$, ending in $B$ and having all step lengths $\le\epsilon$ is at most
\[
 3\sqrt{\Pr(X_0\in A)\Pr(X_0\in B)}
 \exp[-D^2(1/s-1/(2N))/(2\epsilon^2)] .
\]

## Why it works

CHECKED. Form the $2\times2$ crossing matrices $M(k)$ with the two endpoint sets and all step indicators. Reflection gives positivity of the block Hankel matrix $M(i+j)$ up to $i,j=N$. In its polynomial inner product compress multiplication by $x$ to degree $N-1$ modulo nulls. Symmetry kills null vectors when tested against this subspace. The two constant basis vectors give a positive matrix spectral measure matching moments through $2N-1$ and dominated at moment $2N$ by the original matrix because the last multiplication projects.

The off-diagonal moments below $D/\epsilon$ vanish. For $s<2N$ expand $(x/r)^s$ in Chebyshev polynomials with weights the absolute displacement law of a simple symmetric walk of length $s$. Drop degrees below $D/\epsilon$. On $|x|\le r$ the remaining sum is bounded by $2e^{-\alpha}$ with $\alpha=D^2/(2s\epsilon^2)$. Outside, its absolute value is at most $(|x|/r)^s\le(|x|/r)^{2N}$ by positivity at arguments above one. Apply matrix Cauchy and the last moment estimates, and take $r=e^{\alpha/(2N)}$. The endpoint case follows by the trivial bound.

## Limits

The spectrum of the compression can exceed one. Treating it as contractive would omit the correction. The theorem requires the short-step event throughout the interval.

## Tried on

- Thermal Wilson paths (2027-01-01), CHECKED. A projection of a real symmetric positive-kernel ring satisfies the window assumptions by conditioning at antipodal slices. This covers either SU(2) or U(1) spatial observables. It constrains rare fast displacement, without forcing any lower bound on mixing.
