---
name: Escape of mass from a steep turning point
does: Exclude persistent local mass near a simple steep turning point by solving two limit measure equations.
use_when: The rescaled potential converges to a linear function but normalizing on the turning region would lose the global mass bound.
kind: concentration
field: Semiclassical analysis
status: proved
checked: CHECKED by Codex on the energy identities, the atom at zero and the integrability contradiction.
source: https://github.com/long-mathematics/schrodinger-observability/blob/d218d65931150c960519dd1bea356ef6f2c433de/papers/radial.pdf §3, equation (4), pp. 3–4, application in Theorem 1
found: 2026-12-28
---

## Statement

PROVED in the turning point argument. Let $h\downarrow0$ and on intervals exhausting $\mathbb R$ let Hilbert-valued $u_h\in H^2_{\rm loc}$ solve
\[
 h^2u_h''+B_h(x)u_h=h^2 F_h,\quad B_h\to x\text{ in }C^2_{\rm loc},
\]
with $B_h$ real, $\int\|u_h\|^2\le C$ globally, $\|F_h\|_{L^2_{\rm loc}}=O(1)$ on every compact set. Then $\int_{-M}^M\|u_h\|^2\to0$ for each fixed $M$. For $b(r)=\lambda-\gamma/r^2$, $\gamma,\lambda>0$, use $r_*=\sqrt{\gamma/\lambda}\to\infty$, $\sigma=2\gamma/r_*^3\to\infty$, $h=\sigma^{-1/2}$, $B_h=b(r_*+x)/\sigma$ and the Hilbert space of square-integrable time profiles.

## Why it works

Test with a squared cutoff times $u_h$ to bound $hu'_h$ locally. Extract vague limits $\mu,\zeta$ of the squared norms of $u_h,hu'_h$ times $dx$. Integration by parts gives $\zeta=x\mu$. CHECKED differentiating $h^2\|u_h'\|^2+B_h\|u_h\|^2$ cancels the potential term, leaving $B_h'\|u_h\|^2+2h^2\Re\langle F_h,u_h'\rangle$. The latter error is locally $O(h)$ in $L^1$, hence $2(x\mu)'=\mu$. Positivity excludes $x<0$, and on $x>0$ the equation says $(\sqrt{x}\mu)'=0$. The resulting $cx^{-1/2}dx$ has infinite tail unless $c=0$. Multiplication by $x$ kills any atom at zero on the left, so none survives on the right.

## Limits

Global normalization must precede translating and taking the limit. Normalizing by the mass of a small cell could allow the infinite-tail solution. This is one step of the order-uniform Hankel theorem. I did not audit the CITED uniqueness and Bessel estimates.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED test for escape toward high representations in a radial reduction. It needs a scalar linear turning potential and small residual in a common Hilbert space. Coupling to equally large neighboring representation channels would invalidate the model. No such reduction established.
- Uniform radial observation (2026-12-28) — PROVED the steep case is removed before selecting spatial intervals. The other regimes use separate arguments.
