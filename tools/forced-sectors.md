---
name: Forcing a full induced representation by coordinate projections
does: Recover a full induced module by forcing a unique placement and separating its translates in disjoint word coordinates.
use_when: A local tensor factors on prescribed positions but the projection must commute with all permutations.
kind: local-to-global
field: Representation theory
status: proved
checked: Codex checked both uniqueness tests, the shuffle parity and the distinction between cyclic and full squares.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Cyclic-Polytabloid-Proof-of-Saxls-Conjecture-September-24-2026/paper.pdf §4 band quotient and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Universal-Tensor-Squares-for-Symmetric-Groups-September-24-2026/main.pdf §§4–5 triangle quotient and separation by sizes and sums
found: 2026-12-28
---

## Statement

**PROVED.** Work over \(\mathbb C\). On a finite set \(B\) of positions let a block of size \(l\) carry the unnormalized alternation of \(e_1,\ldots,e_l\) in its given order. Write \(v_R\) for the product on the blocks of \(R\). On the staircase \(B_m=\{(i,j):i,j\ge1,\ i+j\le m+1\}\), use rows \(R\) in increasing column order and columns \(C\) in increasing row order. Let \(W_m\) be the diagonal \(S_{B_m}\)-span of \(v_R\otimes v_C\). For \(s=1,2\), \(h=m-s\ge1,\ D=B_h,\ F=B_m\setminus D\), let \(U_F\) be the analogous cyclic span on nonempty row and column intersections with \(F\), using their own block lengths. Then
\[
 W_m\twoheadrightarrow
 \operatorname{Ind}_{S_D\times S_F}^{S_{B_m}}(W_h\boxtimes U_F).
\]

A second form applies to the full square of a Specht module realized by alternating the same columns in each factor, as in §5 of the second paper. Partition the columns into collections on disjoint position sets \(D_i\). Let \(Y_i\) be the local orbit span and \(W_i\) the projection of \(Y_i\otimes Y_i\) retaining all pair words with every output \(a+a'-1\) in \(I_i\), for integer letter indices starting at one. Require nonempty strictly ordered disjoint ranges \(I_1<\cdots<I_v\). Every type in \(\operatorname{Ind}_{\prod S_{D_i}}^{S_B}\boxtimes_i W_i\) occurs in the full square.

## Why it works

For the staircase kill mixed pairs with only one letter above \(s\). High positions then have row and column counts \(r_i=c_i=(h+1-i)_+\). For each prefix \(\sum_{i\le k} r_i=\sum_j\min(k,c_j)\). Every column saturates separately. Taking \(k=c_j\) forces that column's high positions to the top, so the high set is exactly \(D\). Each block splits into high and low alternations with sign \((-1)^{\#high\cdot\#low}\). The signs cancel between rows and columns, giving the required product generator.

For the full square require globally that range \(I_i\) has count \(|D_i|\) and sum \(\sum_{A\text{ column in }D_i}|A|^2\). The prescribed positions already have these totals because the layers can permute independently within each component. The lowest output range uniquely minimizes the sum at its count. Thus it must occupy \(D_1\). Peel it off and repeat. Now the image on the prescribed subspace is the product of local images.

**CHECKED.** In either case distinct cosets of the position stabilizer have disjoint word supports. The map \(g\otimes w\mapsto gw\) is therefore injective on the induced module as well as onto the translated span. The global projection is equivariant because it tests letters and totals, never a fixed placement.

## Limits

An arbitrary placement projection is not equivariant. Overlapping ranges can tie the minimal sum. The second version needs independent generation of the two layers. Applying it unchanged to a diagonal cyclic orbit is unwarranted. No coefficient size follows from presence of a type.

## Tried on

- **Kronecker positivity (2026-12-28), open beyond the stated families.** For another diagram compute every prefix slack. A second feasible high placement defeats the first proof. Inspect separated value ranges next.
- **Yang–Mills (2026-12-28), no direct use.** Forced charge placements in a spin expansion could isolate sectors, but their coset multiplicity can grow with volume. Compare two placements with the same boundary charges before assuming disjointness.
