---
name: Information from a switchable overlap cut
does: Bound mutual information by the cheaper random cut in a pair of replicas, without ferromagnetic signs.
use_when: A symmetry exchanges two copies inside disconnected components but deterministic separator entropy is too large.
kind: bound
field: Spin glasses and information theory
status: proved
checked: CHECKED by Codex — checked the switching involution, sign quotient and Jensen direction.
source: https://hexagonmath.org/2612.05729v1 — §§1–3, Cutting one color and proof of the separation estimate
found: 2026-12-22
---

## Statement

PROVED. Let $(J,S)$ be stationary on $\mathbb Z^2$, nearest-neighbor real couplings with finite first moments and, given them, a zero-field Ising Gibbs law at $0<\beta<\infty$. Take two conditionally independent samples $\sigma,\tau$, color vertices by $\sigma_x\tau_x$. For finite $A$ inside and $B$ outside a separating rectangular band let $D$ be the cheaper over the two colors of a cut meeting every monochromatic traversal in that color, cost $\sum_{e\in C}|J_e|$. Then in nats
$$I(S_A;S_B\mid J)\le2\log 2+4\beta E D.$$
For nested rectangles with sides and gaps comparable to $L$, $ED=o(L)$. The inequality itself needs only the finite separating geometry and Gibbs symmetry.

## Why it works

Open bonds satisfied by both replicas independently with probability $1-e^{-4\beta|J_e|}$. Closing the cut has conditional probability at least $e^{-4\beta D}$. On the event that one color cannot escape from $A$, choose it deterministically and flip both samples on all its open components meeting $A$. CHECKED. Opposite-color weights cancel, equal-color closed weights are constant, and open edges never cross the flip. The map preserves its own selection and changes the first pattern on $A$ to the second up to sign. Thus for patterns modulo sign the joint mass times conditional nonescape probability is bounded by product mass. Apply minus log and conditional Jensen, then restore two signs.

With no infinite plus cluster cut long plus arms on an intermediate perimeter. With one such cluster, join nearby representatives to form a winding walk, repairing failed segments deterministically. Minus crossings must hit repairs. Uniqueness uses Burton–Keane (CITED).

## Limits

Planar separation is essential for the little-o argument. I did not check the Gaussian overlap tail application. Sublinear information still allows a shared bit.

## Tried on

- Yang–Mills (2026-12-22) · CHECKED. A direct sign switch fails. Write the two lifts as signs times representatives and let $c,c'$ be their unsigned-representative plaquette half-traces. If the sign products on the face are $s,-s$, the exponent contains $\beta s(c-c')$. Identity lifts and one diagonal link with angles $\pm\pi/3$ in the second copy give $1,1/2$. This persists as a mismatch on an open set. Flipping the common sign on that link changes all six incident terms in the same direction if that link alone has opposite signs. ARGUED. Even a subarea bound would miss the constant target. See the [test using raw pairs](../work/2026-12-22/b04/strip.md). The spin-glass pure-state multiplicity problem is a natural application.
