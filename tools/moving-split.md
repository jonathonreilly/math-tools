---
name: Moving an empty site while lifting a path
does: Preserve a diameter bound when the two endpoints require different embeddings of the smaller graph.
use_when: A local vacancy lets one insert a site but the vacancies at the two endpoints need not align.
kind: construction
field: Graph distances and reconfiguration
status: proved
checked: Codex checked the compatible embeddings and slot count, plus an independent Lean check of the introductory example
source: https://hexagonmath.org/2612.08018v1 §5 Moving the split vertex and the following Kneser-distance proposition, example in §1
found: 2026-12-26
---

## Statement

**PROVED** Consider the graph \(G_n\) on independent \(k\)-sets of the \(n\)-cycle, adjacency by disjointness. Fix \(k\ge1,\ n\ge2k+1\) and assume \(G_n\) connected with diameter \(D\). A free edge has neither end occupied. For \(A,B\in G_{n+1}\), if an \(A\)-free and a \(B\)-free edge are at cyclic distance at most \(D-1\) between their starting sites, then \(d_{G_{n+1}}(A,B)\le D\).

**PROVED** Complementary test. Let \(N=2k+\rho,\ \rho\ge1,\ A\ne B\) in \(G_N\), \(m=|A\cap B|\). Put
\[
 T=\min\{2\lceil(k-m)/\rho\rceil,\ 2\lceil m/\rho\rceil+1\}.
\]
Let \(M=A\triangle B\) for even \(T\), its complement for odd \(T\). Suppose no edge is free for both sets. Color the two boundary edges of each maximal cyclic interval of \(M\) by the set for which that edge is free. If every interval with different end colors has at least \(T\) sites then \(d_{G_N}(A,B)=T\), the unrestricted Kneser distance.

## Why it works

**CHECKED** Rotate and if necessary reverse so the first free edge starts at 0 and the second at \(\ell\le D-1\) along a shorter arc. Insert a site by \(\sigma_v(w)=w+1_{w\ge v}\) on \(0,\ldots,n-1\). Deleting the first end of each free edge gives valid preimages. For disjoint \(X,Y\), even \(\sigma_v(X),\sigma_{v+1}(Y)\) are disjoint, since the only changed image of \(v\) in the first map is omitted by the second. Pad a shortest preimage path by backtracks to length \(D-1\) or \(D\) of matching parity. At time \(t\) use \(\sigma_{\min(t,\ell)}\). This argument works generally with a chain of graph maps that preserve adjacency also between consecutive maps.

**PROVED** For the complementary test, a step replaces \(A\) by the complement of \(A\cup X\) for \(\rho\) omitted sites \(X\) outside \(A\). This toggles \(M\) by \(X\) when reducing the remaining time by one. Necessarily \(|M|\le\rho T\), which gives the stated least possible \(T\) by parity. For \(T=1\) disjointness suffices. For \(T=2\) the common complement has at least \(k\) sites and is independent.

For \(T\ge3\) take the site inside \(M\) at each end colored \(A\). This hits all \(A\)-free edges and gives \(\rho-u\) different sites, where \(u\) counts singleton \(AA\) intervals. Fill the deficit first with unused sites in \(M\setminus A\) leaving at least \(T-1\) sites on the way to any \(B\)-end of the same interval. For length \(l\) their numbers on \(AB,AA,BB\) intervals are respectively
\[
 (l-T)/2,\quad\max(0,(l-3)/2),\quad\max(0,(l-2T+3)/2).
\]
**CHECKED** Equal counts of \(AA,BB\) yield at least \(u-(\rho T-|M|)/2\) such sites by summation. Pay for any shortfall with sites outside \(M\). For odd \(T\) use \(B\setminus A\) (one available next to each singleton). For even \(T\) use sites outside both sets off all \(B\)-free edges. There are at least \(m>\rho\) by minimality at \(T-1\). Thus \(|M\triangle X|\le\rho(T-1)\). No \(B\)-free edge touches \(X\). From each old \(B\)-end a new mixed interval still has length at least \(T-1\) by the placement rule. Induct, using the unrestricted lower bound to exclude a shorter remaining path.

## Limits

A moving embedding needs compatibility across distinct maps. Arbitrary embeddings of one graph into another lack it. The paper bounds the unrestricted distance in the larger graph separately to combine the two tests. I did not verify all diameter formulas.

## Tried on

- **CHECKED** Schrijver diameter correction (2026-12-26). In the 14-cycle, sets \(\{1,3,5,7,9,12\}\), \(\{2,4,7,9,11,14\}\) have distance five. A [separate Lean test](../work/2026-12-26/b13/GraphCheck.lean) checks a walk and rules out lengths zero through four by enumerating independent neighbors directly. For lengths three and four, the first and last neighbors must be disjoint or share a neighbor, respectively. The translation of these cases into graph distance is by hand. Kernel report. This disproves diameter four without proving a global upper bound.
- **ARGUED** Yang–Mills (2026-12-26). A locally movable cut does not ensure preservation of Boltzmann weights when cuts on successive slices differ. No direct use.
