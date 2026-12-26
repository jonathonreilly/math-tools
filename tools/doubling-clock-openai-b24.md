---
name: Continuation by signed energy doubling times
does: Control every high-energy doubling by a logarithmic signed impulse bound for a relativistic characteristic.
use_when: Absolute force estimates lose a power of energy and the label attaining the maximum may change.
kind: multiscale
field: Relativistic kinetic equations
status: proved
checked: CHECKED by Codex by deriving the first-passage bound and verifying the ramp margins independently of the kinetic estimates.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Global-classical-solutions-of-the-three-dimensional-relativistic-Vlasov-Maxwell-system-September-23-2026/paper.pdf §§ 1–2 and 7–10, signed momentum increments, direction changes, selection, closure and continuation
found: 2026-12-22
---

## Statement

PROVED by the manuscript. In three space and three momentum dimensions put $q(v)=\sqrt{1+|v|^2}$ and $u(v)=v/q(v)$. Transport $f$ with velocity $u$ and force $E+u\times B$. Use $E_t=\nabla\times B-\int uf\,dv$, $B_t=-\nabla\times E$, $\operatorname{div}E=\int f\,dv$, $\operatorname{div}B=0$. Assume nonzero nonnegative smooth compactly supported $f_0$, smooth square-integrable initial fields bounded with all derivatives, and the two constraints initially. Fix $T_0<\infty$. On any compact classical interval $[0,t_*]$ within it (fields continuous in $L^2$, phase support compact, solution $C^1$), take dyadic $P\ge P_0$ at least $1024$ times the maximum $q$ up to $t_*$ over characteristics from $\operatorname{supp} f_0$. On every subinterval of length $I$ on which one such momentum $V$ stays at $q(V)\in[w/8,8w]$, $w=2^k$, $k\ge0$ integer,
$$
 |\Delta V|\le MP\sqrt I+AI\,P^2\log(2+P)/w.
$$
$P_0,M,A\ge1$ depend only on data and horizon. Thus momentum cannot escape in finite time. The abstract first-passage argument also works for a continuous energy with this inequality on its doubling intervals and $w$ comparable to $P$.

## Why it works

In the small source-angle sector use [the signed primitive](retarded-primitive.md) only on bins exceeding their direct budget. Count exits of the normalized momentum direction using disjoint endpoint-zero ramps. Occupation in intermediate angles improves because the two direction partitions have a common refinement whose size is bounded by their sum. The weighted estimate has linear-time coefficient $C_\eta(M+\sqrt A)$, leaving room to close after the edges are restored.

CHECKED. At the first time the envelope reaches $R=2^n$, follow the attaining label back to its last $R/2$ crossing. Use $P=1024R,w=R$ on this prefix. Since $q$ is 1-Lipschitz, the duration is at least $\min\{(4096M)^{-2},1/(4\cdot1024^2 A\log(2+1024R))\}$. These intervals have disjoint interiors and their lower bounds have divergent sum.

## Limits

CITED continuation criterion requires a separate field argument. The source localizes the divergence-free remainders by cutting off their vector potentials. I did not verify all angular exponents, initial-field localization or the cited local theory. A logarithm raised to a power above one no longer yields divergence by this estimate. See [the ramp version](signed-doubling.md) for a reusable closure.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. A fixed positive excess persisting at all scales satisfies every change-only upper bound. Excluding rapid growth does not force a descent below the pressure threshold.
