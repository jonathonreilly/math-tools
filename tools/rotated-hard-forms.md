---
name: Thickening a hard example along rotation directions
does: Turn a single slow SOS example into a polynomial lower tail whose exponent is independent of ambient dimension.
use_when: A singularity involves few variables while the remaining transverse directions have quadratic growth.
kind: counterexample
field: Average-case polynomial optimization
status: proved
checked: CHECKED the perturbation split, dimension 70, infinitesimal rotation block and volume exponent by hand.
source: https://arxiv.org/pdf/2612.39852v1 Theorem 1.3, §§5.3–5.4, Lemmas 5.6–5.7 and (30)–(33)
found: 2026-12-26
---

## Statement

PROVED. Fix $n\ge4,d\ge2$ and a centered nonsingular Gaussian on the real degree $2d$ forms in $n+1$ variables. For each sufficiently small fixed $C>0$ there is $c>0$ such that for all sufficiently large $k$,
$$\Pr\{e_k(F)\ge C\|F\|_{\rm BW} k^{-4}\}\ge c k^{-280}.$$
Here $e_k$ is the minimum on $S^n$ minus the largest SOS lower bound with squared polynomials of degree at most $k$ modulo the sphere relation. The squared Bombieri–Weyl norm sums squared monomial coefficients divided by their multinomial coefficients. Constants can depend on the law, dimension and degree.

## Why it works

CITED hard input is the lifted Choi–Lam quartic with a $k^{-4}$ error floor. Use [Chebyshev localization](chebyshev-guard.md) to keep that floor after adding $\delta\|x\|^4$ for small fixed $\delta>0$. In variables $x\in\mathbb R^4,t\in\mathbb R,y\in\mathbb R^{n-4}$ homogenize $H=f(x)+\delta\|x\|^4/2+\|y\|^2$ to degree $2d$ using full squared radius powers. Split monomials into $U$ (no $y$ and at most four $x$ factors), $V$ ($t^{2d-1}y_j,t^{2d-2}x_i y_j$), and the rest $W$. On the sphere each remaining monomial is controlled by $\|x\|^4+\|y\|^2$ by AM–GM. Coefficient one-norm at most $\delta/4$ keeps the zero minimum at the poles. On $y=0$ the difference from the harder comparison form is SOS in the direction needed to add to a lower certificate. Indeed split any surviving monomial into degree $d$ halves each containing at least two $x$ factors. Both squares occur in $\|x\|^4(\|x\|^2+t^2)^{d-2}$, so complete a square.

CHECKED. Rotating each of $x,t$ against each $y_j$ differentiates the quadratic term into twice the corresponding $V$ monomial modulo $W$. The quartic derivative has at least three $x$ factors. Thus $(u,\theta,w)\mapsto(H+w)\circ g_\theta+u$ has invertible differential at zero. Keep the $w,\theta$ box fixed and shrink only $u$ at scale $k^{-4}$ by uniform Lipschitz stability (Prop. 5.5). The positive density and Jacobian on a small compact box give exponent $4\binom84=280$.

## Limits

The actual probability need not be of this order. No dimension-uniform prefactor. The uniform Lipschitz input and the cited hard example were not kernel-replayed here.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED. A test for rare bad backgrounds is to vary gauge-orbit directions before counting transverse constraints. Kill the estimate if the orbit map has a stabilizer reducing rank or if the neighborhood probability deteriorates with the number of links. No controlled Wilson event yet.
