---
name: Exact within-label loss in doubled purity
does: Separate a measured label coincidence from unresolved variation in conditional midpoint laws.
use_when: Two periodic lengths share a spatial state space but have different normalizations.
kind: bound
field: Operator theory
status: proved
checked: Scan author derived the identity and refinement law. C242 simulation was not rerun
source: [C242, §§3–5, 22 December UTC](https://github.com/nihilist-narwhal/yang-mills/blob/89789ccddce611f1d4f8fb92f65bbecbbb62f37c/codex/research/242-records.md) [C242's table](https://github.com/nihilist-narwhal/yang-mills/blob/89789ccddce611f1d4f8fb92f65bbecbbb62f37c/codex/research/242-records.md#L21-L32) [C241 bridge](https://github.com/nihilist-narwhal/yang-mills/blob/89789ccddce611f1d4f8fb92f65bbecbbb62f37c/codex/research/241-bridge.md) [2026-12-22 L213–240](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-22-astra63.md#L213-L240)
found: 2026-12-22
---

## Statement

For even $D$ take symmetric nonnegative kernels $M=T^{D/2},K=M^2$ with $Z_D=\operatorname{Tr}K$, $Z_{2D}=\operatorname{Tr}K^2$ positive finite. Set $P=Z_{2D}/Z_D^2=e^{-h}$, $r(dx)=K(x,x)dx/Z_D$, $q(dx\,dx')=K(x,x')^2dx\,dx'/Z_{2D}$ and $p_x(dy)=M(x,y)^2dy/K(x,x)$. Let $F_x$ project onto $\sqrt{dp_x/dy}$. For a finite label $A$, $r_i=r(A=i)>0$, $\rho_i=E_r[F_x|i]$, define $H_A=\sum_i q(A=A'=i)/r_i$. Then $PH_A=\sum_i r_i\operatorname{Tr}\rho_i^2=1-\eta_A$, $\eta_A=E_r\|F_x-\rho_A\|_{\rm HS}^2$.

## Why it works

The feature inner product is $K(x,x')^2/(K(x,x)K(x',x'))$. Average independent starts conditional on one common label. For a refinement $B$, $P(H_B-H_A)=E_r\|\rho_B-\rho_A\|_{\rm HS}^2$. Starting with a constant label gives $H_A\ge1$.

## Limits

Use short-period denominators. A common symmetry preserves coincidence, independently resetting signs can erase it. Refinement gives lower tests only.

## Tried on

- Yang–Mills mass gap (2026-12-22): Open. $\log H_A>0.01$ excludes that box. C242 reported $H_A-1\approx0.33$ for 48 winding labels at $2D=12,\beta=2.45$. This unmatched simulation is no rigorous rejection. Refine by Fourier modes and price [recovery](label-recovery.md).
