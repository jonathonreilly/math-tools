---
name: Strict Ising fan-out by two disjoint paths
does: Simulates integer bonds by unit bonds while preserving the entire set of ground configurations.
use_when: A reduction must preserve degeneracy and local limits under free truncation.
kind: construction
field: Spin systems and computation
status: proved
checked: CHECKED the rounding inequality and infinite-volume implication by hand, geometry read only.
source: https://hexagonmath.org/2612.05735v1 §6, theorem on preserving minimizers
found: 2026-12-22
---

## Statement

PROVED. For a periodic array of finite Ising cells on $\mathbb Z^2$ with pair interactions inside cells and across nearest-neighbor cells, finitely many integer choices per bond and a fixed incidence pattern, there is an effective fixed layout in square blocks of $\mathbb Z^2\times\{0,1\}$ with nearest-neighbor couplings $0,\pm1$. For every assignment, copying bijects the ground configurations on every finite free union of whole cells and on the plane (stability against finite changes). The map and its inverse on the image are local. A designated spin product on one cell or two adjacent cells can be exposed at a positive bond.

## Why it works

PROVED. Reserve as many slots per bond as its largest absolute value. Activate the required number with the desired sign. For a readout add a cancelling pair. For $k$ incidences put a ferromagnetic grid of at least $k+1$ rows and $\max(1,2k)$ columns in the first layer. Wire each terminal twice to distinct, globally unshared columns on the top edge. Only the slot edge crosses a cell boundary. Separate finitely many transverse crossings by refining the mesh, lifting one path at each into layer two. Attach unused sites by rooted trees.

CHECKED. In units of one broken bond, a grid with no constant row costs at least $k+1$, while rounding costs at most $k$. Otherwise use a constant row. Each of $t$ terminals opposite to it forces two edge-disjoint breaks and can save at most one slot. For $t=0$ any residual disagreement is strictly wasteful. Every finite improvement of a copy rounds on finitely many touched groups, descending to a logical improvement. The reverse lifting is immediate.

## Limits

ARGUED. The layout depends on the maximum incidence budget. Cutting through cells or counting excited states defeats the conclusion. The geometric embedding was not independently reconstructed.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. No direct use. Even the unused trees carry a temperature-dependent excitation factor, and a bijection of minima gives no periodic trace identity.
