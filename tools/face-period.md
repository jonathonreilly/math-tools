---
name: Transporting a logarithmic constant term between Newton faces
does: Propagate denominator divisibility from a new face to multiplicities on the previous face.
use_when: A constant Jacobian forces two power-shaped faces around one monomial vertex.
kind: algebraic
field: Newton polygons
status: proved
checked: I checked the logarithmic derivatives and multiplicity test, not the search through all corners.
source: https://arxiv.org/pdf/2612.35861v1 §§8–10, Lemma 5 and (17), PDF pp. 13–15
found: 2026-12-26
---

## Statement

**PROVED** (two-chart step). Work over an algebraically closed field of characteristic zero with Laurent polynomials \(P,Q\in K[X^{1/L},X^{-1/L},Y]\), \(L\ge1\) integral, and \(P_XQ_Y-P_YQ_X=c\in K^\times\). For rational slopes \(r_0<r_1<1\) give \(X^iY^j\) weight \(i-rj\). Suppose the unique leading term of \(P\) at intermediate slopes is \(X^{2x}Y^{2b}\) with \(x=a/L,\ a,b\) positive integers, \(x<b\). At both endpoints suppose \(W_i=x-r_i b>0\) and the leading form is \(X^{2W_i}F_i(X^{r_i}Y)^2\), \(F_i\) polynomials with coefficient of \(w^b\) one, \(\mathrm{ord}_0 F_0=b,\ \deg F_1=b\). Assume \(F_1\) has at least two distinct roots. Then \(\nu=(1-r_1)/W_1\) is nonintegral and its reduced denominator divides \(a,b\) and every root multiplicity of \(F_0\).

## Why it works

**PROVED.** Expand \(\omega=QP^{-\nu/2}dP\) at the common monomial. For each chart \(w=X^{r_i}Y\) let \(C_i\) be the \(X^0\) coefficient multiplying \(d\log X\) in the basis \(d\log X,dw\). Sum zero-weight terms first, at zero for \(i=0\), infinity for \(i=1\). Thus \(C_i\in F_i^{-\nu}K(w)\). Strict interior weight loss makes every bounded-loss truncation finite. The top logarithmic weight of \(d\omega=-cP^{-\nu/2}dX\wedge dY\) is \((r-r_1)(\nu b-1)\), so \(C'_0=0,\ C'_1=cF_1^{-\nu}\).

**CHECKED.** The rational \(H=F_1^\nu C_1/c\) satisfies \(H'-\nu(F'_1/F_1)H=1\). A pole of order \(k>0\) at multiplicity \(m\ge0\) has nonzero multiplier \(-k-\nu m\), impossible. Thus \(H\) is polynomial, vanishes at all roots and has degree at least two. Leading cancellation forces degree \(\nu b\). Hence \(C_1(\infty)\ne0\). Integral \(\nu\) would allow subtracting a multiple of \(F_1^\nu\) to lower this forced degree.

**CHECKED.** Let \(v\) be the two logarithmic constant coefficients. Write \(U=\log(P/X^{2x}Y^{2b})\) formally. Exact differentials have zero logarithmic constant term, and \(U d\omega\) has negative interior weight. Thus \(dU\wedge\omega\) has zero constant term. Since \(d\log P\wedge\omega=0\), \(v\) is parallel to \((x,b)\). The chart constants are \(v_X-r_i v_Y\), hence \(C_0=(W_0/W_1)C_1(\infty)\ne0\). The support shift \(-\nu(x,b)\) must belong to the original exponent lattice. Also \(F_0^\nu\) must be rational, proving the test.

## Limits

**ARGUED.** Both expansions must use the same monomial branch. A one-root face loses the degree argument. This is a necessary test.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No use seen. No analogous pair of constant-Jacobian observables is given.
- **PROVED · Jacobian conjecture (2026-12-26).** The source prunes consecutive faces. For other degrees discard the route if all denominators left by the single-face tests already divide the earlier multiplicities.
