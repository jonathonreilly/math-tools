---
name: A monomial pivot for dimension-free prime-power testing
does: Bounds the fraction of zeros of a primitive polynomial modulo a prime power independently of the number of variables.
use_when: A polynomial identity is sampled modulo deep prime powers and the number of free coordinates grows.
kind: bound
field: Additive combinatorics
status: proved
checked: CHECKED by Codex — the midpoint induction with integer rounding and the survival of the pivot coefficient after arbitrary specialization.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Quasipolynomial-Bounds-for-Arithmetic-Progressions-September-23-2026/paper.pdf §4, Prime-power polynomial test and the subsequent denominator argument
found: 2026-12-27
---

## Statement

PROVED. Let $r\ge1$ be integral, $p$ prime, $e\ge1$, and $P$ a polynomial of total degree $\le r$ over $\mathbb Z/p^e$ with a unit coefficient. For any number of independent uniform coordinates $X$, writing $B=\binom{r+1}{2}$,
$$\Pr[P(X)=0]\le r^2 p^{-e/(2^{2r}B)}.$$
The unit requirement concerns formal coefficients. For a specified coefficient of valuation $v<e$ one can instead reduce to depth $e-v_{\min}$ by factoring out the smallest valuation $v_{\min}\le v$.

## Why it works

PROVED. Begin at a unit monomial. If a strictly larger multiple has coefficient valuation below $(v+e)/2$, move to it. Degree rises each time, so the final depth gap is at least $e/2^r$. On fixing variables outside this monomial's support, only strict multiples can change its coefficient. They all have higher valuation. At most $r$ variables remain. A constant pivot already excludes zeros.

CHECKED. In one variable take $\ell=\lceil(e-v)/(2B)\rceil$. Zeros in $r+1$ different classes modulo $p^\ell$ would give a Vandermonde determinant with valuation $\le B(\ell-1)<e-v$. Multiplication by the adjugate contradicts the specified coefficient. This costs at most $r p^{-\ell}$. For $m$ variables test the coefficient polynomial of the last power at depth $h=\lceil(e+v)/2\rceil$. The exceptional event uses gap $h-v$ and the remaining univariate test has gap at least $e-h+1$. Both are at least $(e-v)/2$. Induction gives $mr p^{-(e-v)/(2B\,2^{m-1})}$. Substitute the surviving depth and $m\le r$.

## Limits

Small residue fields can make the bound vacuous. The unit polynomial $X^p-X$ vanishes everywhere at depth one. The result does not test all polynomials at once. The manuscript uses repeated independent restrictions and a separate union bound to control common denominator losses.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED · No direct use seen. The Wilson variables are continuous and Haar-distributed. Replacing them by uniform residues without a uniform comparison changes the problem.
- Quantitative polynomial recurrence (2026-12-27) · ARGUED · Test whether random restrictions retain a bounded common denominator when many variables are introduced. If the witness polynomial depends on the sampled restriction one must first pay the size of the family. Open.
