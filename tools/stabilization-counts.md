---
name: Normalizing independent stabilizations by separate counts
does: Remove presentation factors over the original field while detecting ambiguities caused by a single total degree.
use_when: A standard move is a composite of smaller moves with unequal scalar factors.
kind: comparison
field: Four-manifold invariants
status: proved
checked: CHECKED by Codex for the block indexing, factor cancellation and the general integral-relation criterion
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/chaidez-cotler-cui-hopf-trisection.html §§3–5, CK 4.11 and CK 2.51–56, with https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/library/Canon/Trisection/Proofs/Move/Normalisation.lean#L35-L108
found: 2026-12-28
---

## Statement

PROVED normalization in the paper with CITED geometric and contraction inputs. CHECKED general form. Suppose a presentation \(D\) has value \(B(D)\) in a field and counters \(n(D)\in\mathbb Z^r\). Neutral moves preserve both. Move \(i\) adds \(e_i\) and multiplies \(B\) by a fixed \(a_i\ne0\). The reverse move inverts both operations. Then
\[
  B(D)\prod_{i=1}^r a_i^{-n_i(D)}
\]
is invariant under all such moves, including comparison by a common stabilization. The value \(B(D)\) may vanish.

For a finite family of moves with increments \(v_i\in\mathbb Z^r\) instead, there exists a function \(N:\mathbb Z^r\to F^\times\) with \(N(n+v_i)=a_i^{-1}N(n)\) for **all** \(n,i\) exactly when
\[
 \sum m_i v_i=0,\quad m_i\in\mathbb Z
 \quad\Longrightarrow\quad\prod a_i^{m_i}=1 .
\]
This stronger test asks for a correction defined on the whole count lattice, even on counters not realized geometrically.

## Why it works

CHECKED. For standard basis increments one factor cancels on each edge. In general, transport from any chosen representative of each coset of \(\sum_i\mathbb Z v_i\) using inverse move factors. Different representations of a displacement differ by an integer relation. Conversely, transport around each relation must recover the initial nonzero value. Thus no extraction of roots is necessary. It suffices to test an integral generating set of relations.

In CK 4.11 the regular elements of a finite-dimensional semisimple Hopf triplet over \(\mathbb C\) define the bracket. Require the triplet compatibility, including Hopf doublets, and a nonzero standard stabilizing bracket. Number the three pair counts by \(c\bmod3\). The genus-one block with the curve of colour \(b\) crossing both others has bracket \(b_b\), with the other two curves disjoint. The [three-block product](https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/library/Canon/Trisection/Proofs/Move/BlockValue.lean#L73-L108) is the standard bracket, so no block vanishes. The cyclic offset matters. Use \(a_c=b_{c+2}\). One standard stabilization increases all counters by one. The single-block formula lets the comparison pass through unbalanced trisections. The paper uses stable uniqueness to pass to manifolds. I did not replay the handle-slide or stable uniqueness proofs.

## Limits

A composite factor alone does not determine the factors of the individual colours. For example, \(2,3,5\) and \(1,1,30\) agree on the combined move and disagree on a single increment. The [separate genus convention](https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/library/Canon/Trisection/Invariant.lean#L29-L46) takes \(\xi^3=\prod a_i\) and uses \(B\xi^{-g}\). It differs from the count correction by the multiplier \(\xi^{-g}\prod a_i^{n_i}\), which can vary with imbalance. On \(n_i=k\) the multiplier is \(\xi^{3k-g}\). One must specify the normalization when comparing numerical invariants.

## Tried on

- Yang–Mills (2026-12-28), CHECKED consistency test. For a rectangle \(L\), let \(D_i\) double side \(i\), \(R_i(L)=Z(D_iL)/Z(L)^2\). Any proposed scalar correction to the ratios must satisfy the same identity as the ratios,
\[
 R_i(L)^2R_j(D_iL)=R_j(L)^2R_i(D_jL).
\]
Both sides equal \(Z(D_jD_iL)/Z(L)^4\). Test one square of different doubling orders before iterating. Failure rules out the proposed global normalization. Passing supplies no smallness, since a constant positive ratio of any size also passes.
