---
name: Excluding K3 fields by a pencil on a marked cover
does: Turns a bound on cover degree and visible branch points into an explicit upper bound on the primitive degree of a Picard-rank-one K3 model.
use_when: One birational description produces a large polarization while a competing description exposes a low-complexity pencil.
kind: rigidity
field: Birational geometry
status: proved
checked: Codex checked the blowup basis, componentwise Hurwitz inequality, cover degrees and first-change logic by hand. Uniform boundedness of the marked Sarkisov diagrams was not verified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Irrational-cubic-fourfolds-with-geometric-K3-categories-September-24-2026/Irrational-cubic-fourfolds-with-geometric-K3-categories-September-24-2026.pdf §4.1, K3 pencils and bounded covers, §§6.1–6.4, residue diagrams and uniqueness
found: 2026-12-26
---

## Statement

**PROVED** componentwise test. Work over $\mathbb C$. Let a surface field $E$ admit a smooth projective K3 model $S$ with $\operatorname{Pic} S=\mathbb Z L$, $L$ ample and $L^2=d$. For every dominant rational map from this model to a smooth projective curve, each normalized geometric general fibre has genus $g$ satisfying
\[
 2g-2\ge\sqrt d.
\]
Suppose also that $E$ is a degree $\le N$ extension of a smooth projective surface field whose model has a pencil with smooth integral general member of genus at most $h$. Suppose the normalization in $E$ is étale off a closed set meeting this member in at most $b$ points. Then
\[
 \sqrt d\le \max_{1\le n\le N}\{n(2h-2)+b(n-1)\}.
\]
An upper bound below zero is an immediate contradiction. The same bound works if one has the finite covers of curves directly over a geometric generic point of a base curve, provided their components are the geometric generic fibre components of the surface field in question.

## Why it works

Resolve the map and take Stein factorization. The connected base is rational since a K3 and its blowups have no holomorphic one-forms. On the resolution the general connected fibre has class $\pi^*(mL)-\sum a_i E_i^*$, $m\ge1$, in the **total transform** basis. Here $a_i\ge0$ are successive base multiplicities and $E_i^*\cdot E_j^*=-\delta_{ij}$. Self-intersection zero gives $\sum a_i^2=m^2d$. Adjunction with $K=\sum E_i^*$ gives $2g-2=\sum a_i\ge m\sqrt d$. On the other model pull back the pencil and normalize a component. Its degree $n\le N$ and ramification contribution at each bad point is at most $n-1$. Apply **CITED** Riemann–Hurwitz. Stein factorization is essential if the pullback disconnects.

**PROVED** application. For a genus-zero curve over a surface field $k$ and a two-torsion Brauer class of its function field, form the reduced residue support $\Delta$ **before** extending constants. When $\deg_k\Delta=r\le7$, support, residue double cover, and (if $r=3$) the scheme of choices of one lift per geometric point have degrees $r,2r,8$, so $N=14$ suffices for all field factors. On a smooth resolved total model mark all visible ramification and resolution divisors with simple normal crossings. Off other marks, the secondary residue at a divisor on a ramified component vanishes by **CITED** $\partial^2=0$. Its defining square class has even valuation there. Purity makes the double cover étale on this open. Remove nonfinite and branch loci, intersections of horizontal and other marks, and singular bad loci on the base. A bounded family of these marked diagrams bounds $h,b$.

To force uniqueness of an embedded surface field, connect two presentations by a path preserving the ambient field and Brauer class. Links over a surface identify its embedded field. At the first departure the common base has dimension at most one. If its marked diagram satisfies the uniform bounds above, no factor detected by the large-$d$ K3 test can occur at this last unchanged presentation. A nonzero count at the starting presentation therefore excludes a departure, even toward one with count zero.

## Limits

Degree alone does not bound ramification. An unmarked family need not control $b$. Recomputing residues after extending the ground field can destroy the very cover being tested. The first-change argument depends on availability of a path with **uniformly bounded maps and marks**, a substantial additional part of the paper.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, no direct use.** A jump between effective descriptions would need a conserved field and a quantitative invariant at the first change. No such invariant for the Wilson transfer spectrum is supplied.
- Rationality of special cubic fourfolds (2026-12-26) — **ARGUED, open.** Try an effective degree cutoff from the marked families. A branch locus meeting the pencil in unboundedly many points kills this bound, even for double covers.

