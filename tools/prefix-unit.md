---
name: One-sided algebraic completion of a signed prefix
does: Complete every sufficiently small signed polynomial prefix to an irreducible unit polynomial with a nearby root on a specified side.
use_when: A concentration argument produces many bounded coefficient vectors and their initial directions must be preserved.
kind: construction
field: Diophantine approximation
status: proved
checked: CHECKED by Codex — residual dynamics, error scales and sign preservation by hand
source: https://github.com/openai/math/blob/25d68c071b/preprints/Arithmetic-classification-and-non-Pisot-singularity-for-Bernoulli-convolutions-October-3-2026/paper.pdf §3, Uniform finite-order nonvanishing through Realization of a polynomial prefix
found: 2026-12-27
---

## Statement

PROVED with a CITED character bound. Fix $1/2<\lambda<1$, $L=(1-\lambda)^{-1}$ and $0<a<L$. There is $d_0$ such that for every integer $d\ge d_0$ and every sufficiently large $n$ (uniformly in the prefix), if $w\in\{-1,0,1\}^n$, $w_0=-1$, $|\sum_{i<n}w_i\lambda^i|\le(L-a)\lambda^n$, then some real algebraic unit
$$\lambda<r\le\lambda+4^{-n}/2$$
has degree $dn$ and a signed minimal polynomial with that prefix in ascending powers, all coefficients in $\{-1,0,1\}$ and irreducible reduction modulo two.

## Why it works

PROVED. Compactness of bounded coefficient sequences gives a uniform finite order $M$ and $c>0$ with $\sup_{[\lambda,\lambda+x]}|p|\ge cx^M$ for small $x$, for every such polynomial with constant $-1$. Otherwise a limiting analytic series with all derivatives zero would have that same nonzero constant. More precisely compactness bounds a finite jet away from zero, then Taylor expansion and finite-dimensional norm equivalence give the interval estimate.

Take $D\ge2$ with $\lambda^D<4^{-M}$ and $d>2D$. Append nearest digits to the normalized residual $e=-p(\lambda)/\lambda^k$ through index $Dn-1$. CITED. The function-field character estimate bounds the nonprincipal von Mangoldt sums at degree $s$ modulo $t^\ell$ by $\ell 2^{s/2}$. With $s=dn,\ell=Dn+1$, the main term of order $2^{(d-D)n}$ beats this and the proper-power cost $s2^{s/2}$. Prescribe the extended prefix modulo two and a one at $Dn$. Write the resulting irreducible tail with binary digits as $T$.

CHECKED. While $|e|>1$ the gap to $L$ grows by $1/\lambda$ each step. Thereafter $|e|\le1/(2\lambda)<1$ after one more step. Thus $p\pm T$ have opposite signs at $\lambda$, yet the same reduction modulo two. For $x=4^{-n}/2$, $(\lambda+x)^{Dn}/(1-\lambda-x)=o(x^M)$, so both have the same sign at a point attaining the jet lower bound. One crosses strictly to the right.

## Limits

The slack $a$ excludes a stuck extreme residual. No usable uniform order as $\lambda\uparrow1$ is asserted. I did not reprove the function-field theorem.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED · No direct use. There is no bounded signed-digit prefix for the interacting pressure.
- Exceptional Bernoulli convolutions (2026-12-27) · PROVED application. Use differences of close words with opposite first bits. Distinct prefixes for a fixed first word give distinct signed polynomials.
