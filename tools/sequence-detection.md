---
name: Finite residual detection of cocycles on all sequences
does: Retain an injection into abstract crossed homomorphisms after a matrix limit and arbitrary change of coefficient field.
use_when: The cochain groups are enormous, finite models have bounded size, and checking only finitely many group elements would miss cocycle identities.
kind: local-to-global
field: Galois cohomology
status: proved
checked: Codex reconstructed the finite kernel cutdown, residual cone cancellation and arbitrary-sequence identities. Existence of the Selmer models was not reverified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-pointwise-2-converse-for-elliptic-curves-with-rational-two-torsion-October-7-2026/paper.pdf §§4.1, 4.4, all-sequence evaluation lemma
found: 2026-12-26
---

## Statement

**PROVED** Use the following sufficient hypotheses of the evaluation lemma. Put \(A_i=(\mathbb Z/2^i)[t]/(t^i)\), \(\Lambda=\mathbb Z_2[[t]]\), \(k=\mathbb F_2\). Take complexes \(C_i\) of finite free \(A_i\)-modules in a common bounded nonnegative range with uniformly bounded ranks. For groups \(H_i\) acting on \(A_i^r\) by \(\rho_i\), retain actual cochain maps to group cochains in degrees 0 through 2. Assume their reductions give an isomorphism on \(H^0\) and injection on \(H^1\) over \(k\).

Choose bases and one nonprincipal ultrafilter, fix the ranks on a large set and take every matrix limit modulo every fixed \(A_j\), obtaining \(C\) over \(\Lambda\). The group \(H=\prod_i H_i\) acts on \(\Lambda^r\) by the analogous limit. For every field \(L\) receiving \(\Lambda\), evaluation induces injections
\[
 H^0(C\otimes L)\hookrightarrow (L^r)^H,\qquad
 H^1(C\otimes L)\hookrightarrow H^1_{\rm abs}(H,L^r).
\]
The right-hand group uses crossed homomorphisms modulo coboundaries, with no continuity assertion.

## Why it works

For **every** sequence \(g\) and pair \(g,h\) take limits of their evaluation matrices \(e^0,e^1_g,e^2_{g,h}\). The finite identities
\[
 e^1_g d=(\rho(g)-1)e^0,\qquad
 e^2_{g,h}d=\rho(g)e^1_h-e^1_{gh}+e^1_g
\]
survive by the same ultrafilter and remain valid over \(L\). Thus all relations needed to define a crossed homomorphism hold at once.

**CHECKED** For injectivity alone use a short list. At stage \(i\) choose representatives for residual \(H^1\) linearly. On pairs \((c,m)\) of a representative and \(m\in k^r\), evaluate \(e^1_g c-(\rho_i(g)-1)m\). The common kernel consists of \(c=0\) and invariant \(m\). Each useful new evaluation drops its dimension by at least one, so at most \(\dim H^1+r\) suffice. Pad these lists to one length \(d\). They define a chain map to \([A_i^r\to(A_i^r)^d]\) with the listed coboundary matrices. Its limit cone has no residual cohomology through degree zero. Starting at the lowest degree, cancel unit pivots until this bounded free cone begins in degree one. The cancellations survive every base change. The long exact sequence gives injectivity on \(H^1\) into the list test, hence on all sequences.

## Limits

Without the maps to original cochains the matrices do not define the evaluations. A finite list detects classes but cannot establish the cocycle law on the product. The paper uses rank two, and rank four for induction with a common conjugation. I did not check the construction of all integral local conditions.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), no direct use seen. Uniformly bounded free models and a local coefficient ring are missing. For derived Selmer limits in Birch–Swinnerton-Dyer, first check the local degree-zero maps. Losing invariants can add a kernel to the degree-one evaluation.
