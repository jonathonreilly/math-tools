---
name: Recovering an invariant subalgebra from small supports
does: Recognizes a fixed algebra intrinsically inside a different extension by excluding sectors with large support.
use_when: Local grading operators are permuted by symmetries and group constraints glue from pair projections.
kind: rigidity
field: Vertex operator algebras
status: proved
checked: CHECKED here, pair consistency and the two inclusions given Galois correspondence
source: https://arxiv.org/pdf/2612.41424v1 §4.3, equation (4.5), pp. 11–13
found: 2026-12-26
---

## Statement

PROVED in the paper's construction. CHECKED sufficient form. Let \(W=\bigotimes_{e\in E}P_e\) be a finite tensor product with at least two factors and one-dimensional vacuum spaces in grade zero. Let \(F=\prod K_e\) be a finite product acting factorwise, \(H\le F\) projecting onto each factor, with
\[
 H=\bigcap_{|S|=2}\mathrm{pr}_S^{-1}\mathrm{pr}_S(H).
\]
Assume the inclusion-reversing Galois correspondence for subalgebras between \(W^F\) and \(W\). Let an extension \(V\) of \(U=W^H\) carry the same local grading operators \(L_e\) on \(U\), permuted by its automorphisms. Suppose \(V=U\oplus\bigoplus N\) as invariant subspaces of these operators and each other summand has at least three distinct \(L_e\) with zero kernel on it. Then \(U\) is generated inside \(V\) by the spaces \(\bigcap_{e\notin S}\ker L_e\), \(1\le |S|\le2\), and is characteristic.

## Why it works

CHECKED. At least one injective grading remains outside each pair. Thus the indicated space equals the \(\mathrm{pr}_S H\)-fixed tensor on \(S\), with vacuum elsewhere. The vertex algebra minus-one product on disjoint factors gives ordinary tensor products. Adjoin singleton invariants off each pair to obtain \(W^{\mathrm{pr}_S^{-1}\mathrm{pr}_S H}\). Their join is \(W^H\) by the CITED Galois correspondence. In the graph construction each edge carries one common label and one label per incident vertex. Pair compatibility forces the common label everywhere and identical vertex labels on overlaps.

## Limits

An even-parity constraint on three bits has full pair projections. Then the intersection test fails. I did not check the orbifold existence and twisted-spectrum inputs.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no present use. Generating an algebra from small supports is insufficient to extend a spectral bound to products of its generators. A hidden global flux also defeats pair reconstruction.
