---
name: Ordered minorants of point distances
does: Produces a monotone field on each of two arcs that keeps a prescribed pair at full distance.
use_when: A Lipschitz distance function has too many changes of direction along a planar order.
kind: construction
field: Metric geometry
status: proved
checked: Codex checked the sublevel argument and the two positions of the target relative to a switch by hand. The later quantitative separation estimates were not independently verified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Planar-Graph-Metrics-Embed-into-L1-with-Constant-Distortion-September-23-2026/paper.pdf §7.1, ordered support of a point distance, with §2, connected distance sublevels
found: 2026-12-26
---

## Statement

**PROVED.** Take a closed height interval $I$ on finitely many cyclically ordered columns. Distance $d_I$ uses vertical length and free switches at equal height inside $I$. No two linked column pairs have four alternating endpoints. For $k,w$ at finite distance $D=d_I(k,w)$, choose representative columns $a,b$. There is a field $0\le L\le\min(D,d_I(k,\cdot))$ with $L(k)=0,L(w)=D$, 1-Lipschitz for $d_I$. For distinct columns, at each height it increases weakly along **both** arcs from $a$ to $b$. In the same-column case use the height-only field $\min(D,|H-h(k)|)$.

## Why it works

Let $f_i(H)=\min(D,d_I(k,(i,H)))$, capping infinity by $D$. Cut the circle at $a$. On either side of $b$ put
\[
 L_i(H)=\min_{z\text{ between } i\text{ and } b\text{ inclusive}}f_z(H),\qquad L_a=f_a .
\]
At fixed $H$, each nonempty strict sublevel below or at the cap connects to $a$ in the column graph. Follow a path shorter than the threshold. From any visited column one can finish vertically at $H$ for no greater cost. In particular $f_a$ is minimal.

At a switch from $p$ to $q$ away from $a$ the two values of $f$ agree, say at $c$. No column strictly between them on the cut line has $f<c$. Otherwise the sublevel would connect to $a$ while avoiding both endpoints and crossing their chord. If $b$ lies between the endpoints, both minima equal $c$. Otherwise the extra indices in the longer minimum cannot lower the shorter one. A switch incident to $a$ already realizes the global minimum. Thus $L$ respects every switch. Taking fixed minima preserves vertical Lipschitz bounds, and $L_b=f_b$ preserves the target distance.

## Limits

Use the intrinsic band metric throughout. The field is tailored to a pair. The paper still needs a second transverse measurement when traversals use opposite arcs.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, no direct use.** A cyclic order would have to survive every shortcut between boundary states. Two crossing identifications already invalidate the sublevel argument.

