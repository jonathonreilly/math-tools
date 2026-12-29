---
name: Trace moments with a bounded cycle rank
does: Bounds centered block adjacency norms at moment orders comparable to the girth, including walks that traverse cycles.
use_when: A singleton edge kills a trace term, yet the moment order exceeds the tree range.
kind: concentration
field: Random graphs and operator algebras
status: proved
checked: CHECKED by Codex for the net homology argument, encoding and moment prefactor. Infinite regular representation approximation not checked.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Torsion-Free-Counterexample-to-Reduced-Baum-Connes-Injectivity-September-23-2026/paper.pdf §5, length versus cycle rank and repeated-edge count | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Torsion-Free-Counterexample-to-the-Kadison-Kaplansky-Projection-Conjecture-September-23-2026/paper.pdf §9, centered moments
found: 2026-12-28
---

## Statement

PROVED. In a loopless graph of degree at most \(\Delta\ge1\), count closed walks of length \(2h\), \(h\ge1\) integral, from one vertex. Count parallel edges separately and suppose each traversed unoriented edge appears at least twice. If each support has cycle rank at most \(R\), the count is at most
\[
 (72(2R+2)^2\Delta)^h .
\]
For unit edges and girth \(>g>0\) one may take \(R=\max(1,\lceil20h/g\rceil)^2\). In a finite graph put independent mean-zero random blocks of norm at most \(M\) on unoriented edges, with the adjoint in reverse and zero diagonal. For the resulting Hermitian adjacency \(X\), total Hilbert dimension \(D<\infty\), and \(t>0\),
\[
 \Pr(\|X\|>t)\le D(72(2R+2)^2\Delta M^2/t^2)^h .
\]

## Why it works

A support has length at most \(h\). A maximal \(g/10\)-separated net in its metric realization has at most \(\max(1,20h/g)\) points by disjoint half-radius intervals. Join net pairs within \(3g/10\) by chosen paths. Subdividing a loop in lengths at most \(g/10\) replaces each piece and two connectors by such a path, changing it by a loop of length at most \(6g/10\). These changes are null. The net graph surjects on first homology, giving the rank bound.

Prune leaves except the root. A core with \(e\) edges has degree at most \(2R+2\) by Euler's identity. Mark **edges** on depth-first exploration, recursing even on revisits, and encode pushes and pops. There are at most \((4\Delta)^e\) codes. Color each walk step as core, tree descent or forced tree return. At least \(2e\) steps are core, so at most \(h-e\) descents need free edge choices. CHECKED. Multiplication by \(3^{2h}(2R+2)^{2h}\Delta^{h-e}\) and summing uses \(h+1\le2^h\), giving 72. In the trace expansion condition on every other edge to kill a singleton without commuting blocks. The trace cost is the starting fiber dimension times \(M^{2h}\), summed once over starting vertices.

## Limits

Girth here is that of the base graph before random decoration. Conditioning on a later girth event can destroy independence. Pay its failure probability separately. The bound becomes costly for \(h/g\) large.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. Test centered transporter sums after conditioning on a disjoint update set. An ordinary Wilson lattice has plaquette cycles of length four and dependent link variables. Both the bounded-rank and singleton hypotheses fail for growing unconditioned moments. Failed there.
