---
name: Closing a cycle of filtered extensions at a prefix
does: Turn cyclic compatibility of lifted flags with identified quotients into successive affine choices.
use_when: You can cut a filtered diagram where the chosen parallel subspace is an entire flag prefix.
kind: local-to-global
field: Character varieties
status: proved
checked: CHECKED by reader for the stabilizer, the direction of restriction and the closing step. The full list of seam replacements was not checked.
source: §4 filtered lifts https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Integral-points-on-character-varieties-of-curves-September-25-2026/paper.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Integral-points-on-character-varieties-of-curves-September-25-2026/build/sections/diagrams.tex#L218-L301 | §5 disk reduction https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Integral-points-on-character-varieties-of-curves-September-25-2026/paper.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Integral-points-on-character-varieties-of-curves-September-25-2026/build/sections/reduction.tex#L139-L205 | §5 closure https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Integral-points-on-character-varieties-of-curves-September-25-2026/paper.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Integral-points-on-character-varieties-of-curves-September-25-2026/build/sections/reduction.tex#L376-L417
found: 2026-12-26
---

## Statement

PROVED · Over complex vector spaces, or finite free modules over a number ring with all indicated graded modules free and splittings available, fix flags \(0=U_0\subseteq\cdots\subseteq U_m=U\), similarly \(Q_i\), and exact sequences \(0\to U_i/U_{i-1}\to W_i\to Q_i/Q_{i-1}\to0\). Lift to a flag in \(U\oplus Q\) with these intersections and projections and with compatible **specified isomorphisms** of its graded pieces to the \(W_i\). Its choices form a torsor under
\[
 H/K,\quad H=\operatorname{Hom}(Q,U),\qquad K=\{h:h(Q_i)\subset U_{i-1}\ \forall i\}.
\]
When a quotient has a given internal filtration or splitting, retaining just the induced fine flag and identified fine pieces gives a surjection of lift spaces, with affine fiber \(K_{\rm fine}/K_{\rm coarse}\) in compatible split coordinates.

For a cyclic list of such intervals with fixed lower data, assume each vertex supplies compatible coarse data restricting to either adjacent interval in this sense. Transport identifies lifts along each interval. If one interval has \(Q_k=0,\ U_k=U\), the lifts around the cycle are obtained by a tower of affine choices with no final equation.

## Why it works

CHECKED · Split all graded pieces. Two splittings lifting the same projections differ by \((u,q)\mapsto(u+hq,q)\). Preserving the flag alone gives \(hQ_i\subset U_i\). Fixing each identification strengthens this to \(U_{i-1}\). Forgetting the coarse identification enlarges the stabilizer even though the flag gets longer. At the prefix all \(h\) qualify, since at each index the input is zero or the target all of \(U\). Start there, lift one incoming side to a vertex, read off the outgoing side and continue. A return to a singleton is automatic.

PROVED · On a punctured disk with identical scalar monodromies on both summands the prefix extends throughout the disk and \(H\) has trivial transport. Choosing the ranks at the start forces uniqueness for every lower solution.

## Limits

CHECKED · Surjectivity to each neighbor separately says nothing about a prescribed pair. Without the singleton, even the relation \(x\mapsto x+1\) on a line has surjective projections and cannot close once. Arbitrary lattice intersections need not give the required free pieces.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, failed for unrestricted transport. Two fundamental SU(2) holonomies with distinct eigenlines and no common line prevent a rank-one parallel prefix. Even an affine parameter count supplies no Wilson weight.
- Integral density on higher-dimensional representation varieties (2026-12-26) · ARGUED, untested. Look for decompositions whose independent cycles all meet such a forced lift.
