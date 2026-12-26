---
name: Gaussian box comparison at constant marginal speed
does: Express the change of joint coverage between boxes as marginal changes weighted by averaged conditional face probabilities.
use_when: Side lengths trade off at fixed volume and the Gaussian law may be singular.
kind: comparison
field: Multinomial inference
status: proved
checked: Codex checked differentiation for singular covariance with nondegenerate pairs and the equal-volume sign test.
source: https://arxiv.org/pdf/2612.40581#page=4 Theorem 2 and supplement §§B.3–B.6, Lemmas 5–7
found: 2026-12-26
---

## Statement

**PROVED** in [the supplement, Lemma 5, pp. 4–6](https://amichai.sites.tau.ac.il/_files/ugd/6408ff_2a157aac5fa347c684551c615a13f485.pdf#page=5) for standardized multinomial Gaussian limits. **CHECKED** extension. Let \(Y\) be any centered Gaussian vector of unit variances with \(|\rho_{ij}|<1\) for \(i\ne j\). Put \(T(x)=2\Phi(-x)\) and \(F(x)=\Pr(\forall i,\ |Y_i|\le x_i)\). For positive finite vectors \(u,v\), define \(x_i(t)\) by
\(T(x_i(t))=(1-t)T(u_i)+tT(v_i)\). Then
\[
 F(v)-F(u)=-\sum_i[T(v_i)-T(u_i)]C_i,\quad
 C_i=\int_0^1\Pr(|Y_j|\le x_j(t),\,j\ne i\mid Y_i=x_i(t))\,dt .
\]
If the endpoint products of half-widths agree, put \(a_i=\log(u_i/v_i)\) and \(L_i=|T(v_i)-T(u_i)|/|a_i|\) for changed widths. A nontrivial change with \(L_i C_i>L_j C_j\) for every \(a_i>0>a_j\) strictly decreases coverage.

## Why it works

The conditional mean translates linearly with the pinned coordinate and the residual covariance is fixed. Each residual coordinate has positive variance, so boundaries have probability zero even if the joint conditional law is singular. Thus the conditional box probability varies continuously. The two faces contribute equally by simultaneous sign reversal. Differentiation produces \(2\phi(x_i)\), exactly canceled by the inverse tail derivative. Finally \(\sum a_i=0\) balances the log costs.

## Limits

Only the endpoints have to match in volume. For the paper take \(Z\sim N(0,\mathrm{diag}(p)-pp^T)\), all \(p_i>0\), sum one, \(k\ge10\), \(\sigma_i^2=p_i(1-p_i)\), \(Y_i=Z_i/\sigma_i\). Start at common standardized quantile \(q\) for coverage \(1-\alpha,\ 0<\alpha\le0.1\). End at \(v_i=q(\prod\sigma_j)^{1/k}/\sigma_i\). PROVED in the supplement under hypothetical equal or greater final coverage, for each shrinking/expanding pair, \(L_i/L_j\ge1+(q^2-1)\log(\sigma_i/\sigma_j)/2>C_j/C_i\). This rules out that hypothesis for nonuniform \(p\). I did not verify the numerical correlation estimates of §§B.7–B.9. The identity alone implies no universal ordering.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, open as a Gaussian comparison only. Test a gauge-fixed linearized box after removing null modes. A perfectly correlated pair breaks the stated derivative argument. Any ordering using just this covariance would still require control of nonlinear Wilson terms.
- Gaussian correlation inequalities (2026-12-26) — a way to study extremal rectangles, including the paper's proposed low-alphabet extension. No assertion for arbitrary dependence.
