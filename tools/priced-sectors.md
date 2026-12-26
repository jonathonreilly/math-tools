---
name: Recovering skipped particle sectors from price response
does: Recover a fixed-sector asymptotic from all minimizing deficits and monotonicity without assuming convex sector energies.
use_when: Changing particle number makes a local comparison possible but the sector of interest may never minimize.
kind: comparison
field: Atomic ionization
status: proved
checked: Codex checked secant order, zero-price normalization and the coefficient via an independent restricted dual bound. The many-body price law is an input.
source: OpenAI math, [§6, integrating the price](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Generalized-ionization-energies-for-full-Coulomb-atoms-September-24-2026/build/sections/06-fixed-sectors.tex#L1-L96), [§5, singular profile](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Generalized-ionization-energies-for-full-Coulomb-atoms-September-24-2026/build/sections/05-limit.tex#L235-L321)
found: 2026-12-22
---

## Statement

**PROVED · Reduction.** Along integers $Z>m\to\infty,\ Z/m\to\infty$, let $E_Z(n)$, $n\ge0$ integer, be nonincreasing, bounded below, with $E_Z(Z)-\inf_n E_Z(n)=o(m^{7/3})$. Write $P(\lambda)=\min_n(E_Z(n)+\lambda n)$. Suppose for each fixed $t>0$, every choice of minimizer $n_t$ at $\lambda=tm^{4/3}$ satisfies $(Z-n_t)/m\to qt^{3/4}$ for some common $q>0$. Then
$$
 \frac{E_Z(Z-m)-E_Z(Z)}{m^{7/3}}\longrightarrow\frac37 q^{-4/3}.
$$
The manuscript proves the price hypothesis for its Coulomb model using a separate conditional field limit and companion inputs.

## Why it works

**CHECKED.** Set $G(t)=[P(tm^{4/3})-tm^{4/3}Z-E_Z(Z)]/m^{7/3}$, $d_t=(Z-n_t)/m$. Testing the other endpoint's optimizer bounds the secant for $0<v<t$ between $-d_t$ and $-d_v$. Take limits first on a finite partition, then refine it. Since $-o(1)-vd_v\le G(v)\le0$, the limiting integral starts at zero. Hence $G(t)\to-4qt^{7/4}/7$.

The source brackets the requested index between minimizers. Alternatively $G(t)+t$ bounds the target from below at every $t$, attaining the desired limiting coefficient at $t_*=q^{-4/3}$. For $t>t_*$ the optimizer eventually has fewer particles than the target. Monotonicity bounds the target above by $G(t)+td_t\to3qt^{7/4}/7$. Send $t\downarrow t_*$.

## Limits

**CHECKED.** Without monotonicity a skipped sector may carry an arbitrary upward spike. Pointwise response suffices at fixed prices, with no interchange of a limit with the price derivative. The error is on the cumulative scale and cannot be differentiated term by term.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), no direct use.** Electric flux modulo two has no ordered deficit tending to infinity. A chemical potential for bare excitations would require both a conserved ordered label and monotone energies.
- **ARGUED · Individual atomic ionization energies (2026-12-22), open.** To pass to first differences test whether the price uncertainty and the spacing of exposed sectors resolve one electron. The displayed hypotheses do not.
