---
name: Two ideals for simultaneous separation and ordinal thinning
does: Meet fewer than continuum many positive sets on two disjoint pieces while preserving a coarser ordinal rank.
use_when: Recursive choices must stay incomparable modulo one ideal without disturbing information modulo a larger ideal.
kind: construction
field: Infinite combinatorics
status: proved
checked: Codex checked the pattern count, finite-intersection argument and cardinal arithmetic by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Counterexample-to-the-Infinite-Matroid-Packing-Covering-Conjecture-September-24-2026/paper.pdf (§3, independent columns, thinning and reservations) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Counterexample-to-the-Infinite-Matroid-Packing-Covering-Conjecture-September-24-2026/build/sections/03-filters.tex#L53-L276
found: 2026-12-28
---

## Statement

PROVED in set theory with choice. Put \(D_m=\{m\}\times\{0,1\}^{\{0,1\}^m}\), \(D=\coprod_{m\ge0}D_m\), and let \(\mathcal J\) be the ideal of sets of vanishing block proportion. Write \(\mathfrak c=2^{\aleph_0}\) as an initial ordinal. There exist a proper ideal \(\mathcal K\supseteq\mathcal J\), an ultrafilter \(\mathcal U\) disjoint from it, and \(\rho:\mathcal U\to\mathfrak c\) with the following properties.

- Membership in \(\mathcal U\) and rank there are invariant under \(\mathcal K\)-small changes. If \(X,Y\) are large (in \(\mathcal U\)) and \(X\setminus Y\in\mathcal K\), then \(\rho(X)\ge\rho(Y)\).
- For \(s\subseteq X\) with \(s\) not large and \(X\) large, and any \(\gamma<\mathfrak c\), some large \(s\subseteq u\subseteq X\) has \(\rho(u)>\gamma\).
- Given fewer than \(\mathfrak c\) sets outside \(\mathcal J\), two disjoint members of \(\mathcal K\) each meet every one outside \(\mathcal J\). This persists on two labeled copies with the ideals imposed on each slice.

## Why it works

Make three families \(A_t,B_t,G_t\), \(t<\mathfrak c\), using distinct infinite bit strings. Test membership of \((m,f)\) by evaluating \(f\) on the length-\(m\) prefix. Any fixed finite set of columns eventually has exactly uniform patterns. Generate \(\mathcal K\) by \(\mathcal J\) and the complements of \(A_t\). The two reserved cells are \(A_t^c\cap B_t^c,A_t^c\cap B_t\). If a set has block limsup density \(\epsilon>0\) and fails on \(q\) indices, choose a failed cell at each. Avoidance has density \((3/4)^q\), hence \(\epsilon\le(3/4)^q\). Only finitely many indices fail per set.

Take all \(G_t\), complements of \(\mathcal K\), and complements of sets almost contained modulo \(\mathcal K\) in infinitely many \(G_t\). For each such exclusion in a finite intersection, prescribe a fresh negative \(G\)-bit. This remains positive modulo \(\mathcal K\). Extend to an ultrafilter. Enumerate its members \(F_\xi\) and take the least \(\xi\) with \(F_\xi\setminus X\in\mathcal K\). For \(\xi\le\gamma\), each large \(F_\xi\cap(X\setminus s)\) is almost contained in just finitely many \(G_t\). Choose an index outside their union and use \(u=s\cup(X\cap G_t)\).

## Limits

CHECKED. A union of \(\lambda<\mathfrak c\) finite sets has size at most \(\max(\aleph_0,\lambda)<\mathfrak c\). No regularity of the continuum is used. The two notions of smallness cannot be interchanged. The construction is nonalgorithmic.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no direct use. Thinning preserves a chosen ultrafilter status, with no control on the Wilson mass of surviving events.
- Infinite matroid intersection (2026-12-28) — PROVED use in §§5–6. Reserve one piece for additions and one for omissions when inserting complementary basis classes. In a proposed independent covering on a double ray, start on the large side of the central bundle. A basis extension sends large incoming labels to the complement of outgoing labels at strictly smaller ordinal rank. Inclusion preserves that descent for the actual assignment, impossible along a ray.
