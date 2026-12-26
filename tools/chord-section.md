---
name: An exponential integral as a Hamiltonian section coordinate
does: Replace a multiply crossing family of hyperplanes by smooth levels whose characteristic lines meet a fixed section once.
use_when: The normals all point strictly to one side in a symplectic pairing but the raw crossing time is ambiguous.
kind: construction
field: Symplectic geometry
status: proved
checked: Codex differentiated the implicit coordinate and checked completeness and uniqueness.
source: https://hexagonmath.org/2612.08228v1 §§2–3, chord lemma and fixed section
found: 2026-12-26
---

## Statement

PROVED (fixed-section step). In $\mathbb R^{2n}$ with standard quarter turn $J$ and $\omega(v,w)=\langle Jv,w\rangle$, take smooth $f_s(x)=\langle b_s,x-x_0\rangle$ on $a\le s\le c$, $\varepsilon>0$ and $a<l<c$. Assume a unit $\zeta$ and $m>0$ satisfy $\omega(b_s,\zeta)\ge m$ throughout. Define $F_t=\int_a^t e^{f_s/\varepsilon}ds$ and $\Omega=\{F_l<1<F_c\}$. Then $F_{P(x)}(x)=1$ defines a smooth coordinate $l<P<c$. On each level the field $U=J\int_a^P e^{f_s/\varepsilon} b_s\,ds$ is complete and its orbits meet each $\langle\zeta,x\rangle=h$ once. The section on the level is a smooth graph over $\{\zeta,J\zeta\}^\perp$ along $J\zeta$.

## Why it works

CHECKED. Strict increase in $t$ gives existence and makes each level the entire closed set $F_t=1$. Differentiation gives $U=-\varepsilon e^{f_P/\varepsilon}J\nabla P$. The integral weights sum to one, so speed is bounded and $\langle\zeta,U\rangle\ge m$. Closedness gives completeness. Moving along $J\zeta$ decreases every $f_s$ at rate at least $m$, giving the graph by monotonicity and the implicit function theorem.

PROVED. The normals come from smoothed chords. Swapping two adjacent velocity arcs preserves dual cost and changes action by minus the symplectic area of their displacements. Maximal action therefore forces weak cyclic order.

## Limits

ARGUED. Weak order alone does not give $m>0$. The application smooths and trims endpoints and works first inside a contracted convex body. I did not check the remaining cylinder capacity or exact boundary-contact arguments.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED — no use seen. A uniform oriented transverse cone for Wilson configurations is missing.
