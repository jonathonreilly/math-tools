---
name: Changing only the observed drift after a hidden coupling
does: Bounds path relative entropy without charging a large oscillatory hidden force directly.
use_when: The alternative has a different latent coordinate and feedback uses only the visible history.
kind: comparison
field: Controlled diffusions
status: proved
checked: CHECKED by Codex by the sign of the change of measure and both corrector estimates.
source: https://hexagonmath.org/2612.08186v1, §§2–4, Fixed-resource opacity and A visible-only likelihood change
found: 2026-12-26
---

## Statement

PROVED (core comparison). Under a reference law $R$ on $[0,T]$, let visible $X$ and hidden $Y$ solve the comparator with independent Brownian drivers, noise $\sqrt{2\theta_t}$ in each coordinate, drifts $f_x(X,Y)+a_t,f_y(X,Y)$. On the same space start $\bar Y$ at $Y_0$ and evolve it with the same hidden driver and alternative drift $F_y(X,\bar Y)$. Require common initial law, independent seed $S$, the same progressive controls of $(X_{\le t},S)$, bounded force, $0<\theta_-\le\theta\le\theta_+<\infty$, existence without explosion and weak uniqueness of the controlled laws. If $\Delta=f_x(X,Y)-F_x(X,\bar Y)$ is bounded then
\[
D(P_f^{X,S}\Vert P_F^{X,S})\le E_R\int_0^T\Delta_t^2/(4\theta_t)\,dt .
\]

In the paper $V=2\log\cosh(x+y)+\log\cosh(x-y)$, $f=-\nabla V$, $p=e^{-V}/\pi$ the initial density, $\psi=p\tanh(y)\sin(kx)/(10k)$, $F=f+p^{-1}(\partial_y\psi,-\partial_x\psi)$, integer $k\ge1$. The bound is $O(k^{-2})$ for deterministic measurable temperatures, $O(k^{-2}+B^2k^{-4})$ for adapted càdlàg $h=1/\theta$ of finite variation with $E_R\mathrm{Var}_{[0,T]}(h)^2\le B^2$ (total variation). Constants depend on the fixed horizon and control bounds.

## Why it works

CITED Girsanov. CHECKED tilt the visible Brownian motion by integrand $-\Delta/\sqrt{2\theta}$. Substituting the shifted Brownian motion leaves $F_x+a$ and the auxiliary coordinate already has $F_y$. Project to $(X,S)$. For $g=\tanh(\bar Y)\cos(kX)$, Itô gives $dg=(-k^2\theta g+R_t)dt+dM$, with drift remainder and martingale coefficient of $L^2$ size $O(k)$. A deterministic backward integrating factor of size $O(k^{-2})$ controls $E|\int_0^t g|^2$. For adaptive temperature, integrate $h\,dg$ by parts instead. The extra term has norm at most $B/k^2$. Compare the hidden paths by Gronwall on the fixed Lipschitz drift.

## Limits

The controller cannot see the auxiliary variable. The deterministic backward factor would anticipate adaptive temperatures. Constants need not hold on growing horizons. I did not check the fast-feedback limiting construction.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED test whether an observed scalar hierarchy could hide a different latent dynamics. The construction allows irreversible currents, so it cannot disprove a reflection-positive Wilson implication. Require a reversible counterpart before using it there.
