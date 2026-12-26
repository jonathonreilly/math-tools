---
name: Power sums with different hyperbolicity directions
does: Replace a loss per summand by the overlap of auxiliary base directions.
use_when: A stable homogeneous polynomial represents cumulants and the common direction overcounts subboxes.
kind: bound
field: Hyperbolic polynomials
status: proved
checked: CHECKED by Codex on the strict-count comparison, integrated exponent and disjoint slab count.
source: https://hexagonmath.org/pdf/2612.08195v1 pp. 85–91, Lemma 6.2 and (6.28), pp. 95–99 Theorem 6.3
found: 2026-12-26
---

## Statement

PROVED. Let \(H\) be real homogeneous of degree \(d\ge1\), with nonnegative coefficients and no zero when every variable has strictly positive imaginary part. Define \(\lambda_\nu^e(X)\) by \(H(te-X)=H(e)\prod_{\nu=1}^d(t-\lambda_\nu^e(X))\). For \(X_i\ge0,\ 0\le e_i\le e,\ H(e_i),H(e)>0,\ \sum e_i\le A e,\ A>0\), all orders coordinatewise, and integer \(m\ge2\),
\[
 F_m^e(\sum X_i)\le A^{m-1}\sum_i F_m^{e_i}(X_i),
 \qquad F_m^e(X)=\sum_\nu\lambda_\nu^e(X)^m .
\]
A second useful inequality is \(\sum_i F_m^e(X_i)\le C_m F_m^e(\sum X_i)\) with no dependence on the number of terms or degree.

## Why it works

Write \(G_e\) for the sum of positive parts. Use CITED hyperbolic spectral monotonicity and subadditivity of \(G_e\). For \(t>0\), the number of positive roots for \(V-te\) stays fixed as the base moves from \(e\) to \(e_i\), unless \(H(V-te)=0\). Compare to \(V-te_i\) in that base and extend strict counts by right continuity. Integrating yields \(G_e(V)\le G_{e_i}(V)\). Since \(\sum X_i-te\le\sum(X_i-te_i/A)\), integrate the positive-part inequality against \(m(m-1)t^{m-2}\). CHECKED. Substitution \(t=As\) gives exactly \(A^{m-1}\).

For packing, \(F=F_m^e\) is a homogeneous polynomial. With \(X=\sum X_i\), spectral ordering gives \(|F(V)|\le 2^{m+1}F(X)\) on \([-2X,2X]\). Interpolate the polynomial \(F(U+tV)\) at \(0,1/m,\dots,1\) to evaluate at \(i=\sqrt{-1}\) when \(|U|,|V|\le X\). Independent uniform \(m\)-th roots of unity multiplying the \(X_j\) kill all mixed monomials in expectation. This gives the second inequality with \(C_m\) equal to \(2^{m+1}\) times the sum of absolute Lagrange weights at \(i\).

## Limits

In the application take sixteen children in four dimensions, base weight 1 on each child and \(h\) elsewhere, giving \(A=1+15h\). The reciprocal source outside costs \(h^{-1}\). Translate a boundary slab of thickness \(\theta R\) and its partner together at least \(1/(4\theta)\) times disjointly in the slab coordinate, gaining \(O_m(\theta^{1/m})\) after taking roots. With \(h=(T/R)^{1/(4m^2)},\ \theta=(T/R)^{1/(2m)}/16\) this absorbs at large \(R/T\). The recursion additionally needs separated fourth-order bounds and stable charge-balanced approximants. I did not check those model-specific inputs.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, open as a test of a proposed generating polynomial. First check two adjacent gauge-invariant insertions for real stability after the proposed charge split. Univariate positivity of character coefficients does not suffice. The output controls higher cumulants only after the fourth-order estimate.
- Four-dimensional Heisenberg triviality (2026-12-26). ARGUED, possible use for higher cumulants if a stable two-charge reduction survives the extra component. Test it on a single bond.
