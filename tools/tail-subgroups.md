---
name: Realizing subgroup lattices by distant tails
does: Embed the opposite subgroup lattice of a symmetric group into a single interval of Hausdorff group topologies.
use_when: Finite-support conjugation leaves all sufficiently distant factors alone.
kind: construction
field: Topological groups
status: proved
checked: Assistant checked the two-generator quotient and the neighborhood product for meets
source: https://arxiv.org/pdf/2612.37031 Thm 4.1 pp. 8–9, (5)–(6)
found: 2026-12-29
---

## Statement

PROVED. Let \(F\) be free of rank at least two, \(n\ge4\) even, \(B=\bigoplus_{\mathbb Z}S_n\), and \(Q=B\rtimes\langle t\rangle\) with \(t\) the unit shift. Map two generators onto \(t\) and \(h=(1\,2)_0(2\,3\,\ldots\,n)_1\), others to the identity, obtaining \(q:F\to Q\). For \(L\le S_n\) give \(T_L\) the identity base
\[
 U\cap q^{-1}(\bigoplus_{|i|>m}L_i),\quad m\ge0,
\]
where \(U\) runs over kernels of homomorphisms to finite 3-groups. These Hausdorff group topologies lie above the pro-3 topology and satisfy
\(T_L\le T_K\iff K\le L,\ T_L\vee T_K=T_{L\cap K},\ T_L\wedge T_K=T_{\langle L,K\rangle}\).

## Why it works

CHECKED. The powers \(h^{n-1},h^n\) isolate the two permutations, which generate \(S_n\) after translating and conjugating. The finite 3-group quotient \(Q/q(U)\) kills the involution-generated base. Thus \(q(U)\supset B\), making the tail visible at a single remote coordinate. Shifts cost a bounded change of cutoff and conjugation by a base element misses distant tails. Joins use intersections. For a meet take a fixed alternating product of length \(r\) covering \(\langle L,K\rangle\) by finiteness. Factor simultaneously at all tail coordinates using identity padding. In any common lower topology take a neighborhood whose \((r+1)\)-fold product fits inside the desired one, then common \(U,m\) for both inputs. Lift each of the \(r\) factors into \(U\), using one more factor in \(U\cap\ker q\) for the remainder.

## Limits

CITED. The extension to all finite lattices uses the Pudlák–Tůma embedding of the dual into a partition lattice followed by blockwise permutation groups. I did not check that external theorem. The embedding need not preserve ambient endpoints.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, no use identified. The exact tail argument relies on finite support of the conjugating base element.
