---
name: Transfer purity from clipped covariance and four simultaneous excesses
does: Control a full doubled trace by an open two-step covariance and the cost of four simultaneous large kernel values.
use_when: One large slab weight has a divergent second moment but the same excess on every edge of a periodic four-cycle is rare.
kind: decay-and-gaps
field: Transfer operators and probability
status: conditional
checked: Codex derived the inequality by hand and checked contrasting positive-kernel families. The Wilson inputs are open.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-power-saving-for-planar-unit-distances-September-23-2026/paper.pdf (§3, two conditional copies, inspiration only. Transfer calculation below is local) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-power-saving-for-planar-unit-distances-September-23-2026/build/sections/02-prediction.tex#L78-L205
found: 2026-12-28
---

## Statement

CHECKED local synthesis inspired by [wedge-history](wedge-history.md). The manuscript proves the prediction argument. The transfer estimate below is separate.

Let \(A\ne0\) be a real symmetric nonnegative Hilbert–Schmidt kernel on a standard probability space with reference \(dx\). All operator products are by composition. Choose any \(f>0\) almost everywhere with \(\int f^2=1\), and \(B>0\). Set \(w=\|Af\|_2,\ T=\operatorname{Tr}A^4\), and define pointwise
\[
 \ell_y(x)=\min\{B,A(x,y)/(w f(x) f(y))\},\quad
 L(x,y)=w f(x) f(y)\ell_y(x),\quad R=A-L.
\]
Use two different probability laws.

1. Draw \(q\) with density \((Af)^2/w^2\). Given \(q\), draw \(X,X'\) independently with density \(A(q,x)f(x)/(Af)(q)\), ignoring zero-mass centers. Let
\[
 \eta^2=\int f(y)^2\operatorname{Cov}\big(\ell_y(X),\ell_y(X')\big)\,dy .
\]
2. On \(x_1,\ldots,x_4,\ x_5=x_1\) use density \(\prod_i A(x_i,x_{i+1})/T\). Let
\[
 \theta=E_{\rm cycle}\prod_{i=1}^4 (R/A)(x_i,x_{i+1})
       =\operatorname{Tr}R^4/T,
\]
with zero on vanishing denominators. The probability that all four ratios are positive is an upper bound.

For \(v=2\eta+\sqrt{\theta}<1\) the following holds.
\[
 \frac{\operatorname{Tr}A^8}{T^2}\ge(1-v^2)^2,\qquad
 0\le 2\log T-\log\operatorname{Tr}A^8\le\frac{2v^2}{1-v^2}.
\]
No eigenvector or estimate of a shorter periodic trace occurs in the inputs.

## Why it works

CHECKED. Write \(u=Af/w,\ Q=I-u\otimes u,\ e=\|QA^2\|_{\rm HS}/\sqrt T\). For any bounded test \(g\), conditional independence gives
\[
 \operatorname{Cov}(g(X),g(X'))=\operatorname{Var}(E[g(X)\mid q])
     =\|QA(fg)\|_2^2/w^2 .
\]
Consequently \(\|QAL\|_{\rm HS}=w^2\eta\le\sqrt T\,\eta\), by \(w\le\|A\|_{\rm op}\le T^{1/4}\). Keep the projection on the other term. Hilbert–Schmidt Cauchy–Schwarz on \((QA)^*(QA)\) and \(RR^*\) gives
\[
 \|QAR\|_{\rm HS}^2
 \le\|QA^2Q\|_{\rm HS}\,\|R^2\|_{\rm HS}
 \le eT\sqrt{\theta}.
\]
Here the Hilbert–Schmidt norms of \(C^*C\) and \(CC^*\) agree. This is where charging an isolated bad edge would lose information. Now
\(e\le\eta+\sqrt{e\sqrt{\theta}}\le\eta+(e+\sqrt{\theta})/2\).
Moreover \(\langle u,A^4u\rangle=T(1-e^2)\), so the squared Hilbert–Schmidt norm of \(A^4\) is at least \(T^2(1-e^2)^2\). Use \(-\log(1-x)\le x/(1-x)\). The upper bound on purity follows by summing squared nonnegative eigenvalues of \(A^4\).

CHECKED optional simplification. With \(I=I(X;X')\) in nats, Pinsker gives \(\eta\le B(I/8)^{1/4}\). For a common indicator the covariance is the excess mass in the event-event cell. The four cell discrepancies are \(c,-c,-c,c\), so \(2c\le\sqrt{I/2}\). Integrate indicators by level sets and use the triangle inequality on the centered conditional expectation. This bound is often much worse than measuring the indicated covariance.

## Limits

The covariance and the cycle excess have distinct laws. A pass on one gives no automatic pass on the other. The cutoff is relative to the chosen \(f\). A poor boundary vector can make even a nearly rank-one kernel expensive. The [examples and history alternative](../work/transfer.md) include a product of weak modes where this sufficient test with fixed cap fails although the doubled defect tends to zero. The operator argument uses the full fourfold cost, with no independence between the four edges.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, open. At each of four successive axis doublings use \(A=T_j^{\lfloor D/4\rfloor}\), \(D\ge4\), at the same coupling and transverse shape as that doubling. For compact self-adjoint transfer with the trace identities and kernel hypotheses in [the period comparison](../work/transfer.md), the defect at period \(D\) is at most the one at \(4\lfloor D/4\rfloor\). A bound \(v\le1/55\) each time gives total defect at most \(30/3024<1/100\). First test \(\theta>1/3025\) or \(\eta>1/110\). Either kills this allocation. One may try \(f\) obtained by propagating a constant boundary through a preparatory slab and normalizing. Its overlap and both uniform bounds need proof.
- Spectral mixing of growing finite chains (2026-12-28) — CHECKED. For \(A=(1-m^{-1})\Pi+m^{-1}I\) with \(\Pi\) uniform averaging, \(f=B=1\), on \(m^3\) states this criterion eventually succeeds despite a divergent Hilbert–Schmidt tail. On \(m^4\) states the bounded tests vanish but the fourfold cost persists. See the [calculation](../work/transfer.md).
