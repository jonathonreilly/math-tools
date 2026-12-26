---
name: Freezing moving norm polynomials by redundant unit tests
does: Exclude almost all new irrational exceptions when adjoining a tuple of prime values.
use_when: A finite list of unit tests must remain reliable while the set of allowed denominators grows.
kind: counting
field: Arithmetic statistics
status: proved
checked: Codex by hand, the minimal subsum selection, interpolation count and rationality step
source: https://hexagonmath.org/2612.08141v1 §6 Specialising the norm polynomial, following the height lemma
found: 2026-12-26
---

## Statement

PROVED. Fix a degree-$d$ number field $K$, finite rational prime set $T$, and at least $2d+1$ rational affine forms $g_i(Z)=c_i(Z-a_i)$ with nonzero slopes and distinct roots. Let $E(T)$ consist of $x\in K$ such that every $g_i(x)$ is a unit in $\mathcal O_K[T^{-1}]$. Fix pairwise nonproportional nonconstant integral affine forms $L_j$ on $\mathbb Z^u$. For tuples $n\in[-CX,CX]^u$ giving distinct positive primes $L_j(n)\notin T$, put $T'=T\cup\{L_j(n)\}$. Except for $O(X^{u-1/2}\log X)$ tuples, $E(T')\setminus E(T)\subset\mathbb Q$. Constants depend on all fixed data.

## Why it works

PROVED. The preceding height estimate leaves $X^{o(1)}$ exponent patterns of size $X^{o(1)}$ for the values of $P(Z)=N_{K/\mathbb Q}(Z-x)$ at the $a_i$. Replace the primes by formal $L_j(t)$. Interpolate monic $P$ from $d$ values. A failed extra identity costs $O(X^{u-1+o(1)})$ in total by clearing denominators.

CHECKED. For each $d+1$ nodes, the leading divided difference is 1. A minimal subsum equal to 1 is nondegenerate. CITED Evertse–Schlickewei–Schmidt on the fixed multiplicative group of forms and constants puts at least one participating value on a finite list. Thus at most $d$ nodes escape the union of lists. There are enough left to determine finitely many formal polynomials. CITED the integral thin-set estimate excludes specializations of nonlinear factors with a $K$-root via restriction of scalars. For a nonconstant linear root $y$, every $y-a_i$ divides a unit, hence is a $K$-scalar times a rational product of forms. Two such products are independent since the translates differ by a nonzero constant. Comparing coefficients in a rational basis makes both scalars rational. A new constant root requires hitting a fixed extra prime.

## Limits

Neither the height proof nor the external Diophantine estimates were independently verified. Finiteness of the formal list need not be effective. This estimate alone does not produce prime tuples or uniformity in growing $d$.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. The exceptional-set savings are for arithmetic parameter boxes and allow exceptional tuples at every scale.
