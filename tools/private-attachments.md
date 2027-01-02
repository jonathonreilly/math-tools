---
name: Reserving private bipartite attachments around a cycle
does: Forces every sufficiently long odd cycle with independently attached copies of a prescribed bipartite graph.
use_when: A host has many local extensions but they might collide across the two arms of a cycle.
kind: construction
field: Infinitary graph theory
status: proved
checked: Codex checked the branch budget and why only interior labels need small fibres.
source: https://github.com/jrusakie/erdos62-partial-results/blob/0b5200b0248a1b2d11d825f7195f7451f7a04df6/defect.pdf pp. 1–3, Theorem 2 and Lemmas 3–4
found: 2026-12-26
---

## Statement

**PROVED** Let \(H\) be simple with uncountable chromatic number and \(F\) any finite bipartite graph with specified edge \(uv\). For all sufficiently large odd \(\ell\), \(H\) contains as a subgraph an \(\ell\)-cycle with a fresh copy of \(F\) on each successive edge, identifying \(u,v\) with its ordered ends and keeping every other vertex private.

## Why it works

**PROVED** Enlarge \(F\) to \(K_{t,t}\), \(t\ge2\), and let \(h=2t-2\). For each fixed \(r\) the edges lacking \(r\) disjoint options off the endpoints form a countably colourable graph, since otherwise they contain \(K_{1+r(t-1),1+r(t-1)}\), supplying those options. Use nested lists per edge. At step \(j\) reserve \(r_j=2j+2+2jh\) options, marking all auxiliaries and forbidding later path vertices to hit earlier marks.

Choose the least length \(m\) for which one root reaches an uncountably chromatic endpoint set this way. Existence follows by contradiction. Record each endpoint's least possible root, length and its colour in that root-length reachable set. Fix length and colour, thin away finite conflicts with earlier paths and marks, and join two endpoints by an edge with enough options. Extending each path across it forces equal least roots, violating the colouring.

**CHECKED** Let \(S\) be internal vertices of the chosen path and \(T\) include marks. Each fibre of \(S\) is countably colourable by the shorter suffix property. Apply [path representatives](path-representatives.md) with \(k=m-1,\ b=k+h\sum_{j\le m}r_j\) after deleting edges with fewer than \(\ell(1+h)+1\) options and thinning endpoint conflicts. For \(\ell-2m\ge4kb+1\) the closing path separates both interiors from opposite marks. Process both arms in order of increasing depth. At depth \(j\), later vertices are already avoided. At most \(2j+1+(2j-1)h<r_j\) other vertices can spoil options. Choose closing copies last.

## Limits

The threshold depends on the host and gadget. Extra edges may be omitted. I did not reprove the full infinite biclique theorem independently.

## Tried on

- Erdős 62 (2026-12-26) — PROVED simultaneous witnesses for finitely many hosts using [defect rigidity](defect-rigidity.md). Collapsing each bipartition onto its edge gives a map to the cycle, so this alone cannot force chromatic number four.
- Yang–Mills (2026-12-26) — ARGUED no use. Bounded lattice degree excludes the arbitrarily large bicliques used for reservations.
