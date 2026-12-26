---
name: A fixed cut from recurrent reroutings
does: Pack directed paths with capacities counting different index sets on different arcs.
use_when: Residual reachable sets move nonmonotonically but rerouting can only delete labels outside the current set.
kind: local-to-global
field: Graph theory
status: proved
checked: Codex by hand, last-visit splice, terminal component and strict count
source: https://arxiv.org/pdf/2612.40711v1, Thm. 1, pp. 3–7, Claims 1–2
found: 2026-12-26
---

## Statement

PROVED. In a finite digraph with source u and m≥1 indexed sinks v_i≠u (repetitions allowed), give arc a a set I(a)⊆[m] and positive integral capacity c(a). For every S containing u with T={i:v_i outside S} nonempty, suppose some J⊆[m] contains min T and
$$\sum_{a\text{ leaving }S,\ I(a)\subseteq J}c(a)\ge |J\cap T|.$$
Then there are paths P_i from u to v_i such that at most c(a) indices of I(a) use a. Other indices do not count there.

## Why it works

CHECKED. Insert paths in decreasing index order. When inserting j, let R be reachable via arcs below capacity. If a chosen path reenters R, replace its prefix up to its last vertex in R by an unsaturated path inside R. The untouched tail stays outside. Thus no arc meeting the exterior gains any label and the entering arc loses one, even if uncounted.

If no reachable state admits j, take a terminal strongly connected component of the finite rerouting graph, allowing a move for every reentering path. Union its R sets to U. On arcs meeting the exterior of U the full label sets decrease along every move, hence are constant by recurrence. No path enters U, since in a state reaching the head it could be rerouted to lose that label. Every outgoing arc is saturated in a state reaching its tail, hence in all states. Each path exits at most once. Summed capacities for I(a)⊆J therefore use distinct labels in J∩T greater than j. The missing min T≤j gives a strict contradiction.

## Limits

Sufficient cut hypothesis only. A recurrent component need not be found efficiently. Tracking charged labels alone fails on an uncharged entry. I did not audit the further undirected applications.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Untested. A defect expansion with indexed routes could use different capacities on links and vertices. First check positivity and a uniform cost per reroute. A single move that duplicates a spin label or changes a signed amplitude breaks this interpretation.
