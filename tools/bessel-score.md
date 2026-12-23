---
name: Resolvent mixture for the Bessel log score
does: Represent a coupling derivative by a positive mixture of heat differences.
use_when: A common convolution normalization cancels between two expectations.
kind: algebraic
field: Spectral theory
status: proved
checked: Scan author checked the two-period seam derivative
source: [C164 §3](https://github.com/nihilist-narwhal/yang-mills/blob/2d9152849d423b6e8b1a22110fe5345db424dfd5/codex/research/164-electric.md#L74-L155) [C167 §§1–3](https://github.com/nihilist-narwhal/yang-mills/blob/2d9152849d423b6e8b1a22110fe5345db424dfd5/codex/research/167-lift.md) [Outline GL3](https://github.com/ethanwsussman/Yang--Mills-LLM-experiment/blob/31a47c543775/YM4_sketch_500.tex#L2197-L2231) [2026-12-20 L127–149](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-20-astra63.md#L127-L149)
found: 2026-12-20
---

## Statement

For $b>0$, integer $j\ge1$, $z=j^2-1$, $g_j=\partial_b\log(I_j(b)/I_1(b))$, let $A=-\partial_x^2+1+b^2e^{-2x}$ be Dirichlet on the positive half-line. Set $y_z=I_{\sqrt{1+z}}(be^{-x})/I_{\sqrt{1+z}}(b)$ and $m=\|y_0\|^2$. Draw $\Lambda$ from the spectral measure of $A$ in $y_0/\sqrt m$, then $u$ with density $\Lambda^2u e^{-\Lambda u}$. Then $bg_j=m E[\Lambda z/(\Lambda+z)]=m E[(1-e^{-uz})/u]$.

## Why it works

The decaying boundary solution has $y_z-y_0=-z(A+z)^{-1}y_0$. Integrate the Wronskian to get $bg_j=z\langle y_z,y_0\rangle$. The resolvent gives monotone positive increments.

## Limits

Use the same heat time in both expectations. Positivity of the score gives no sign for a difference. Weights $1,t$ give purity loss derivative $2(1-t)/((1+t)(1+t^2))$.

## Tried on

- Yang–Mills mass gap (2026-12-20): Worked as an identity. Mark one electric step in period $D$ and repeat it in $2D$, other couplings fixed. Rank one at zero gives $h=2M\int_0^\beta(E_{p_b}-E_{\hat p_b})g_j\,db$ for single-edge label laws, $M=3(2D)^3$. Cancellation remains open.
