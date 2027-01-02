---
name: Suspending an automorphism through a vanishing multiplier
does: Construct a compact complex threefold whose meromorphic field is the invariant field of a surface automorphism.
use_when: A fiber multiplier vanishes on a moving curve so the usual quotient would collapse a whole fiber.
kind: construction
field: Complex geometry
status: proved
checked: Codex checked the overlap bounds, divisor signs and infinite-orbit obstruction. The cited finite generation theorem was not replayed.
source: https://arxiv.org/pdf/2612.35660v1 §2 Propositions 2.1–2.2, §3 Theorem 3.2 and Corollary 3.3
found: 2026-12-26
---

## Statement

PROVED. Let $G$ be a holomorphic automorphism of a connected compact complex surface $S$, $M$ a holomorphic line bundle and $\phi:G^*M\to M$ a holomorphic map vanishing simply on a nonempty smooth irreducible curve $C$ and nowhere else. Choose a Hermitian metric and $u>0$ with $u\sup|\phi|<1/4$. In $M\oplus(G^*M)^\vee$ form $W$ by $x\otimes y=u\phi(p)$. In successive integer-indexed copies glue $y\ne0$ forward to $x'\ne0$ by
$$p'=G(p),\quad y(x')=1,\quad y'=u\,y\circ\phi(G(p)).$$
Divide by shifting copy indices. The result $V$ is a connected compact complex threefold, with a $\mathbb C^*$ action $(x,y)\mapsto(tx,t^{-1}y)$ fixing the nodal curve. Its meromorphic field equals $\mathcal M(S)^G$. If the orbit of $C$ is infinite, then $a(V)=0$. Positive self-intersection suffices for an infinite orbit.

## Why it works

CHECKED. Near $C$ the equation is $xy=z_1$ in a base chart, so the total space is smooth. In a forward step $|x'|=1/|y|$, $|y'|\le|y|/4$, with roles reversed backward. The closed unit bidisc parts cover the chain and doubled open ones cannot meet two copies away. On neighbors $y(x')=1$ gives a closed graph. This proves separation and properness of the shift, and one compact block suffices.

PROVED. Apply [fixed-point minors](fixed-point-minors.md). On $x\ne0$ each nonzero weight coefficient has form $b_m(p)x^m$ with $b_m$ a meromorphic section of $M^{-m}$. The seam gives $b_m(Gp)=b_m(p)(u\phi(p))^m$, hence $(G^*-1)\operatorname{div} b_m=mC$. Summing multiplicities kills the left side, so $m=0$. The remaining invariant functions descend both ways.

CHECKED. An invariant pole divisor $P$ has $P\cdot C=P\cdot(1-G^*)c_1(M)=0$. Infinite orbit prevents $C$ from being a component, so positivity forces disjointness. The function is constant along $C$ and after subtracting that value would vanish on infinitely many translates. For a finite orbit, sum its curves for $P$ to obtain $0\ge C^2$.

## Limits

ARGUED. A multiple zero may make the total space singular. The line bundle condition is stronger than mere equality of numerical classes. The map from one copy of $W$ is a local biholomorphism but need not be a covering.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no direct use. The proof kills a divisor by augmentation on a finite formal sum. Volume-dependent positive weights of Wilson configurations have no corresponding permutation invariance.
- Complex structures on the six-sphere (2026-12-26). PROVED as a building block in the source. The subsequent surgery and topology are separate. No independent verification of the final construction is claimed.
