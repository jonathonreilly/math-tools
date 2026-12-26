---
name: Short disjoint routes with team-specific vertex constraints
does: Route demands edge-disjointly while keeping interiors disjoint within each designated team.
use_when: Different paths on one lifted cycle must not collide but other cycles can reuse the same vertices.
kind: construction
field: Graph decomposition
status: proved
checked: CHECKED by Codex for the obstruction budgets, separate forbidden sets and root-halving restart.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-linear-cycle-and-edge-decomposition-of-every-graph-September-24-2026/main.pdf §3, routing lemma, §2 for the cited hypergraph criterion
found: 2026-12-26
---

## Statement

**PROVED.** In a finite simple graph on \(r\ge2\) vertices let each cut have at least \(h>0\) times its smaller side in crossing edges. Use base-two logs,
\(g=\lceil8(r/h)\log(2r)\rceil,\ \ell=2g(1+\lceil\log r\rceil)\).
Each indexed demand has two distinct endpoints, at most \(k\ge1\) uses per vertex as endpoint, a team of size at most \(b\ge1\), and at most \(z\) forbidden interior vertices. If
\[
 h\ge64(\ell^2(k+b)+z),
\]
all demands have simple paths of length at most \(\ell\) avoiding their forbidden sets internally. Paths are globally edge-disjoint and internally vertex-disjoint within teams.

## Why it works

Each candidate uses its edges and one token (vertex, team) per internal vertex. **CITED** Aharoni–Haxell suffices if every union of candidate families on demands \(I\ne\emptyset\) has matching number \(>2\ell(|I|-1)\). If this fails, a maximum matching blocks all candidates with at most \(2\ell^2|I|\) edges \(F\) and as many tokens. At least half the demands see at most \(4b\ell^2\) blocked team vertices. Greedily keep endpoint-disjoint demands, at least \(|I|/(4k)\). In each demand's own remaining graph delete \(F\) and its blocked and forbidden vertices except its endpoints. Some endpoint must have a ball of radius \(\ell/2\) of size \(\le r/2\), or a path would avoid the matching.

**CHECKED.** Start with all these distinct roots. Grow a union of balls, keeping each root's own deletions. Assign every reached vertex one witnessing root. At most \(h/4\) boundary edges per vertex lead to that root's deleted vertices. While the union \(B\) has size \(\le r/2\) and \(|F|\le h|B|/4\), it grows by factor \(\ge1+h/(2r)\), exceeding half in \(g\) steps. Initially \(2\ell^2|I|\le8k\ell^2|B|\). Halve the roots, keeping the half covering more than \(r/4\) at the current radius. Since \(2|I|\le kr\), now \(|F|\le k\ell^2r\le hr/64\) so growth restarts. At most \(\lceil\log r\rceil\) restarts give one large ball, a contradiction.

## Limits

To avoid other endpoints put them explicitly in the forbidden sets. Simplicity bounds the loss per deleted vertex. I did not reprove the hypergraph transversal theorem.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26), failed on the physical lattice.** Singleton cuts give \(h\le8\) before considering a macroscopic box cut. The routing hypothesis already requires more.
- **ARGUED — Hajós's cycle decomposition conjecture, untested.** For a dense Eulerian piece use one team per contracted cycle. Test whether the reserved edges can be decomposed inside the remaining sharp cycle budget.
