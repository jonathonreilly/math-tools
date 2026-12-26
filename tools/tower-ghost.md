---
name: Dual detection of ghosts obstructs finite generation
does: Exclude every finite tower and retract by a dual vanishing test on maps out of a torsion object.
use_when: Completion makes the proposed object perfect but maps defined globally satisfy a stronger constraint.
kind: counterexample
field: Chromatic homotopy theory and derived categories
status: proved
checked: CHECKED here by tracing both maps through the fibre triangle and the final retract
source: [Family 319, §6, finite-tower criterion and dual detection](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Counterexamples-to-the-Hahn-Wilson-conjecture-at-height-two-September-26-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED. Let $\mathcal C$ be idempotent-complete triangulated, $T,U\in\mathcal C$, and $\Psi:\mathcal C\to\operatorname{Perf}(B)$ exact with $\Psi T\simeq B$. Use right differential graded modules, $B=S[t^{\pm1}]$ with zero differential and $t$ central of positive even degree. Assume $S$ is a domain with all left and right ideals principal. Write $M^*=R\operatorname{Hom}_B(M,B)$. Suppose $H(\Psi U)$ is right $S$-torsion in every degree and nonzero in at least one. Torsion means that every element is killed on the right by some nonzero scalar. If for every $P$ in the thick closure of $T$ and every $g:U\to P$ in $\mathcal C$,
\[
 H(\Psi g)=0\ \Longrightarrow\ H((\Psi g)^*)=0 ,
\]
then $U$ is outside that thick closure (finite sums, shifts, triangles and retracts).

## Why it works

A candidate retract embeds in a tower with layers $F\to P_1\to P_2$, each $F$ a finite sum of shifts of $T$ and final tail zero. Concatenation uses octahedra. Retracts can be postponed by extending maps by zero on complements. PROVED ring input in §6.1 — every perfect image splits into free shifts and a torsion-homology part by length-one projective resolutions periodized in the finitely many residue degrees.

CHECKED. Proceed backward for the composites from $U$. In the image category split the next tail into $V\oplus L$ with $V$ free, $H(L)$ torsion. Dual vanishing kills the projections to free shifts **as maps**, since these represent classes of the dual. Lift the preceding composite to the fibre of $P_1\to V$ (now using image objects). This fibre is an extension of $L$ by $F$. Its $H(F)$ injects since the connecting homomorphism is torsion to free. Ordinary vanishing on $L$ puts the lifted homology image inside this free submodule. Torsion kills it. Apply the assumed implication to the original preceding composite and continue. A split injection cannot vanish on nonzero homology.

## Limits

The implication is only required for global maps. Torsion alone is insufficient, as the cone of multiplication by two over the integers demonstrates. I did not reprove microlocal flatness or the joint-kernel bound used to obtain this implication for the paper's object.

## Tried on

- Yang–Mills mass gap (2026-12-22) — ARGUED, no direct use seen. A finite diagram of Wilson blocking maps has no supplied exact functor or torsion detector of this kind.
- Generating hypothesis in stable homotopy (2026-12-22) — ARGUED analogy. Check first for a comparison retaining dual information. The periodized principal-domain hypothesis is a serious restriction.
