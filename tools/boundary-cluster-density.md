---
name: Transport of boundary cluster density to a stationary bulk
does: Convert coexistence of two infinite colors into too many infinite clusters in a plane limit.
use_when: A random half-plane is stationary only parallel to its boundary.
kind: local-to-global
field: Disordered Ising models
status: proved
checked: Codex checked the boundary order, side loss and finite-window limit
source: https://hexagonmath.org/2612.08038v1 §3, proof of the pair theorem, Steps 0–6
found: 2026-12-26
---

## Statement

**PROVED** (geometric implication). Color the nearest-neighbor square upper half-plane by two signs with horizontally stationary law. Require every pattern on any finite set to have strictly positive probability conditional on the exterior a.s. Suppose some subsequential weak limit of the averages of the laws viewed from heights \(1,\ldots,K\) has both signs of positive conditional probability at the origin given the other sites. Extend missing rows arbitrarily before taking averages. Then simultaneous infinite monochromatic clusters of opposite signs have probability zero.

## Why it works

**PROVED** On coexistence take last exits of two rays from a large rectangle with its two upper corners deleted. Two fixed outside exits have positive probability. The clipped perimeter permits distinct attachment sites even at a corner. Prescribe disjoint perimeter segments to the two bottom corners by finite energy. For some \(k\ge2\) the bottom sites \(\pm k\) then see opposite infinite colors with probability \(p>0\).

**CHECKED** A path connecting two bottom sites closes below the line to trap any intervening different cluster. In the ordered list of infinite labels each label therefore occupies an interval. Each successful disjoint block of \(2k+1\) forces a change. Of the labels in \(mL\) sites at most \(2h\) can miss the corresponding line at height \(h\) because they need distinct side exits. Divide by \(m\) and send it to infinity first. Each length \(L\) window has expected count at least \(Lp/(2k+1)\). Choose this at least three. The chance of at least three is at least \(1/L\). Demand three sites reaching radius \(R\) without pairwise connection inside that box. These decreasing cylinder events pass to the vertically averaged limit and a single triple survives by finiteness.

**CITED** Burton–Keane gives at most one infinite cluster per sign in that stationary finite-energy limit.

## Limits

Finite energy need not survive weak limits. The paper gets it from continuous local Gibbs kernels and uniform tightness of the couplings. For pure Ising states in a jointly stationary pair it uses the replica overlap and disagreement percolation. I did not audit the subsequent metastate consequences.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26). The boundary order fails in four dimensions. Two paths can pass at different transverse coordinates. Direct transplant failed.
- **ARGUED** Full-plane Edwards–Anderson pure-state multiplicity. Cutting to a half-plane loses the free boundary condition and paths can reconnect below the cut. Open.
