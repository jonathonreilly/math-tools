---
name: A growing branching block with prescribed displacement
does: Retain a bounded velocity region where multiplicative growth pays for a rare directed terminal flight.
use_when: A positive evolution must amplify while reaching an expanding target instead of staying in a fixed box.
kind: construction
field: Linear kinetic equations
status: proved
checked: CHECKED by Codex by recomputing retention, the transverse derivative and the drift cost.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Nonuniqueness-for-the-periodic-hard-sphere-Boltzmann-equation-September-23-2026/paper.pdf § 9, retention, minorization and reference block lemmas and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Nonuniqueness-with-local-conservation-for-the-hard-sphere-Boltzmann-equation-October-5-2026/paper.pdf § 11, reference flight and block growth
found: 2026-12-22
---

## Statement

PROVED. In $E=\{v\in\mathbb R^3:|v|\le5\}$ take loss $\nu(v)=2\pi\sum_{\sigma=\pm1}|v-\sigma e_3|$ and gain kernel $2\nu(v)J(v,dv')$. Choose the sign with probability proportional to $|v-\sigma e_3|$, then $v'=(v+\sigma e_3+|v-\sigma e_3|n)/2$ for uniform $n\in S^2$. Retain only flights staying in $E$. Weight each ordered jump history by $e^{-\int_0^A\nu(V_s)ds}$ times the product of the gain kernels and jump-time differentials. Move with velocity $V_s$ between jumps.

For $0<d<1$, $0<\kappa<(48\pi/13)/(48\pi)=1/13$ and every sufficiently large $A$, uniformly in the starting velocity in $E$, histories ending inside $E$ with $|\int_0^A V_s ds-\kappa A e_1|<3d\kappa A/4$ have weight greater than eight.

## Why it works

CHECKED. For $s=|v|^2$ the child squared speed is uniform between $(s+1\pm\sqrt{(s+1)^2-4v_3^2})/2$ (a point if equal). Exit probability is at most $(s-24)_+/(s+1)\le1/26$. With $p=J(v,E)$, normalize to the Markov rate $2p\nu\le48\pi$ and conditioned jump law. The remaining potential $(2p-1)\nu\ge48\pi/13$ pays throughout.

Three jumps give a common minorization. Choose a partner at distance at least one and land near it, then use the opposite partner to land near $e_1$. For the third jump use $e_3$ and $n=-(e_1+e_3)/\sqrt2$. At $u=e_1$ the derivative of $(u+e_3+|u-e_3|n)/2$ in the preceding sphere's tangent direction $e_3$ equals $(e_1+3e_3)/4$, transverse to the last two angular columns. Thus the reference chain mixes uniformly. Symmetry gives zero mean and integrated variance $O(A)$. Spend $(1-\kappa)A-1$ mixing, one unit entering $B(e_1,d/4)$, then forbid jumps for $\kappa A$. The three displacement errors are bounded by $d\kappa A/4,5,d\kappa A/4$ on an event of probability at least $c_d e^{-48\pi\kappa A}$.

## Limits

Positive histories are indispensable. A common minorization requires actual lower density and bounded waiting rates. I did not verify the later perturbation to a measurable medium or the accessibility of the moving box.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, open for a local comparison only. For SU(2), products of two random fixed-angle rotations have two angular tangent planes. Test for a quantitative common density after conjugating one plane by the other factor. Shrinking angles make the density floor on a fixed ball fail by support. A normalized Markov operator has no positive branching potential by itself.
