---
name: Transfer purity from a shared noisy channel
does: Bounds a fourth-trace defect by the cost of affine input shifts, common decoding and conditional approximation errors.
use_when: The initial state acts on slow latent coordinates while the physical endpoint may have a complicated distribution.
kind: decay-and-gaps
field: Transfer operators and probability
status: conditional
checked: Codex derived the comparison, the spectral obstruction and a bounded two-channel example by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-Infinite-Finitely-Presented-Simple-Amenable-Group-September-23-2026/paper.pdf §§4.2–4.3 for the noise mechanism, transfer extension in ../work/transfer.md
found: 2026-12-28
---

## Statement

**CHECKED** conditional extension of the noise comparison in family 253. Let $K\ge0$ be a real integral kernel with $\|K\|_{\rm HS}=1$ on standard probability spaces. Put $r(x)=\int K(x,y)^2dy$, $p_x(dy)=K(x,y)^2dy/r(x)$ for $r>0$, $X\sim r(x)dx$. Let $\xi$ be independent product noise as in [affine noise speed](affine-noise-speed.md), $J=\int(f')^2$. Take a common invertible $T$, square-integrable mean $\mu(X)$, and **one** Markov kernel $Q$ from noise space to endpoints. Assume measurable laws $\widehat p_x=Q_*\operatorname{law}(\mu(x)+T\xi)$ with $\mathbb E H^2(p_X,\widehat p_X)\le e^2$, where $H$ is the $L^2$ distance of square roots without the factor $1/\sqrt2$. With $C=\operatorname{Cov}(\mu(X))$,
\[
 1-\operatorname{Tr}((KK^*)^2)\le
 \left(2e+\sqrt{2J\operatorname{tr}(T^{-1}CT^{-t})}\right)^2 .
\]

## Why it works

**CHECKED.** For an independent copy $X'$, the trace equals the mean squared affinity of $p_X,p_{X'}$ by multiplying four kernel entries. One minus squared affinity is at most $H^2$. Insert the two fitted laws and use the triangle inequality in joint $L^2$. A common channel contracts $H$, and moving the input by $h$ costs $\sqrt J\,\|T^{-1}h\|$. Independence gives the factor two in the covariance.

For $T=I+B$, $B\succeq0$, $\|B\|_{\rm HS}\le R$, let $\lambda_i$ be the eigenvalues of $C$. The least possible trace cost is exactly
\[
 \min_{b_i\ge0,\ \sum b_i^2\le R^2}\ \sum_i\frac{\lambda_i}{(1+b_i)^2}.
\]
Indeed in an eigenbasis of $C$, convexity of $(1+t)^{-2}$ applied to each spectral measure gives the lower bound with $b_i=B_{ii}$. Deleting off-diagonal entries respects the budget and attains that diagonal cost. If $m$ eigenvalues are at least $\lambda>0$, the cost is at least $m\lambda/(1+R/\sqrt m)^2$ by Jensen. This tests a proposed fit before constructing its decoder.

## Limits

This is a sufficient test. A lower bound on its cost only rules out that certificate. The matrix may not be freely enlarged without paying for the changed laws. Diagonal optimization concerns the trace alone. The paper proves its field estimates for polygon exchanges, with no Wilson sampler.

## Tried on

- **CHECKED · Yang–Mills (2026-12-28), worked on a model, open on Wilson data.** Aim for squared cost at most $1/1501$ for each of four rectangular doublings at the same coupling and even side. Reject a fit if the displayed many-mode floor already exceeds that budget after multiplication by $2J$. The [worked calculation](../work/transfer.md) includes a noncommuting observable, a cutoff stress test and the missing Wilson inputs.
