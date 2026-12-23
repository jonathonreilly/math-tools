---
name: Exact smooth norm extension by vanishing penalties
does: Extend a smooth subspace norm exactly while smoothing the transverse directions.
use_when: Ordinary regularization changes prescribed values on a closed linear subspace.
kind: construction
field: Banach space geometry
status: proved
checked: Codex checked the near-maximizer argument, sandwich and local disappearance of the penalty tail.
source: https://hexagonmath.org/2612.05767v1 §§2–4, initial extension and smoothing off the subspace
found: 2026-12-22
---

## Statement

PROVED. Let $X$ be a real Banach space whose dual has an equivalent weak-star lower semicontinuous locally uniformly rotund norm. For any closed linear $Y\subset X$ and equivalent norm $|\cdot|$ on $Y$ Fréchet differentiable off zero, there is an equivalent norm on $X$ Fréchet differentiable off zero restricting to $|\cdot|$. Local uniform rotundity means that unit vectors $u_n,u$ with $\|u_n+u\|\to2$ satisfy $\|u_n-u\|\to0$.

## Why it works

For $Y\ne0$ lift the norming functionals $Jv$ of unit $v\in Y$ through restriction with a continuous odd positively homogeneous right inverse $\sigma$ (CITED Bartle–Graves, symmetrized). Set $p=\sup_v\sigma(Jv)$ pointwise. CHECKED near-maximizers at a unit $y$ restrict to functionals tending in norm to $Jy$ by the CITED Šmulyan criterion. Continuity lifts convergence, giving the full derivative. Add a smooth quotient seminorm $d$ with kernel $Y$ in quadrature to get $N_1$.

For $n\ge1$ put $\delta_n=4^{-n}$, $c_n=1+2^{-n}$. Take smooth $N_1/(1+\delta_n)\le h_n\le N_1$ by adding a sufficiently small multiple of the squared rotund dual norm to $(N_1^*)^2$ and taking the predual of the square root. Write $f_n^2=h_n^2+c_nd^2$. Use the gauge $N$ of
$$\left\{x:\sum_n ((f_n(x)-1)_+/\delta_n)^2\le1\right\}.$$
It lies between $f_n/(1+\delta_n)$ and $\sqrt{N_1^2+c_1d^2}$, so touches the differentiable upper bound on $Y$. Convexity supplies the matching lower tangent. Off $Y$, for $n>m$,
$$N^2-f_n^2\ge2^{-m-1}d^2-4\cdot4^{-m}(N_1^2+d^2).$$
Choose $m$ locally so this is uniformly positive. The boundary equation is then finite near the normalized point and strictly decreasing in the radial denominator.

## Limits

One needs a dual rotund renorming, not just a rotund norm on the underlying vector space. The number of active terms need not be uniform near $Y$. No uniform bound on second derivatives is claimed. I used the cited selection and dual smoothness results without reproving them. For $Y=0$ the given dual renorming already suffices.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no present gap application. Extending a scalar test norm does not show the transfer estimate on the enlarged domain.
- ARGUED — a construction to test in smooth renorming problems where the dual rotundity hypothesis is weakened.
