---
name: Entropy fingerprints with endpoint, pair and color caps
does: Encode conflict-free families with a short record and cover the residual by exceptional endpoints, pairs or colors.
use_when: Supersaturation survives capped changes of law but uniform counting on residual families is unreliable.
kind: counting
field: Extremal graph theory
status: proved
checked: Codex rederived the entropy budget, replay, shared pair price and strict weighted terminal bounds.
source: https://github.com/openai/math/blob/25d68c071b/preprints/A-counterexample-to-Hadwigers-conjecture-September-23-2026/paper.pdf §3, entropy minimizers and terminal cuts | https://github.com/openai/math/blob/25d68c071b/preprints/A-counterexample-to-the-Colin-de-Verdiere-chromatic-conjecture-September-23-2026/paper.pdf §16, resource prices, colored terminal cover and fingerprints
found: 2026-12-26
---

## Statement

PROVED in the sources' parameter ranges. CHECKED finite form extending the library entry. Let $\pi>0$ be a probability on finite $\Omega$, $M,B\ge1$, $0<\epsilon<1$. A simple conflict graph has vertices $U\subseteq\Omega^2\times[q]$. Suppose every probability $\rho$ supported there with endpoint marginals $\le M\pi$, pair projection $\le B\pi^2$ and each color mass $\le\eta$ ($0<\eta\le1$) has conflict probability $\ge\epsilon$ for two independent draws.

Each independent set $I$ has a fingerprint $F\subseteq I$ of size at most
$$L=1+\left\lceil\frac{\log(qB)}{-\log(1-\epsilon)}\right\rceil$$
determining sets $S\subseteq\Omega,E\subseteq\Omega^2,C\subseteq[q]$ with
$$M\pi(S)+B\pi^2(E)+\eta|C|<4.$$
Every element of $I$ meets $S$ at an endpoint, belongs to $E$ as a pair, or uses a color in $C$. At most $(|U|+1)^L$ outputs occur. In the uncolored version ($q=1$, omit the color constraint) omit $C$ and replace 4 by 1.

## Why it works

PROVED. While a residual family supports a feasible law minimize entropy relative to $\pi^2$ times uniform color. Select a vertex of maximum neighborhood mass, with deterministic tie breaking. If in $I$, record it and delete its neighbors, otherwise delete just it. Recorded vertices stay isolated, so the set of records determines replay. Every surviving feasible law $\nu$ costs at least $D(\nu\|\rho)$ above the old minimum at $\rho$ by the directional derivative. A missing feasible support point would give derivative $-\infty$. After a record, conditioning on the surviving set gives an increase of at least $-\log(1-\epsilon)$. Entropy is at most $\log(qB)$. Allow the last deletion to destroy feasibility.

CHECKED. At termination each triple consumes one unit each of four resources, with separate endpoint capacities, one pair capacity shared across colors and one color capacity. Separate their convex load hull from the box below capacity. The closest-point difference is nonnegative and normalizes to prices charging every object at least one with total capacity cost below one. Take resources priced at least $1/4$, merging the endpoint sets. Their combined capacity is strictly below four. Without colors, a source–left–right–sink network with these capacities has max flow below one. A minimum cut gives the stronger cost by merging cut endpoints and keeping cut pair arcs.

## Limits

PROVED bipartite variant. On each of two finite sides fix a positive reference and a compact convex set of laws with density at most $B_i$ relative to it. Suppose every feasible product gives cross-conflict probability $\ge\epsilon$. For $I,J$ with no conflicts between them, restrict laws to the current residual sides. Use the sum of entropies. Pick the heaviest opposite neighborhood over both sides. If its vertex belongs to the corresponding target set, record that vertex and delete its opposite neighbors. Otherwise discard just the vertex. Record the side too. Stop at infeasibility on either side, replacing $\log(qB)$ by $\log(B_1 B_2)$. The terminal cover depends on the particular constraints. For the uncolored cut put capacity $M\pi(x)$ from the source to left $x$ and from right $x$ to the sink, and $B\pi(x)\pi(y)$ on every surviving pair $(x,y)$. A unit flow is exactly a feasible law. A cut of capacity below one pays for left endpoints on the sink side, right endpoints on the source side and uncovered crossing pairs. I did not verify the sources' full frame supersaturation arguments.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Open as a diagnostic. Partition bridge endpoint pairs and label a possible local transport change. A conflict should force variance gain by a noncommuting swap. Test for a feasible law supported on nearly commuting pairs, including its color and pair caps. If one survives with arbitrarily small gain the premise fails. A small exceptional set must also carry little squared observable mass.
- Graph minors (2026-12-26) · ARGUED. Use the color budget to prevent all forced conflicts from lying within one class of branch sets.
