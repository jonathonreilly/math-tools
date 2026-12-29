---
name: Collapsing cross-unions onto a common face
does: Builds a well-graded union-closed family with every frequency near a smallest set at most 1/r plus a vanishing error.
use_when: A proposed abundance theorem only inspects a member and its one-point extensions.
kind: counterexample
field: Extremal set theory
status: proved
checked: Codex checked comparable paths, closure, the dominant count and the forced lower bound. The finite enumeration was not run.
source: https://doi.org/10.5281/zenodo.25649029 §§1–3, Lemma 2 and Theorem 1, pp. 1–3
found: 2026-12-26
---

## Statement

**PROVED.** For fixed integer \(r\ge3\), among finite union-closed families with paths of symmetric-difference length by single changes, let \(X\) be inclusion-minimal with exactly \(r\) outside points \(T\) individually addable. The infimum of the largest frequency on \(X\cup T\) is \(1/r\), unattained, even restricting to a unique smallest member.

Partition \(X\) into \(r\) groups \(G_j\) of size \(k\ge1\), write \(T=\{t_1,\ldots,t_r\}\), and add \(r\) disjoint ordered blocks \(B_j\) of size \(b=2rk\) with union \(B\). Let \(C_j=\{H\subseteq B:B\setminus B_j\subseteq H\}\). Let \(\mathcal H\) contain precisely those faces and all unions of one prefix per block, allowing empty prefixes. Set \(A_j=2^{G_j}\) together with a unit chain from \(G_j\) to \(X\). Take the following triples of subsets of \(X,T,B\), identified with their unions.

- \((X,\varnothing,\varnothing)\) and \((X,V,H)\) for nonempty \(V\subseteq T,\ H\in\mathcal H\).
- \((Y,\{t_j\},H)\) for \(Y\in A_j,\ H\in C_j\setminus\{B\}\).
- \((Y,V,B)\) for arbitrary \(Y\subseteq X\) and nonempty \(V\subseteq T\).

## Why it works

**CHECKED.** Two different faces unite to \(B\), and each individual face uses a union-closed first coordinate. Prefixes extend to a face by filling the other blocks first. For a comparable target at \(B\), first fill the auxiliary part if starting on a face. Below \(B\), a proper first coordinate can grow along its own cube and chain to \(X\) before additional markers are required. From \(X\) alone add a target marker first. Paths through a union give all distances. Any proper first coordinate costs at least \((r-1)b>|X|\) auxiliary points.

The free cubes below \(B\) give \(r(2^b-1)2^k\) triples, versus \(O_r(2^b(k+1)+(b+1)^r+2^{rk})\) others. Frequencies there are \(1/r\) on \(T\) and \(1/(2r)\) on \(X\). Conversely, in any such family of size \(m\), a path from \(X\) to its union with any other member forces that member to meet \(T\). The forced cube \(X\cup V\) over all \(V\subseteq T\) then raises the total marker count to at least \(m+(r-2)2^{r-1}\).

## Limits

Auxiliary points have frequency tending to \(1-1/(2r)\). Imposing intersection closure changes the construction.

## Tried on

- **ARGUED · Frankl's union-closed sets conjecture (2026-12-26), worked as a local obstruction.** Restriction to the smallest member and its fringe fails. The construction leaves abundant points elsewhere.
- **ARGUED · Yang–Mills (2026-12-26), no use identified.** The proof needs idempotent set union and uniform member counting.
