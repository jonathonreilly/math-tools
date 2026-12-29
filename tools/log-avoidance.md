---
name: A logarithmic test against saturation by finite jumps
does: Exclude terminal mass on an equality set when a nearly conserved potential has degenerate curvature.
use_when: Small total Jensen loss gives no direct control of motion along the Hessian kernel.
kind: rigidity
field: Martingales and quantum information
status: proved
checked: CHECKED the logarithmic Hessian test, jump integration and order of limits by hand. The full three-cone polynomial and angle certificate not verified.
source: https://github.com/diegoxfx/quantum-spin-preprints/blob/aa09278d736df9a3bc8766fed7d20906d8c2c20f/papers/bell-patterns/bell-patterns.pdf §7, (13)–(17), pp. 11–13
found: 2026-12-28
---

## Statement

PROVED (abstracted). Take a sequence of finite-horizon martingales in a common compact convex product, starting at a fixed $x_0$, with one predictable block changing at each step. Let continuous nonnegative $H_i(x;v)$ be quadratic in the active increment, independent of block $i$. Assume $E\sum H_i(x;\Delta)\to0$. For nonnegative $C^2$ function $d$ near the product, $d(x_0)>0$, suppose for $0<e\le1$ the active Hessian of $g_e=-\log(e+d)$ satisfies
$D_i^2 g_e[v,v]\le A\|v\|^2+(B/e)H_i(x;v)$
uniformly. Every weak limit of the terminal laws gives mass zero to $\{d=0\}$.

## Why it works

CHECKED. Taylor integration along a full jump costs half the displayed terms because the passive data stay fixed. Conditioning cancels the linear term. Orthogonality bounds the expected sum of squared increments by the squared diameter. Pass to a weak limit at fixed $e$, then let $e$ tend to zero, using a common lower bound on $g_e$.

PROVED construction in §7.3–4. Use $d=\|P\|^2+\lambda\|R\|^2$ where near the zero set $\|R\|\le L\|P\|$. On unit kernel directions there, $D_iP[v]=0$ but $\|D_iR[v]\|$ is uniformly positive. Near these directions $(D_i d[v])^2/(e+d)\le8\|D_iP[v]\|^2+8\lambda^2 L^2\|D_iR[v]\|^2$. For small fixed $\lambda$ this is dominated by $D_i^2d[v,v]$ on a smaller neighborhood. Elsewhere near the zero set $H_i$ is bounded below on unit directions, so a cost $O(1/e)$ suffices. Away from that set use bounded derivatives.

## Limits

ARGUED. The test needs control throughout each jump. A null direction tangent to all defect coordinates can prevent the construction. Choose e only after taking the limit of the expected loss.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · Untested. Apply to a compact normalized two-replica exposure martingale only if near-saturation forces small curvature cost. Stop if a block changes both the passive coefficients and the active variable or the gauge orbit supplies a common undetected tangent.
- Single-copy Bell crossing (2026-12-28) · PROVED strict non-saturation for the two-pattern argument, without an explicit uniform improvement size.
