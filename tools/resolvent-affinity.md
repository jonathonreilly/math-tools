---
name: Transfer purity from bounded relative covariance scores
does: Bounds the full trace defect of a common Gaussian decoder with variable covariance and fitted error.
use_when: A latent description is available but a few input covariances are extremely large or nearly singular.
kind: decay-and-gaps
field: Probability and operator theory
status: conditional
checked: Codex derived this extension by completing the square and checked a paired diagonal family separately.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Virtual-compact-specialness-of-hyperbolic-one-relator-groups-September-25-2026/paper.pdf §7.1–7.2, bounded resolvent coordinates and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-Infinite-Finitely-Presented-Simple-Amenable-Group-September-23-2026/paper.pdf §4.3, affine noise comparison
found: 2026-12-28
---

## Statement

**CHECKED · New conditional extension.** For a nonnegative real kernel $K$ on two standard probability spaces with $\int K^2=1$, use start law $r(dx)=(\int K(x,y)^2dy)dx$ and conditional probability $p_x$ proportional to $K(x,y)^2dy$. Suppose one Markov decoder $Q$ sends $G_x=N(\mu_x,X_x)$ to $\widehat p_x$, with measurable data in fixed finite dimension and positive definite real covariances. Assume $\mathbb E_r H^2(p_x,\widehat p_x)\le e^2$, using the unscaled square-root distance. Take any reference $N(m,P)$, $P>0$. Define
\[
 D_x=2P^{1/2}(P+X_x)^{-1}P^{1/2}-I,\quad
 q_x=(\mu_x-m)^t(P+X_x)^{-1}(\mu_x-m),
\quad s_x=\operatorname{Tr}(D_x^2).
\]
With $b_x=1-\sqrt{(1-s_x)_+}\exp(-q_x/2)$,
\[
 1-\operatorname{Tr}((KK^*)^2)\le
 2\big(e+\sqrt{\mathbb E_r b_x}\big)^2 .
\]
A simpler choice is $b_x=\min(1,s_x+q_x/2)$. For finite weighted input lists the [resolvent mean](resolvent-mean.md) gives a congruence-covariant reference with $\mathbb E D_x=0$. The bound holds for any fixed reference. Neither source proves this transfer estimate.

## Why it works

**CHECKED.** Whiten the reference and diagonalize $P^{-1/2}X_xP^{-1/2}$. For eigenvalue $t$ and transformed mean difference $v$, completing the square gives squared affinity $2\sqrt t\,(1+t)^{-1}\exp[-v^2/(2(1+t))]$. The resolvent eigenvalue is $(1-t)/(1+t)$. Multiplying gives the exact value
\[
 A(G_x,G_0)^2=\sqrt{\det(I-D_x^2)}\exp(-q_x/2),
\]
where $G_0$ denotes the reference. Use $\prod(1-d_i^2)\ge(1-\sum d_i^2)_+$. This is a relative error test with loss capped at one per start.

For any probability $p$ take the projection $\Pi_p$ onto its unit square-root density, using common domination. Here $p_x$ already has a density, so all projectors comparing it to $QG_0$ can be taken with respect to the base endpoint measure plus $QG_0$. All nondegenerate latent Gaussians are equivalent. Then $\|\Pi_p-\Pi_{p'}\|_{\rm HS}/\sqrt2=\sqrt{1-A(p,p')^2}\le H(p,p')$. Common decoding increases affinity by Cauchy–Schwarz. The target defect equals the mean squared distance between two independent projectors in this scaled metric, by multiplying out the four kernel factors. It is twice their variance, at most twice the squared distance averaged to the fixed decoded reference. Apply the triangle inequality in joint $L^2$ through $\widehat p_x$.

## Limits

Use the **sum** of the squared scores. Small operator norm alone fails. The reference need not minimize the bound. A large latent cost can reject this certificate without implying large physical dependence, since the decoder may discard information. The Gaussian is a latent input, with no Gaussian assumption on actual gauge links.

## Tried on

- **CHECKED · Two equally weighted start classes (2026-12-28), worked.** Use identity decoding, zero means, covariances $tI_m,t^{-1}I_m$, $t=(1+d)/(1-d)$, $0<d<1$. Set $K$ equal to the square roots of the densities relative to standard Gaussian measure. The balanced reference is $I$. Directly the defect is $\tfrac12[1-((1-d^2)/(1+d^2))^m]$. At $md^2=1/2000$ the certificate gives $2(1-\sqrt{1999/2000})<1/1501$. At $md^2=1$ the exact loss tends to $(1-e^{-2})/2$ despite vanishing individual scores.
- **ARGUED · Yang–Mills (2026-12-28), open.** Try this if covariance varies with the initial gauge orbit, a case outside the [common noise test](endpoint-noise-budget.md). At each rectangular doubling reject the certificate if $e+\sqrt{\mathbb E b_x}>1/\sqrt{3002}$. Test residuals on products of discarded loops before extrapolating from one plaquette. Neither an adequate decoder nor uniform control of the unnormalized score is known here.
