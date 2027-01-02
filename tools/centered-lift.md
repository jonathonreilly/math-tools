---
name: Diagonal error decay in a quadratic monomial lift
does: Lower polynomial degree to two while preserving stability for all nearby initial data.
use_when: The desired simulation on a monomial graph is easy but arbitrary initial moment errors may alter stability.
kind: construction
field: Polynomial differential equations
status: proved
checked: CHECKED the centered generating series, tracking estimates and large-radius comparison by hand. No complexity reductions verified.
source: https://hexagonmath.org/2612.09695v2 §11, first theorem on degree reduction
found: 2026-12-29
---

## Statement

PROVED. For rational polynomial $f:\mathbb R^N\to\mathbb R^N$ of degree at most $D\ge2$ with $f(0)=Df(0)=0$, there is an explicit quadratic field of dimension $\binom{N+D}D-1$ whose origin is Lyapunov stable, respectively locally asymptotically stable, exactly when the original one is. All periodic solutions and equilibria lie on the monomial graph. If $x\cdot f(x)\le-c|x|^{D+1}$ for some $c>0$ outside a ball, global asymptotic stability is also equivalent and bounded sets have bounded forward images uniformly in time.

## Why it works

Take $Y_0=1$, $Y_{e_i}=x_i$, variables $Y_\alpha$ through order $D$. Replace each monomial of $f$ by its variable to get $L(Y)$. Use
$$Y_\alpha'=\sum_{\alpha_i>0}\alpha_i(L_i+x_i)Y_{\alpha-e_i}-|\alpha|Y_\alpha.$$
CHECKED. In the exponential generating polynomial $\mathcal Y=\sum Y_\alpha\xi^\alpha/\alpha!$ truncated after order $D$, multiplication by $e^{-x\cdot\xi}$ cancels both the drift $x'=L$ and the extra $x$ term against the Euler operator. The centered coefficients then obey $C_\alpha'=-|\alpha|C_\alpha$, $C_{e_i}=0$. Inverting gives
$$x'=f(x)+\sum_{2\le|\alpha|\le D} C_\alpha\partial^\alpha f(x)/\alpha!.$$
Cut $f$ off locally to a field of Lipschitz constant $\lambda<1$, possible by the zero linearization. The cut-off perturbation costs $K|C(0)|e^{-2t}$. Pull back by the unperturbed flow to get a limiting initial point within $K|C(0)|/(2-\lambda)$ and forward tracking error at most that constant times $e^{-(2-2\lambda)t}$. Small stable starts never reach the cutoff. At infinity the extra radial term is $O(1+|x|^{D-1})$, so the stated dissipation traps trajectories. Their limit sets lie on the graph and, under global attraction there, contain zero. Stability gives convergence.

## Limits

The lift includes linear damping. For homogeneous quadratic output with energy conservation see [quadratic observer](quadratic-observer.md). The decay concerns auxiliary errors, not the original variables.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. A closed polynomial evolution of finitely many Wilson moments would permit this lift. The first omitted connected moment entering a retained equation invalidates exact closure. Artificial damping cannot supply a physical gap. No direct use.
