---
name: Rigidity of an invariant subset by a proper homotopy
does: A closed invariant subset that can be deformed into a compact part must fill a cocompact Euclidean space.
use_when: A nonfree proper action preserves a definable closed set and its finite homotopy type is known.
kind: rigidity
field: Topology of covering spaces
status: proved
checked: CHECKED by Codex for the ordered composition, the common endpoint and degree obstruction.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Semialgebraic-universal-covers-of-normal-projective-varieties-September-24-2026/build/sections/compact.tex#L294-L365 (§7, closed invariant subsets) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Semialgebraic-universal-covers-of-normal-projective-varieties-September-24-2026/build/sections/compact.tex#L514-L534 (§7, application to polarized fibres)
found: 2026-12-26
---

## Statement

**PROVED.** A countable discrete group acts properly and cocompactly by diffeomorphisms on a smooth manifold \(T\) homeomorphic to \(\mathbb R^b\). A nonempty closed invariant \(A\subset T\) of finite CW homotopy type equals \(T\). It suffices to have a continuous homotopy \(H\) in \(A\) from its identity to a map into a fixed compact subset of \(A\). Finite stabilizers are allowed.

## Why it works

**PROVED.** In a complete invariant Riemannian metric use cutoffs \(\lambda_\gamma\) about \(\gamma o\), equal to one on balls of radius \(R\) covering \(T\) and zero beyond \(R+1\). Properness and cocompactness give locally finite supports with uniformly bounded multiplicity. For each \(y\), starting at a fixed \(a_0\), compose in a single chosen order the maps
\[
 a\longmapsto\gamma H(\gamma^{-1}a,\lambda_\gamma(y)).
\]
The first full-time factor places the result a bounded distance from \(y\). Each remaining active factor maps a bounded-distance input to another uniformly bounded-distance output by compactness after translation. There are uniformly few. The result \(s:T\to A\) is continuous and proper.

**CHECKED.** A full-time \(H\) need not forget its input. For the homotopy, repeat the composition with a contraction of **\(T\)** to a single point, using times \(t\lambda_\gamma(y)\). Start once at \(y\), once at \(s(y)\). At \(t=1\) the two outputs coincide because one factor is constant. Both paths stay boundedly close to \(y\). Concatenating one with the reverse of the other gives a proper homotopy. On the one-point compactification the final map has degree one, impossible if it misses a point of \(T\). Dimension zero is immediate.

## Limits

**CITED.** The paper adapts a Kollár–Pardon argument. I did not verify the ambient proper action in the classification. The conclusion can fail for an invariant infinite discrete orbit without finite homotopy type. On a semialgebraic model the lemma makes each nonempty invariant semialgebraic class dense by applying it to its closure. Two such disjoint classes cannot coexist by cell decomposition.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No use seen. The finite lattice configuration manifold lacks the Euclidean proper-action setup and topological density gives no pressure bound.
- **ARGUED · Shafarevich problem (2026-12-26).** Test whether closures of variation loci on a contractible cover have finite homotopy type and the ambient space has the stated end topology. Untested.
