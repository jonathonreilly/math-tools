---
name: Signed cell decomposition of an alternating cycle
does: Express a whole-cycle change by quadrilateral flips and explicit mixed differences without a legal transition path.
use_when: Long intermediate moves are costly but their effect in two contexts can be compared by a replica swap.
kind: algebraic
field: Combinatorial probability
status: proved
checked: CHECKED by Codex by telescoping both orientations and counting the internal diagonals
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Fully-Polynomial-Randomized-Approximation-Scheme-for-Perfect-Matchings-in-General-Graphs-September-23-2026/main.pdf §6, exact cycle identity and control of context errors, §5 for existence of adapted cells
found: 2026-12-22
---

## Statement

PROVED · Let two perfect matchings $O_0,O_1$ agree off one simple alternating cycle of even length at least four. Quadrangulate its polygon by noncrossing available chords, using one fixed edge choice per diagonal and the actual edges on the boundary. For a cell each side represents the odd original boundary arc $J$ between its corners containing no other corner of that cell. Let $T_J$ pair consecutive vertices along the arc starting with the first edge, and $C_J$ pair just the interior consecutively and add the chord. In each orientation $\epsilon$, exactly two opposite arcs are through, meaning $T_J\subset O_\epsilon$. Order these as $Y,X$. Use a superscript to indicate replacement $T\to C$ on the indicated arcs. Put
$$
 A_\epsilon=O_\epsilon^{YX},\qquad
 E_\epsilon=f(O_\epsilon^Y)-f(A_\epsilon)-f(O_\epsilon)+f(O_\epsilon^X).
$$
For every real matching function $f$,
$$
 f(O_0)-f(O_1)=\sum_{\rm cells}
 [f(A_0)-f(A_1)+E_0-E_1].
$$

## Why it works

CHECKED · For each cell add back the signed single-arc gains in the two original contexts. This restores the whole difference. A boundary gain vanishes. The two complementary arcs of an interior diagonal convert their respective original matchings into the **same** matching. Their signed gains therefore contribute one whole difference. Subtract one per diagonal from one per cell, leaving one copy.

PROVED · A mixed term compares two derivatives in the $X$ direction. Subtract the same mean derivative of a second matching conditioned to contain $C_X$. If demand mass in each context $A$ is at most $K\pi(A)\Pr(C_X\subset B)$, Jensen cancels this possibly tiny probability. Squared errors summed against demand are bounded by $4K$ times the product-law sum of squared cross-derivative differences on compatible pairs. These are cycle-swap differences for additive observables.

## Limits

CHECKED · Arbitrary nonlinear $f$ can have nonzero mixed terms. Existence of a quadrangulation with comparable activities and the demand estimate are separate. I did not verify all preimage counts in §6.

## Tried on

- Yang–Mills (2026-12-22), ARGUED · Open for a cut deformation. Test whether complementary repairs of a replica seam leave the same boundary state including its ordered holonomy. CHECKED · For quaternion units $A=i,B=j$, close with $C=(AB)^{-1}$. Then $ABC=1$ and $BAC=-1$. The traces distinguish these, whereas the two-factor traces alone agree. This kills a repair argument that silently reorders the first two factors. ARGUED · Keep the resulting mixed term and test its conditional square before any area sum. A uniform load estimate is missing.
