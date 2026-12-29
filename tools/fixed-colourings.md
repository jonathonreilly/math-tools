---
name: Reading a Jones modulus from fixed braid colourings
does: Compute a special squared modulus and a knot group representation count by one finite-field nullity.
use_when: A braid closure has a distinguished root evaluation and a redundant constant-colour mode.
kind: counting
field: Knot invariants
status: proved
checked: CHECKED by Codex. Reconstructed the colour update, constant-mode quotient and dihedral count. Tested the identity braid and the trefoil.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/jones-special-values.html — §3, HW 3.11 and 3.16, §5, HW 2.6 and 2.12, §7
found: 2026-12-28
---

## Statement

PROVED with CITED trace evaluation. Take an oriented link $L$ presented by the oriented closure of a braid on $m\ge1$ strands. Propagate Fox colours over $\mathbb F_3$ from top to bottom. For a crossing where the left strand goes over the right use
$$(x,y)\mapsto(2x-y,x),$$
and for its inverse use $(x,y)\mapsto(y,2y-x)$. Leave other coordinates fixed. Let $R$ be the resulting operator, $h=\dim\ker(R-I)$. With Jones normalization $V_{\rm unknot}=1$ and square-root variable $T=t^{1/2}$,
$$|V_L(T=e^{\pi i/6})|^2=3^{h-1},\qquad
\dim_{\mathbb F_3} H_1(\Sigma_2(L);\mathbb F_3)=h-1,$$
where $\Sigma_2$ is the double branched cover. If $L$ is a knot, the number of homomorphisms of its complement group into $S_3$ is $3^h+3$, counting actual maps.

## Why it works

CHECKED. The two updates are inverse and the under-colours sum to twice the over-colour. Closing identifies colourings with fixed points. Subtract the first colour from all coordinates to split off the constant line. This is precisely the extra first-generator relation in the CITED colouring presentation for the cover. HW 2.12 supplies the conversion of three times the squared modulus to the unsplit count.

For any odd prime $p$ the same colouring rule counts maps with meridians reflections into the dihedral group of order $2p$. Conjugation of $z\mapsto 2y-z$ by $z\mapsto 2x-z$ gives the reflection indexed by $2x-y$. Knot meridians are conjugate. The remaining maps have all meridians rotations, hence one common rotation, giving $p$ extra maps. Use $p=3$ for $S_3$.

## Limits

Identity on $m$ strands gives squared modulus $3^{m-1}$ as for the unlink. For the two-strand trefoil the crossing is $I+N$, $N^2=0$ and $(I+N)^3=I$ modulo three. Thus $h=2$, giving modulus squared $3$ and twelve maps. I did not verify the general bracket trace or cover presentation. The modulus loses phase, and the knot-only count need not hold for links.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. No direct gap use. A discrete colouring nullity avoids a sign sum at a special root but does not control the Wilson integral on a continuum of couplings.
- Jones unknot detection (2026-12-28) · CHECKED obstruction. A counterexample must have only constant Fox three-colourings. Absence of extra colourings is insufficient.
