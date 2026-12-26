---
name: Direction changes paid by the triangle deficit
does: Bound the mass at first changes of direction in an additive vector tree independently of depth.
use_when: A direction must be kept until it changes appreciably, even if some intermediate vectors vanish.
kind: multiscale
field: Harmonic analysis
status: proved
checked: CHECKED by Codex by a stopped frontier identity and conservation of particle mass
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-Endpoint-Gradient-Bound-for-the-Centered-Disk-Maximal-Operator-September-26-2026/article.pdf §4, particle measure and intrinsic marks
found: 2026-12-22
---

## Statement

**PROVED** (tree argument in §4). On a finite rooted forest of common leaf depth let $v_\xi=M_\xi u_\xi$ in real Euclidean space, $M_\xi\ge0$, $\|u_\xi\|=1$, with each parent vector the sum of its children. Write $A,B$ for total root and leaf norms. Mark roots, then on each path mark each first subsequent node at distance $>\epsilon>0$ in direction from the last mark. Then
$$
 \sum_{\rm marked} M_\xi\le A+2(B-A)/\epsilon^2.
$$
There is a positive measure of mass $B$ on full paths with a birth level, giving mass exactly $M_\xi$ to paths already born at node $\xi$ and passing through it.

## Why it works

**CHECKED** Stop below each mark at the next marks or at leaves. For that frontier $F$, take the inner product with $u_\xi$ to get
$\sum_F M_\eta-M_\xi=\tfrac12\sum_F M_\eta\|u_\eta-u_\xi\|^2$. Sum once over nonterminal marks. Intermediate marked norms cancel. At each branching distribute old mass proportionally to child norms and create the shortfall in each child carrying the full prefix. Zero child total forces zero parent mass. This realizes the marked sum as an integral of counts after birth.

## Limits

**ARGUED** Arbitrary unit directions suffice at zeros, but additive transport into one common Hilbert space matters. The estimate counts turns, not long intervals with no turn. I did not check the spatial comparison of the randomized labels.

## Tried on

- **ARGUED** Yang–Mills (2026-12-22), worth testing with vector-valued boundary conditional means times cell probabilities. Test whether a long interval with no turn is itself controlled. An exactly persistent vector has zero deficit and hence refutes a decay conclusion based only on the count.
