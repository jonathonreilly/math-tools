---
name: Eliminating integral shear on plumbing chains
does: Reduce the action of orientation-preserving self-diffeomorphisms on spin-c labels to graph permutations and conjugation.
use_when: An invariant of a negative definite plumbing depends on a chosen spin-c label.
kind: rigidity
field: Three-manifold topology
status: proved
checked: I checked the integer shear argument and chain recurrence, not the cited classification theorems.
source: https://arxiv.org/pdf/2612.35845v1 Theorem 1.1, §§2–6, especially Lemmas 5.1–5.2 and Theorem 5.5
found: 2026-12-26
---

## Statement

**PROVED.** Let \(\Gamma\) be a finite tree specifying a plumbing of oriented disk bundles over spheres. Its intersection matrix has integral vertex weights on the diagonal and 1 along edges, and is negative definite. Assume every vertex of weight \(-1\) has valence at least three. For the oriented boundary \(Y\), every orientation-preserving self-diffeomorphism induces on \(\mathrm{Spin}^c(Y)\) the action of a weight-preserving graph automorphism, possibly followed by simultaneous conjugation. In characteristic-vector coordinates (entries congruent to the diagonal modulo 2, modulo twice the intersection lattice) these operations permute coordinates and negate them all.

## Why it works

**PROVED, with CITED decomposition and fiber classification.** Cut into Seifert pieces. For a chain between branching vertices, write its gluing matrix in the chosen bases as
\(G=\left(\begin{smallmatrix}Q&P\\-U&-V\end{smallmatrix}\right)\)
with \(P>0,\ 0\le Q,V<P\), and similarly \(G'\) for its image. These bounds follow from negative continued fractions with digits at least 2. They include the empty bridge \(P=1,Q=V=0\). Fiber preservation gives boundary maps \(L(a,\epsilon)=\left(\begin{smallmatrix}\epsilon&0\\a&\epsilon\end{smallmatrix}\right)\) with integral \(a\) and sign \(\epsilon\).

**CHECKED.** In \(G'L(a,\epsilon)=L(b,\delta)G\) the top right gives the same sign and \(P=P'\). The diagonal gives \(aP=\epsilon(Q-Q')\), \(bP=\epsilon(V-V')\). Both vanish by their strict bounds. Uniqueness of the continued fraction recovers the chain. The leg meridian gives the same reduced-residue argument. Connectivity fixes one sign. Once two neighboring fiber classes are fixed up to this permutation and sign, \(u_{j+1}=-m_j u_j-u_{j-1}\) propagates it in homology.

## Limits

**CITED.** The passage from this homology action to spin-c structures uses Lemma 2.8. Single branching vertices and lens spaces require separate arguments in §§4, 6. The result does not classify diffeomorphisms up to isotopy.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No use seen for the flat four-torus pressure. The plumbing normal form is essential.
