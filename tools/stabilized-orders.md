---
name: Interpolating from the true intercept of stabilized divisor orders
does: An eventual affine family with integrable metrics yields sections by anchoring at the actual zeroth line.
use_when: A minimum of divisorial orders changes its active component before becoming linear and the intercept may jump.
kind: construction
field: Complex algebraic geometry
status: proved
checked: CHECKED by Codex for the floor comparison and the dependence of the mixing exponent
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cohomological-transfer-and-equivariant-anticanonical-sections-September-26-2026/build/source/sections/stabilized.tex#L135-L294 (§ on actual direct-image lines and stabilized orders)
found: 2026-12-26
---

## Statement

**PROVED, extracted form.** On smooth connected projective complex $Y$ let $A_s$ be lines, $s\ge0$, given by $K_Y+A_s=\mathcal O(C_s)$. On a fixed finite set of primes $B$ let
$$ C_s(B)=\left\lfloor\min_i(e_i+s c_i)/b_i\right\rfloor $$
with finite nonempty lists of integral $e_i,c_i$, positive integral $b_i$, and integral minimum slopes $v_B=\min_i c_i/b_i$ after passing to a progression starting at zero. All other coefficients are zero. Assume $H^0(Y,K_Y+A_0)\ne0$ and that each $A_s$ has a semipositive metric $\psi_s$ with $e^{-\psi_s}$ locally integrable. Require curvature of $\psi_0$ to dominate a positive multiple of a Kähler form. Then $H^0(Y,K_Y+A_s)\ne0$ for all sufficiently large $s$ in the progression (renumbered after clearing slopes).

## Why it works

**CHECKED.** Set $V=\sum v_B B$. Eventually only minimal slopes contribute, so $A_s=A_\infty+sV$ with $C_\infty\ge C_0$, because the intercept minimum is over a subset. The true line $A_0+sV$ embeds in $A_s$ even when the two intercepts differ. For example $\min(2s,3+s)$ has true intercept zero and eventual intercept three.

For fixed $s$ choose $u$ very large in the stable range and smooth reference weight $\psi_\infty$ on $A_\infty$. Then $\psi_0+(s/u)(\psi_u-\psi_\infty)$ is a strictly positive metric on $A_0+sV$. Strong openness (**CITED**) supplies integrability at $(1+\eta)\psi_0$. Choose $(s/u)(1+\eta)/\eta\le1$ and use Hölder. There is no need for a uniform higher exponent at $u$. Nadel vanishing (**CITED**) identifies the section dimension with the Euler polynomial for every $s\ge0$. Its value at zero is positive, so only finitely many positive integers can fail. Use the inclusion.

## Limits

The pole formula uses regular local lifts to actual direct images. A reflexive extension on its own does not prove integrability. I did not verify the paper's toroidal preparation. The abstract version requires no assertion about the Euler characteristic at $A_\infty$.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED.** No direct use. A minimum over finitely many affine orders can stabilize, while an increasing transfer spectrum can keep changing the effective contribution to the trace.
