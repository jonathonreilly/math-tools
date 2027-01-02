---
name: Uniform control of a product-measure affine fit
does: Bound worst-case subset error of a population least-squares fit using the endpoint chord.
use_when: The population design is independent Bernoulli and the target is submodular.
kind: bound
field: Approximation theory
status: proved
checked: CHECKED by Codex · checked the singleton conditioning identities and both submodular inequalities
source: https://hexagonmath.org/2612.09591v1 · §3, error on every subset and proof using forced coordinates
found: 2026-12-29
---

## Statement

PROVED. Let \(g:2^U\to\mathbb R\) be submodular on a finite set. Let \(R\) include each element independently with probability \(0<p<1\), and let \(\hat g\) be the affine least-squares fit with intercept under this law. Set \(K=E g(R)-(1-p)g(\varnothing)-p g(U)\). Then \(K\ge0\) and
\[
 -K/\min(p,1-p)\le g(A)-\hat g(A)\le K
\]
for every \(A\).

## Why it works

CHECKED. Subtract the fit to get a submodular residual \(r\) of mean zero, still with the same \(K\). Orthogonality implies zero mean after forcing any one indicator either way. Diminishing returns then gives \(E r(R\cup A),E r(R\setminus A)\le0\) by successive additions or removals. In particular both endpoint residuals are nonpositive. Concavity of the mean along independent sampling (mixed second differences are nonpositive) bounds the means of \(A\cup R,A\cap R\) below by their endpoint chords. Adding gives \(r(A)\le K\). Apply submodularity to \(A,R\cup A^c\) and to \(A\cap R,R\setminus A\). Sum and average for \(r(A)\ge r(U)+r(\varnothing)\ge-K/\min(p,1-p)\).

## Limits

Independence identifies forcing with conditioning. This is a population statement. No finite-sample least-squares guarantee follows. Sharpness not audited.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED · No direct Wilson application. Sampling couplings independently does not supply submodularity of the log partition function. CHECKED · The [mixed difference](activation-curvature.md) has the wrong sign already for two identical spatial faces at different times with the rest fully coupled.
