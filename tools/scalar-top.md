---
name: Comparing complexes through a scalar endomorphism object
does: Reduce two realizations of a complex to the same scalar differential with separate graded multiplicities.
use_when: A comparison functor is missing but all terms split into shifts of a common object at an extremal weight.
kind: comparison
field: Categorical representation theory
status: proved
checked: Codex derived the split-complex version, including recovery of graded dimensions
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/foam-skew-howe-sl-n.html §§4, 7, EM 2.51, EM 8.48 and the proof annotation to EM 7.67 in §3
found: 2026-12-28
---

## Statement

CHECKED (a sufficient linear version). In a $k$-linear additive category with shifts $\langle d\rangle$, $k$ a field, assume $\operatorname{Hom}(P\langle d\rangle,P\langle e\rangle)$ for degree-preserving maps is zero for $d\ne e$ and $k\,1$ for $d=e$, with $P\ne0$. Let $C$ be a bounded complex of finite sums of these shifts with degree-zero differentials. For any additive linear functor $F$ to graded vector spaces preserving shifts, there exist scalar complexes $D_d$ independent of $F$ such that
$$H^i(F C)\cong\bigoplus_d H^i(D_d)\otimes F(P)\langle d\rangle.$$
Two realizations agreeing on $P$ up to shift therefore agree on homology up to that shift. If the images of $P$ are nonzero and finite dimensional in total, graded dimensions of the common scalar homology are recovered by dividing the Hilbert polynomial by that of the image of $P$.

## Why it works

CHECKED. Choose decompositions once in the source. Different shifts cannot interact. On a fixed shift each differential is a scalar matrix times the identity, and its next composite vanishes as a scalar matrix. Apply either functor and take homology over the field. Multiplication by a nonzero Laurent polynomial is injective over $\mathbb Z$.

PROVED. The article reduces its comparison to forward crossings and scalar endomorphisms on full labels, with a model for the other realization. The resulting comparison sums the two matrix-factorization parities and allows bidegree shifts.

## Limits

EM 8.48 is conditional on both inputs. The paper supplies them separately over $\mathbb C$ for $n\ge2$. I did not verify construction of the coloured models. Positive-degree morphisms between unequal shifts defeat the simple version here. Scalar endomorphisms of a generator alone do not imply splitting.

## Tried on

- Yang–Mills mass gap (2026-12-28) · ARGUED. No direct use. The invariant channel of four fundamental SU(2) legs already has two linearly independent couplings, via intermediate spin zero and one. Test for mixing of these copies before replacing an entire boundary block by a scalar.
