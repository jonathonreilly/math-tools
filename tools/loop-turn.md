---
name: "Transport a split edge without crossings"
does: "Moving a defect by one adjacent edge costs at most three in a positive two-turn loop ensemble."
use_when: "A crossing has zero weight but the two turns are available and loops carry two orientations."
kind: comparison
field: "Six-vertex model"
status: proved
checked: "CHECKED by Codex. Reconstructed the injection, path constant and a four-spin sign obstruction. No scaling limit checked."
source: "https://hexagonmath.org/2612.07430v1 §4, pairings and split edges"
found: 2026-12-28
---

## Statement

**PROVED.** Take the square grid modulo a rank-two lattice of translations containing neither unit coordinate vector. At each vertex pair each horizontal edge with a vertical one, in either of two ways. Give the resulting undirected loops weight \(2^{\#\mathrm{loops}}\), normalized to probability. Write \(\zeta(e,f)\) for the ratio of oriented counts with a prescribed source and sink at distinct cut edges to ordinary oriented counts. A source points away from its cut on both halves, a sink toward it. Then
\[
 \zeta(e,f)=\tfrac12\Pr(e\sim f),\qquad
 \zeta(e,f)\le3\zeta(e',f)
\]
if \(e'\ne f\) shares a vertex with \(e\). Here \(\sim\) means belonging to one loop. At edge adjacency distance \(\ell\ge1\), \(\zeta(e,f)\ge3^{1-\ell}/18\).

## Why it works

**CHECKED.** A loop meeting both cuts has one admissible orientation instead of two. A loop meeting just one has none. When \(e\sim f\) but \(e'\not\sim f\), changing the turn at the chosen vertex merges the two loops, including when \(e,e'\) are opposite. This injection halves the weight. Add the part already connected to get \(2+1\). A specified perpendicular pair is forced by one of the turns, of conditional probability at least \(1/3\) since the loop count changes by at most one. This gives \(1/6\), or \(1/18\) for opposite edges via an intermediate perpendicular edge. Use the remaining \(\ell-1\) moves.

## Limits

**ARGUED.** The comparison deteriorates exponentially in lattice steps. Signed amplitudes invalidate the probability comparison. The paper uses the lemma at the endpoint where the positive crossing move disappears.

## Tried on

- **Yang–Mills (2026-12-28)** **CHECKED, failed for simultaneous rephasing.** Let \(\epsilon=(|01\rangle-|10\rangle)/\sqrt2\). For four fundamental legs put \(a=\epsilon_{12}\epsilon_{34}, b=\epsilon_{13}\epsilon_{24}, c=\epsilon_{14}\epsilon_{23}\). The three cyclic overlaps are \(1/2,1/2,-1/2\). Their product is invariant under phase choices. This rules out making every overlap nonnegative by rephasing. **ARGUED, open.** Test a restricted pair of channels for closure under gluing before trying a positive switching comparison. The sign test leaves regrouped weights possible.
