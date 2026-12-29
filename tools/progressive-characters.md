---
name: Two-sided Novikov realization by successive quotient characters
does: Realizes a finite family of rational identities in both completions of a single character after finite-index restriction.
use_when: A quotient filtration separates all differences except those inside its kernel and a second map can preserve finite kernel supports.
kind: algebraic
field: Group theory and topology
status: proved
checked: Codex checked the depth invariant, block inverse signs and telescoping coset offsets in recombination.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Virtual-compact-specialness-of-hyperbolic-one-relator-groups-September-25-2026/paper.pdf §3.4, controlled linearization, finite inverse descent and progressive characters
found: 2026-12-28
---

## Statement

**PROVED.** Let $J$ be finitely generated with compatible subgroup division closures $D(U)$ over $\mathbb Q$, independent distinct subgroup cosets and spanning representatives at finite index. For every real character $\chi$ on a finitely generated subgroup $U$ assume $D(U)$ is the Ore quotient of the crossed product $D(\ker\chi)*(U/\ker\chi)$. Suppose $K\lhd J$, $J/K$ virtually RFRS, and the following selective property holds. For every finite-index preimage $J'\le J$ from $J/K$ and finite $T\subset K$ there is a further such preimage $H\lhd J'$ and a map from $H$ to a virtually RFRS group injective on some subgroup of $K$ containing $T$. RFRS means a descending finite-index normal chain with trivial intersection in which each successor contains the kernel of the preceding subgroup's map to its rational abelianization.

For any finite family of defined rational expressions over $\mathbb QJ$, restriction of right multiplication to coset matrices on a common finite-index $F\le J$ gives entries realizable in **both** ordinary Novikov rings for a single real character $\psi$ of $F$. In sign $\pm$, the group series have finitely many terms with $\pm\psi(g)<b$ for every $b$. Values agree with the rational matrices inside the respective skew-series fields. Thus a finite free chain contraction over $D(J)$ descends to both rings. Nonzero ordinary degree-zero homology in the acyclic-over-field case forces $\psi\ne0$.

## Why it works

**PROVED.** Linearize expressions as $pA^{-1}q$ without introducing foreign inverse operands. Start with a unit upper triangular matrix with upper entry $-f$ for a polynomial $f$, take block sums, use off-diagonal block $-qr$ to multiply by $rB^{-1}s$, and border $A$ by a zero corner and $p,q$ to invert. The new inverse has corner $-(pA^{-1}q)^{-1}$ and the rest uses only that inverse and $A^{-1}$.

Pull back a normal RFRS chain of the first quotient. Use a real character faithful on the torsion-free abelianized quotient at each step. Expand both signs and keep only enough terms of matrix inverses to leave positive-height errors on both sides. This creates finitely many scalar problems in the character kernel field. Restriction to the next subgroup only conjugates these coefficients, since it contains that kernel.

**CHECKED.** Count nested inversions relative to $D(K)$. A coefficient of an inverse can retain maximal depth only through the inverse of its leading coefficient. At the bottom of a longest chain the new denominator is a slice of an old polynomial, up to common right transport and conjugation. Differences $gh^{-1}$ of its degrees modulo $K$ therefore come from one finite list up to conjugacy. Normality and trivial intersection in the quotient eventually eliminate them all. A monomial then costs no inverse depth. Rebuild the list after **each** drop.

**PROVED.** Once only $D(K)$ entries remain, preserve a subgroup containing the finite supports of their rational expressions. Take the product of conjugate maps over a transversal so that each conjugated support group embeds in its own coordinate. On restriction, use right orbits of each support group to express entries inside intersections with the new subgroup up to conjugation and monomial shifts. Restart the depth argument there with ordinary coefficients. It now terminates in group polynomials.

**CHECKED.** Recombine backwards. For a homogeneous entry of height $u$ going from $t_j$ to $t_k$, its old height is $u+\chi(t_j)-\chi(t_k)$. Factoring off a monomial leaves the old kernel subgroup. Expanding inside that subgroup preserves its support by uniqueness of rational series and coset independence. Subtract the row-minus-column offsets. Finitely many strictly positive adjusted error heights stay positive for both signs after replacing $\chi$ by $\chi+\epsilon\psi$ for sufficiently small common $\epsilon>0$, since each secondary series is bounded below in its chosen direction. Offsets telescope along products, so both geometric corrections converge.

## Limits

The signs use different expansions. Preserving just the finite set as distinct elements is weaker than embedding its support subgroup. Normality matters for excluding every conjugate. No effective index or common character for an infinite list follows. The geometric construction of the selective quotients was not independently verified.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28), no direct use.** Formal convergence by positive height need not give absolute summability at physical weights. The series for $(1-2t)^{-1}$ already fails at $t=1$.
- **PROVED · Virtual fibering (2026-12-28), worked.** Apply to entries of a contraction and all inverse operands. Two-sided degree-one control yields a character with finitely generated kernel after rational perturbation under the paper's additional topological hypotheses.
