---
name: A symplectic ball from holomorphic vanishing
does: Turns an isolated zero of order at least k into a ball of any capacity less than πk for a graph Kähler form.
use_when: Holomorphic equations define a relatively compact exhaustion and a flat ambient term is available.
kind: construction
field: Symplectic geometry
status: proved
checked: Codex checked the uniform inner radius, Moser direction and radial pullback by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Symplectic-Balls-in-Symmetric-Polar-Products-September-22-2026/paper.pdf §2, holomorphic ball theorem
found: 2026-12-26
---

## Statement

**PROVED.** Let $n,m,k\ge1$ be integers, $\Omega\subset\mathbb C^n$ open containing $0$, $f:\Omega\to\mathbb C^m$ holomorphic, $f^{-1}(0)=\{0\}$, $|f(z)|=O(|z|^k)$ near $0$. For $\tau=|f|^2$ require $\{\tau\le s\}$ compact in $\Omega$ for every $0<s<1$. Put $d^c h(X)=-dh(iX)/4$. The domain $V=\{\tau<1\}$ with $\omega=dd^c(|z|^2+\tau)$ admits a smooth symplectic embedding of the standard ball $\pi |z|^2<c$ for every $0<c<\pi k$.

## Why it works

Let $a=c/\pi$ and choose $a<\mu<bk<k$. Both $\tau$ and, off zero, $\log\tau$ are plurisubharmonic by Cauchy–Schwarz. Replace $\tau$ by $H=\chi(\log\tau)$ where $\chi$ agrees with the exponential near zero and has slope $b$ far to the left. Interpolate the derivative by $b+\beta(t)(e^t-b)$ using a smooth increasing cutoff transitioning within $(\log b,0)$. This is convex increasing.

On a fixed small outer sphere choose $M$ so $P_\delta=\mu\log(|z|^2+\delta)-M<H-2$ for all $0<\delta\le1$. Since $H\le bk\log|z|^2+O(1)$, $P_\delta>H+2$ inside a fixed punctured radius $r$ independent of $\delta$. Glue by a smooth convex maximum agreeing outside a unit difference. The new potential $\widetilde H$ equals $P_\delta$ near zero and differs from $\tau$ only on a compact subset. Interpolate the forms linearly, retaining $|z|^2$ for strict positivity. The Moser field satisfies $\iota_{Y_s}\omega_s=-d^c(\widetilde H-\tau)$, so its inverse flow takes the new form to the original one.

**CHECKED.** On the radial piece the map $z\mapsto\sqrt{1+\mu/(|z|^2+\delta)}\,z$ pulls the standard primitive back to the new one. The squared radius $t+\mu t/(t+\delta)$ is increasing and at $t=r^2$ exceeds $a$ for $\delta<r^2(\mu/a-1)$. Invert this map before applying the inverse flow.

## Limits

The form includes the flat term. Vanishing need not have nondegenerate leading forms. No endpoint capacity or boundary smoothness is asserted. The comparison with other capacities is not checked.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED.** No direct use. An isolated holomorphic zero with a large symplectic ball is not a bound on the physical transfer spectrum.
- Viterbo volume inequality (2026-12-26) — **ARGUED, untested.** Seek an injective realization in a proposed extremal domain. A multiple-valued momentum change breaks the deduction.

