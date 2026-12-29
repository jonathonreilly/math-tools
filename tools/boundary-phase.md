---
name: Turning a filling-dependent phase into a line with gluing
does: An integral curvature defect makes exponentiated changes of filling consistent and permits contraction across a cut.
use_when: A bulk action depends on a choice of boundary representative and this dependence has unit modulus.
kind: construction
field: Classical Chern–Simons theory
status: proved
checked: Codex checked the chain model, signs under gluing and the stabilizer obstruction
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/freed-classical-chern-simons.html §§4–8, ER 4.12–14, ER 4.17 and ER 3.30
found: 2026-12-28
---

## Statement

CHECKED (fixed-map chain version). Let $Y$ be a closed oriented smooth surface and $f:Y\to B$ smooth. Let $h$ be a real smooth singular 3-cochain on $B$ with $h(\partial C)=\int_C\omega-c(C)$, where $\omega$ is a 4-form and $c$ integral. Define $L_f$ by functions of smooth integral fundamental cycles $y$ of $Y$ with rule
$$s(y+\partial b)=e^{2\pi i h(f_* b)}s(y).$$
Then evaluation at any $y$ identifies $L_f$ isometrically with $\mathbb C$ for the norm $|s(y)|$. If $f$ extends over a compact oriented three-manifold $X$ with boundary $Y$ as $F$, then $e^{2\pi i h(F_*x)}$ for relative fundamental chains with boundary $y$ gives a unit vector. Opposite orientations give dual lines via $s(y)t(-y)$. On gluing matching extensions, contract the two lines belonging to the cut.

## Why it works

CHECKED. Two choices of $b$ differ by a 3-cycle in $Y$, hence bound. Pullback of $\omega$ vanishes, so the ratio is one. Phases compose by addition. Fix a value on one cycle and transport it to all others. On $X$ the difference of two relative fundamental representatives with the same boundary bounds up to a boundary-supported cycle, which itself bounds in $Y$. A changed boundary is accounted for by adding $b$. Matched representatives add under gluing with opposite cut boundaries.

PROVED. The paper also varies classifying maps, composing cylinder phases and chain phases. Checking an action value at one compatible choice then suffices.

## Limits

A loop in the extra choices must have trivial phase. An automorphism fixing a field but acting on its line by $\zeta\ne1$ forces every invariant vector there to be zero. I did not verify existence of universal connection data or smooth quotient descent.

## Tried on

- Yang–Mills mass gap (2026-12-28) · ARGUED. No direct use for the untwisted Wilson pressure. A unit phase cancels on dual gluing and gives no strict contraction. Test for a nontrivial stabilizer action before identifying any proposed boundary lines.
