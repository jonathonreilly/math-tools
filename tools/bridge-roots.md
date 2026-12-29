---
name: Turning separating edges into circuits to extract tame roots
does: Produce roots of annular coordinates on all sheets of one étale cover including at separating nodes.
use_when: A desired expansion factor cannot be balanced on a single bridge.
kind: construction
field: Tropical and nonarchimedean geometry
status: proved
checked: CHECKED by Codex for stability at a bridge, local degrees, Riemann–Hurwitz balance and the irrational-level argument.
source: https://github.com/openai/math/blob/25d68c071b/preprints/The-p-adic-section-conjecture-October-6-2026/main.pdf §4, node roots and the disk variant
found: 2026-12-26
---

## Statement

**PROVED.** Let $\Omega=\widehat{\overline{\mathbb Q}_p}$, $\ell$ an odd prime different from $p$, $C/\Omega$ smooth proper connected of genus at least two. Given finitely many node annuli of its stable skeleton with annular coordinates, a single connected finite étale cover gives analytic $\ell$th roots of the coordinates on their entire inverse images. For $C$ defined over $\bar{\mathbb Q}_p$ and sufficiently small disjoint parameter disks at algebraic points with rational parameters over that field one can instead obtain such roots on some concentric open subannulus of each disk, with endpoints in the value group.

## Why it works

**CHECKED.** On either side of a bridge a tree of $n$ rational vertices would have valence sum $2n-1$ including the cut end, below $3n$. Each side thus has a circuit or a positive-genus residue vertex. Take a connected cyclic degree-$\ell$ graph cover in the first case or a connected unramified cyclic residue cover at that vertex and identity sheets elsewhere in the second. Match the $\ell$ ends. Deleting any one lifted bridge leaves both sides joined.

**PROVED.** On a circuit, at each vertex with marks $P,Q$ choose a divisor $D$ so $P-Q+\ell D$ is principal by divisibility of the Jacobian. Extracting a root yields total ramification at just these marks. The two contributions $\ell-1$ exactly pay the residue Riemann–Hurwitz excess. Give circuit edges expansion $\ell$ and length divided by $\ell$. Match $\ell$ split lifts elsewhere. CITED tame lifting for metrized complexes gives an étale curve cover. The annular exponent is now divisible by $\ell$, and a unit sufficiently close to one has a tame root locally by the binomial series, agreeing on overlaps. A connected fiber-product component dominates all factors.

For arbitrary disks, introduce nodes by blowing up, then use CITED stable model domination. An irrational valuation level excludes model vertices and smooth disk tubes mapping to the node, since a unit on such a tube has constant rational valuation. Compactness off the source node annuli thickens that level to a whole collar.

## Limits

This creates a subannulus, with no prescribed width in the disk version. The lifting theorem needs all marked fibers and tame indices. Neither that theorem nor stable domination was checked. For $\ell=p$ the unit argument fails without size control.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. Replicating a cut changes the underlying graph, and the construction does not compare normalized transfer traces.
- Anabelian reconstruction of stable reduction (2026-12-26) — ARGUED, untested. Check whether the selected covers are detectable from the available fundamental group quotient.
