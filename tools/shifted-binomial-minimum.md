---
name: Shifted binomial reduction for determinant tests
does: Minimize an arbitrary linear test of normalized determinant coefficients under a mean constraint by finitely many binomial laws.
use_when: A local certificate needs one bound for every positive spectrum and the test need not be convex.
kind: bound
field: Probabilistic combinatorics
status: proved
checked: CHECKED by hand here, endpoint extremization, parameter enumeration and reversal under dependence.
source: https://arxiv.org/pdf/2612.39953 §5.1, Lemma 5.1, equations (12)–(13), and §§5.2–5.3
found: 2026-12-26
---

## Statement

**PROVED.** For \(N\ge1\), independent Bernoulli variables with unrestricted probabilities \(p_i\in[0,1]\), \(X=\sum_i X_i\), and any real function \(\phi\) on \(\{0,\ldots,N\}\), minimize \(\mathbb E\phi(X)\) over \(\sum_i p_i\in[a,b]\subset[0,N]\). Test all constants \(j\in[a,b]\cap\mathbb Z\) and, for each \(\nu=a,b\), all
\[
 j+\operatorname{Bin}\left(r,\frac{\nu-j}{r}\right),\qquad
 0\le j,\quad 1\le r,\quad j+r\le N,\quad j\le\nu\le j+r
\]
with integers \(j,r\). For a decreasing test only \(\nu=b\) is needed, including the deterministic case if integral. Negate the test for maxima. This applies to coefficients of \(\det(I+zM)/\det(I+M)\) for a positive semidefinite matrix by \(p_i=\lambda_i/(1+\lambda_i)\).

## Why it works

**CHECKED.** At an interior mean, varying any fractional coordinate gives an affine objective. Move without increasing it until a coordinate or mean endpoint is reached. At fixed mean choose a minimizer with the most deterministic coordinates. For two unequal fractional probabilities \(p,q\), the objective along \(p+q\) fixed is \(A+Bpq\). Equalizing strictly helps for \(B<0\), moving apart helps for \(B>0\), and for zero one can reach the boundary at no cost. This proves the enumeration. The useful source application combines several network replacements **before** taking a common minimum.

## Limits

**CHECKED.** Two identical fair bits have sum zero or two with equal probability. For \(\phi=\mathbf1_{\{1\}}\) at mean one their cost is zero, below the independent minimum \(1/2\). Spectra with bounded eigenvalues may never attain \(p_i=1\), so optimizing over the full cube can relax the problem. The paper's numerical tables were not checked.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED, untested.** Normalize a finite positive transfer \(R\) to trace one. In \(\det(I+zR)\), twice the quadratic coefficient equals \(1-\operatorname{tr}R^2\). Test a proposed occupancy bound first on spectra \((1,0,\ldots)\) and \((1/N,\ldots,1/N)\). Both have unit trace. One must actually constrain \(\sum_i\lambda_i/(1+\lambda_i)\) or other data, and pass to the full spectrum.
- **Merino–Welsh for multigraphs (2026-12-26), ARGUED.** A mixed-arm comparison would need a common scalar determinant law or a version respecting separate means for the arm types.
- **Yang–Mills follow-up (2026-12-26), CHECKED reduction.** The [determinantal purity test](determinantal-purity.md) uses the two fixed lowest coefficients instead. It gives a sharp trace-class inequality and a rejection threshold for proposed trial spaces. No qualifying Wilson trial has been constructed here.
