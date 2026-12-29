---
name: A fractional divisor barrier at normal crossings
does: Dominate a smooth semipositive form by the complex Hessian of a continuous function vanishing on its null curves.
use_when: Two null branches cross and the logarithmic derivative of a defining section has cancellation.
kind: bound
field: Complex Monge–Ampère equations
status: proved
checked: CHECKED by Codex on the two crossing sectors and the smooth branch
source: https://arxiv.org/pdf/2612.40702 §3, Steps 2–4, pp. 8–10
found: 2026-12-26
---

## Statement

PROVED. On a smooth complex surface let $D=\sum m_i C_i$ be an effective divisor with compact simple normal crossing support and positive integer multiplicities. Suppose a smooth Hermitian metric on $\mathcal O(D)$ satisfies $dd^c\log|e|^2>0$ in local holomorphic frames near the support, with $dd^c=i\partial\bar\partial$. Let $\theta$ be smooth closed semipositive of type $(1,1)$ and vanish on each tangent bundle $TC_i$. For the canonical section $s$ and $0<\lambda\le(2\max m_i)^{-1}$, some $C>0$ gives $q=C|s|^{2\lambda}$ continuous, zero on the support and $dd^cq\ge\theta$ there and nearby as currents.

## Why it works

CHECKED. Write $s=z^a w^b e$, $g=\log|e|^2$. Taylor at the nonnegative diagonal minima and positivity bound $\theta(\xi)$ by a constant times $|w|^2|\xi_z|^2+|z|^2|\xi_w|^2$. On $|w|\le|z|$, use $bz\xi_w=zw\partial(\log |s|^2-g)(\xi)-aw\xi_z$. The bound becomes $O(|w|^2)(|\xi|^2+|\partial\log |s|^2(\xi)|^2)$. Now $|s|^{2\lambda}\gtrsim |w|^{2\lambda(a+b)}\ge|w|^2$. The Hessian contains the two needed terms with factors $\lambda,\lambda^2$. Swap branches on the other sector. At a smooth point use $s=w^b e$ and control $\xi_w$ directly. CITED removability for continuous local plurisubharmonic potentials gives the current inequality.

## Limits

ARGUED. The constant depends on metric positivity and the exponent. A negative definite intersection matrix is used upstream to produce the metric via the dual bundle. I did not verify that global construction.

## Tried on

- Yang–Mills (2026-12-26) ARGUED · No use seen. A possible further test is continuity of degenerate Monge–Ampère solutions in higher dimensions with crossing null divisors. Additional tangential directions need separate estimates.
