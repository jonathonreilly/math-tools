---
name: Rigidifying a family by marking one generic point
does: Recover later generic lifts over an admissible field using just the first lift and the base parameters.
use_when: One needs a common rational description of independent points with general-type fibres.
kind: logic
field: Model theory and birational geometry
status: proved
checked: CHECKED here, coprime cover, stabilizer and final field intersection by hand. Moduli input CITED.
source: https://arxiv.org/pdf/2612.31953v1 §5 pp. 18–19, Lemmas 5.9–5.10
found: 2026-12-22
---

## Statement

PROVED using CITED pointed birational moduli and finiteness of birational automorphisms. Work in an algebraically closed overfield of characteristic zero with sufficient transcendence degree. Let $(b,z)$ be generic over $H$ on a positive-dimensional geometrically integral variety $V$. The Zariski locus of $z$ over $H(b)$ must be of general type, allowing dimension zero. For every sufficiently large $m$ suppose $A,H\subseteq D$ are subfields and $D/A$ is admissible. This means every finite tuple in $D$ has a geometrically integral locus over $A$ with no dominant rational image of positive dimension and general type after algebraic closure. If $(b_i,z_i)$, $1\le i\le m$, are independent generics of $V$ over $H$ in $D$ and all $b_i$ belong to $A$, then
\[
 z_m\in AH(z_1)
\]
where $AH$ denotes the compositum. Independence means genericity on the product.

## Why it works

Choose a transcendence basis $t$ from $b$, and $e$ the degree of the relative algebraic closure of $H(t)$ in $H(V)$. For a prime $l>\max(3,e)$ add $w_j^l=1-t_j^l$. CHECKED the product of Fermat curves has degree $l^{|t|}$ over the parameter space, coprime to $e$. Regularity over the relative closure preserves disjointness. This gives a cover with base of general type, hence total space of general type by the fibre theorem. For empty $t$ the cover is unnecessary.

Spread a smooth projective model out in a family over its defining parameters. For sufficiently many independent lifts, the source uses Abramovich's pointed moduli map to a general-type image. In one fibre two lifts of the same moduli point differ by a common birational automorphism. That finite group is defined over algebraic parameters. CHECKED an automorphism fixing the first generic point fixes the rational function field, so the remaining points are rationally determined. To see the moduli point over constants, enlarge $A$ to $A'$ by adjoining independent transcendental constants and taking algebraic closure, as in the proof on p. 19. The Fermat roots lie in $A'$, admissibility persists and forces the general-type moduli point into $A'$. Thus $z_m\in A'H(z_1)$. Linear disjointness of $D$ and $A'$ over $A$ gives $D\cap A'H(z_1)=AH(z_1)$ by extending a basis.

## Limits

No effective $m$ is supplied. I did not verify the pointed moduli theorem, spreading-out step or admissibility under that base change. The general-type condition means maximal Kodaira dimension on a smooth projective model of a geometric component. See also [descent of the obstruction](descend-locus.md).

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no use seen. Gauge stabilizers need not be finite and the conclusion is rational recovery of generic points.
- Stable field constructions (2026-12-22) — PROVED use to control a compositum in Proposition 5.11. For other excluded families first test finiteness of the common stabilizer after marking.
