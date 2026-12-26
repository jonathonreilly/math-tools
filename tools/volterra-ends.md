---
name: Differentiate the two ends of a causal convolution
does: Recover a continuous unknown despite a vanishing diagonal coefficient by using the same vanishing order in the remainder.
use_when: An observable has two smooth ends and a rough middle propagator whose first nonzero transfer occurs late.
kind: rigidity
field: Inverse spectral problems
status: proved
checked: Codex checked the distributional derivatives and weighted Gronwall argument for the stated abstract form.
source: https://arxiv.org/pdf/2612.41205v1, Supplement S1 C, PDF pp. 10–12, (S10)–(S14)
found: 2026-12-26
---

## Statement

PROVED argument in the following form. On \(0<t<T\) suppose
\[
0=\int_0^t f(s)\int_0^{t-s} L(t-s-y)Z(s)R(y)\,dy\,ds .
\]
Here \(f\) is continuous through zero, \(L\) a row and \(R\) a column on a Hilbert space, \(C^{p+1}\) on \([0,T]\) with jets of orders \(0,\ldots,p-1\) zero at zero, \(p\ge1\) integer. The strongly measurable operators satisfy \(\|Z(s)\|\le Cs^m\), \(m\ge0\), and \(|L^{(p)}(0)Z(s)R^{(p)}(0)|\ge c s^m\) for some \(c>0\). Then \(f=0\) on this interval. A probability average of such kernels works with uniform upper bounds and the lower bound on the modulus of the averaged diagonal.

## Why it works

CHECKED extend both ends by zero to negative times. Apply \(p+1\) derivatives to each in the convolution variable, for \(2p+2\) total. Each gives a point mass with coefficient its order-\(p\) jet plus a bounded ordinary function. The product of point masses under convolution evaluates at \(s=t\). Every remaining term is bounded by \(C_T s^m\). Thus \(t^m|f(t)|\le C'\int_0^t s^m|f(s)|ds\) almost everywhere. Gronwall finishes without differentiating \(Z\).

The source interpolates two real Gaussian force covariances with identical diagonal spectra by mixing independent baths with square-root weights. Differentiating Wick pairings leaves two marked visits. The first nonzero hopping power between sites fixes \(m\) via a Schur complement, including cancellations among paths.

## Limits

Only uniqueness near zero if the lower bound is local. To recover the full measure the paper also uses thermal detailed balance or positive-frequency vacuum support for analytic continuation. No stability follows. I did not rederive convergence of the unbounded bath expansion.

## Tried on

- Yang–Mills (2026-12-26) ARGUED, no direct gap use. To turn one scalar return into other correlators, test whether the mixed response has a nonzero leading coefficient. Exact selection rules can make it vanish at every order.
