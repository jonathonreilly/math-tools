---
name: Exterior-square decay through changing cross-sections
does: Bound endpoint covariance through a sequence of product transfers using normalized seam costs.
use_when: The cross-section splits and rejoins and the number of parallel components can be large.
kind: decay-and-gaps
field: Statistical mechanics
status: proved
checked: CHECKED by Codex via the determinant identity and the second singular value of a tensor product
source: https://mathpreprints.org/JWDXX.CGRMH/ v1 §4 Proposition 4.2 steps 1–2 pp. 27–28 equations (4.6)–(4.7)
found: 2026-12-26
---

## Statement

**PROVED** in the tube argument. **CHECKED** matrix form. Let \(P=M_1K_1M_2\cdots K_{n-1}M_n\) have entrywise nonnegative finite real factors, with rectangular seams allowed. Each \(M_j\) is a tensor product of symmetric contractions with positive unit top vectors, eigenvalue one, and remaining eigenvalues of absolute value \(\le r_{ja}<1\). Let \(v_j\) be the product top vector, \(r_j=\max_a r_{ja}\). Require entrywise \(M_j\ge\alpha_j v_jv_j^T,\ \alpha_j>0\). For nonnegative nonzero ends \(b,c\), arbitrary inserted ends \(b',c'\), put \(z=b^TPc\), \(k_j=v_j^TK_jv_{j+1}>0\). Then
\[
 \left|\frac{b'^TPc'}z-\frac{(b'^TPc)(b^TPc')}{z^2}\right|
 \le \frac{\|b'\wedge b\|}{(b^Tv_1)^2}
 \frac{\|c'\wedge c\|}{(v_n^Tc)^2}
 \prod_j\frac{r_j}{\alpha_j^2}\prod_{j<n}\frac{\|K_j\|^2}{k_j^2}.
\]

## Why it works

**CHECKED.** The numerator over the common denominator is a two-by-two determinant. On the second exterior power each middle norm equals its top two singular values multiplied, at most \(r_j\), since tensor eigenvectors with different excited components are orthogonal. Each seam costs at most the square of its norm. Lower-bound \(z\) by replacing every middle factor entrywise. By weighted Schur, the squared normalized seam norm is at most the product of the largest coordinate ratios \(K_jv_{j+1}/(k_jv_j)\) and \(K_j^Tv_j/(k_jv_{j+1})\).

**PROVED** in (4.7), the missing minorization comes from midpoint likelihoods. If the two conditional midpoint densities each dominate mixtures of increasing nonnegative mean-one functions of masses \(p,q\) under an associated reference law, their inner product is at least \(pq\). The paper uses separating plus paths on both halves.

## Limits

A spectral lower bound in quadratic-form order cannot replace entrywise minorization. All separator probabilities can shrink with width. I did not check the estimates for those probabilities, the fermion reduction or the full tube sum.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, open.** For a reflected half slab, sum squared minors before using an operator norm. See coverage for the exact trace test. Reject the direct Ising route if there is no gauge-invariant separator estimate. Test a commuting flat holonomy first. Exterior-square operator norm alone misses arbitrarily many small singular values.
- Three-dimensional Ising interface roughening (2026-12-26) — **ARGUED, untested.** Try intermittent wide sections only if the cost of simultaneous separation can be made subexponential in the tube length.
