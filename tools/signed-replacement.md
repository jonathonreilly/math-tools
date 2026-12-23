---
name: One-sided mass replacement followed by Fourier correction
does: Restores a transform symmetry while changing discrete masses only on an allowed set to the right.
use_when: The admissible support is one-sided, so no positive rounding rule can preserve both mass and first moment.
kind: construction
field: Harmonic analysis and Dirichlet series
status: conditional
checked: Codex checked the two-window constants, absolute mass budget and cancellation of the continuous part. The exceptional-set and Euler estimates are cited.
source: https://math.uwaterloo.ca/~mrubinst/selberg_d4/selberg-d4.pdf §§4–6, (4.5)–(4.10), (5.3), Lemmas 5.2 and 6.1, pp. 9–14, §9
found: 2026-12-22
---

## Statement

PROVED conditional linear step. For $x\ge Y>0$ take probability masses $U_1,U_2$ on allowed discrete labels in $(x,x+h]$ and $(x+100h,x+101h]$ respectively, $h=h(x)>0$. Assume Borel dependence. With means $b_i$ let $\lambda=(b_1-x)/(b_2-b_1)$ and $D_x=(1+\lambda)U_1-\lambda U_2$. Below $Y$ put $D_x=0$. Above the threshold $D_x$ has mass one, mean $x$, variation at most $101/99$, and
$$
 |\phi(x)-D_x\phi|\le(101/198)(101h)^2\sup_{[x,x+101h]}|\phi''|
$$
for every twice continuously differentiable $\phi$. Write $D\mu=\int D_x\,d\mu(x)$.

Let $z$ be discrete. Suppose the linear operator $K$ sends $z$ into a Banach space of densities and acts there with norm $\rho<1$. Suppose all pairings below converge absolutely, $D$ maps these inputs to measures on allowed sites, and a family of tests $G_t$ satisfies, on $z$ and this density space,
$$
 \langle G_t,K\mu\rangle=t^{-2}\langle G_{1/t},(I-D)\mu\rangle\quad(t>0).
$$
Then there is a correction $Tz$ supported on allowed labels such that $\Theta(t)=\langle G_t,z+Tz\rangle=t^{-2}\Theta(1/t)$.

## Why it works

CHECKED. Separation gives $\lambda\le1/99$. Subtract the affine Taylor part exactly and bound the rest against the variation measure. For a decreasing positive weight, variation in the weighted norm grows by at most $101/99$. Now take $f=(I+K)^{-1}Kz$ on densities so $\|f\|\le\|Kz\|/(1-\rho)$. With $\mu=z-f$, $K\mu=f$. Thus $Tz=-D\mu$ gives $z+Tz=(I-D)\mu+K\mu$. Its pairing is $H(t)+t^{-2}H(1/t)$ with $H(t)=\langle G_t,(I-D)\mu\rangle$.

PROVED in the paper's conditional construction, the labels are primes, sphere radius $(x/Y^2)^{1/4}$ in four dimensions, and $G_t(x)=\exp(-\pi t\sqrt{x/Y^2})$. Fourier transform after affine cancellation gives $K$. Use $h=x^{0.32}$ where both prime windows have sufficient counts and $h=x^{0.51}$ elsewhere. The small exceptional set is paid for by combining an integral norm with a weighted supremum.

## Limits

The correction is signed. If even a tiny negative mass is forbidden this route fails. Prime estimates in the construction assume RH for the ordinary zeta function. The paper uses a separate alternative if RH fails. Producing the Euler product also requires a nonlinear contraction in a different norm. The linear identity by itself proves neither the Euler product nor the location of zeros.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED consider cancelling a leading affine discretization error using observables at two larger sizes. Kill if the estimate is only one-sided or the second size leaves the allowed period. Signed weights cannot preserve an upper estimate without a lower control. Untested.
- Selberg class (2026-12-22) — PROVED use in the degree-four construction. For other degrees first check that the window exponents allowed by the Fourier decay overlap those allowed by exceptional counts.
