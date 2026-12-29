---
name: Recovering Gram entries from a truncated spectrum
does: Use a residual length list to certify saturation and reduce an unknown inner product to a finite set plus one interval.
use_when: Competing real lattices have the same short lengths and unobserved lengths may vary continuously.
kind: rigidity
field: Euclidean lattices
status: proved
checked: CHECKED by Codex by a variance calculation and both endpoint cases
source: https://doi.org/10.5281/zenodo.25656250 eighty-one-1.0.0.pdf §§4–5 pp. 4–5, Lemma 2 and equation (1)
found: 2026-12-26
---

## Statement

PROVED. Let L be Euclidean and suppose the full multiset of squared lengths of nonzero opposite pairs strictly below H is given. Subtract the pairs of M=Σ Z v_i⊂L with independent generators and Gram matrix G. Let q be the least residual length, or H if none. If tr G<4q, M=L∩span M.

When q<H choose v outside M of squared length q. To constrain t_j=2⟨v_j,v⟩, take any finite nonempty set of old vectors x=Σ x_i v_i with x_j=1, later coordinates zero and other participating t_i known. Put C,D equal to the minima over that set of q+‖x‖² plus and minus Σ_{i<j} x_i t_i respectively. If S is the residual list then
\[
t_j\in(S-C)\ \cup\ (D-S)\ \cup\ [H-C,D-H].
\]
An inverted interval is empty.

## Why it works

CHECKED. Independently round real coordinates of a point of L∩span M to adjacent integers preserving means. Cross terms disappear and mean squared error is ≤tr G/4. Some residual vector has squared length <q and hence belongs to M, proving saturation. For the second test both v±x remain outside M. Their separate minima are C+t_j and D−t_j. Either one is heard or both are at least H.

## Limits

Necessary branching tests only. Respect multiplicities, check positive definiteness, enumerate the new subgroup and subtract again. The strict inequality matters at the cutoff. I did not verify the 81-entry classification.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. No use seen without a lattice law for the interacting energy levels.
- Inverse spectral rigidity of flat tori, ARGUED. A surviving interval identifies which next length could split a continuous ambiguity. Reject a branch if even one length is overspent.
