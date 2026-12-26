---
name: Moving a vacancy through ordered bridges
does: Cancel first hits of an extra path and recover positive integrated inequalities for adjacent endpoints.
use_when: Disjoint planar bridges are ordered but one-wall bounds lose a power at the other wall.
kind: counting
field: Planar lattice walks
status: proved
checked: Codex checked the phase ratio, interval sign and absorption exponents. The full strip transfer and all endpoint identifications were not audited.
source: 237.08 vacancies and two-wall adjacency https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Disk-transfer-representations-and-confined-bridge-mass-September-26-2026/build/sections/geometry.tex#L1-L175
found: 2026-12-22
---

## Statement

**PROVED** On the honeycomb strip of \(H\) layers in the paper's horizontal orientation (height \(R=3H/2\) in unit honeycomb edges), use weight \(x=(2\cos(\pi/8))^{-1}\) per visited vertex and midpoint ports on the pure cuts. Fix ordered bottom sites and one fewer ordered top sites. For vacancy \(j\) in consecutive left-to-right numbering, sum over disjoint bridges matching the others in order. Let \(L_j,R_j\) be the left and right half-plane return-arch mass from the vacancy lost when imposing strip confinement, disjointness and distinct endpoints, weighted by these bridge tuples. Let \(T_j\) be the tuple mass with an extra disjoint crossing from the vacancy to a free top port. For \(r=3\pi/8\),
\[
 \sum_j e^{(2j-2)ir}(e^{ir}L_j+e^{-ir}R_j-T_j)=0 .
\]
For pairs with adjacent starts and adjacent ends, fixing the first start and summing the first end, the mass is \(O(R^{-3})\).

## Why it works

**CHECKED** A first collision can hit only a neighboring bridge. Exchange the two incoming legs. The turn changes by \(2\pi/3\), so the extra phase including the vacancy shift is \(e^{i(2r+2r/3)}=-1\). Reversal cancels self-repeats. Exhaustion uses half-plane saturation.

**PROVED** Use \(B\asymp R^{-1/4}\) for one crossing and \(h(d)\asymp d^{-5/4}\) for return mass at gap \(d\). Set \(Q(n)=\sum_{d\ge1}\min(n,d)h(d)\). For a fixed ensemble of mass \(M\) and vacancies \(i=1,\ldots,n\) outside its rightmost root, sum the signed difference \(\sqrt2 L_i-R_i\) as \(D_n\). Internal pairs have net coefficient \(\sqrt2-1\) by symmetry. Across the near edge all arches are lost by separation, across the far edge at most all. Thus
\[
 (\sqrt2-1)(Q(n)M+I_n)\le D_n\le\sqrt2 Q(n)M+(\sqrt2-1)I_n,
\]
where \(I_n\) counts internal lost pairs once. The reflected assertion holds on the left.

With three bottom sites of successive gaps \(1,l\), telescope over \(l\le m=\lfloor\delta R\rfloor\) and free top gap. The extra triple terms cancel or cost \(O(mB)\) times the one-wall adjacent mass. With four sites of gaps \(k,1,l\), telescope both indices to control residual triples for a fixed adjacent top pair. Their feedback into \(D_n\) costs \(O(nB/Q(n))\) for \(m/2\le n\le m\). **CHECKED** This is \(O(\delta^{1/4})\), absorbable for fixed small \(\delta\). Averaging the boundary term leaves \(O(B^2(m^{-1}+B/Q(m))/Q(m)^2)=O(R^{-3})\).

## Limits

The sign appears after summing an interval and depends on the full near-edge loss. Pointwise comparison of the signed differences is invalid. The conclusion sums a relative offset, with only one start pinned.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. First-hit neighbors need a linear order of disjoint crosscuts. Intersecting flux sheets lack this order.
- Planar self-avoiding walk boundary exponents (2026-12-22) — ARGUED, open. Try higher adjacent-arm bounds by extending the vacancy system. Stop if the missing intermediate top ports no longer cancel the extra paths.
