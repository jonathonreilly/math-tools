---
name: Preserving flip components by filling at an auxiliary ray
does: Embed tetrahedralizations into a larger fan graph without permitting paths that merge disconnected components.
use_when: Extra moves alter a distinguished boundary but admit a monotone orientation and local resolutions.
kind: local-to-global
field: Toric geometry
status: proved
checked: Codex checked the overlapping diamond's last circuit and the induction on equivalence classes.
source: https://arxiv.org/pdf/2612.36123v1 pp. 9–12, Theorem 1.3, §5
found: 2026-12-28
---

## Statement

PROVED · For a convex three-polytope with vertex set $A$ and no four coplanar vertices, the graph of vertex-only tetrahedralizations with geometric flips embeds as an induced subgraph in the graph of complete simplicial four-dimensional fans on $|A|+1$ fixed rational rays. Edges of the latter are elementary small toric modifications in either direction fixing the dense torus (here a two-cone to three-cone exchange on a five-ray circuit). The inclusion gives a bijection of connected components.

Use a rational perturbation preserving signs of all affine four-point determinants, then a generic rational interior origin avoiding the planes through triples. Take $r_a=(a,1)$ and $p=(0,-1)$. Cone over the tetrahedra and complete using $p$ and each boundary triangle.

## Why it works

CITED · Invariance of the flip graph under the oriented-matroid-preserving perturbation and toric wall criteria. Orient a move involving $p$ to replace $pabc,pabd$ by $pacd,pbcd,abcd$, writing a list of letters for their spanned cone. The part avoiding $p$ grows strictly. At termination the piecewise linear height one on $p$, zero elsewhere, is convex, so its zero set fills the cone over the polytope.

CHECKED · Ordinary moves leave the $p$-star fixed and commute with fillings. For a shared cone write relations $w=\lambda c+\mu d-\alpha a-b-sp$ and $w'=\lambda'a+\mu'e-\alpha'c-b-s'p$ equal to zero with positive coefficients. The two orders can proceed by eliminating $a$ or $c$. After swapping labels take $s>s'$ (equality violates independence). The difference gives a third filling on one path. Now $sw'-s'w$ has positive side $a,e$ and negative side $b,c,d$, so the outcomes differ by one ordinary move. Disjoint fillings commute. Quotient by ordinary paths first. Induction on remaining length then gives one terminal class per component, without requiring a unique terminal fan.

## Limits

This proves no connectivity by itself. Coplanarity changes the circuit types. I did not independently establish the toric contraction or nef criteria.

## Tried on

- ARGUED · Yang–Mills (2026-12-28) — No useful monotone orientation seen for Wilson blocking.
- ARGUED · Connectivity of the flip graph for convex three-polytopes in general position (2026-12-28) — projectivization for these four-dimensional ray sets would suffice by Proposition 2.3. Open in the source.
