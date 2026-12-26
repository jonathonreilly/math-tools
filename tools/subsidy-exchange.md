---
name: Capped distance exchanges with weighted exceptions
does: Allocate indivisible goods envy-freely with nonnegative subsidies below two plus five times the binary logarithm of the agent count.
use_when: One must keep a tight assignment while adding goods and avoid charging the same bundle too often.
kind: construction
field: Fair division
status: proved
checked: Reader checked distance ties, simultaneous paths and telescoping cost
source: https://arxiv.org/pdf/2612.40813 Theorem 1 and §§3–5, pp. 4–14
found: 2026-12-26
---

## Statement

PROVED. For $n\ge1$ agents, finitely many goods and real set valuations with $0\le v_i(S\cup\{g\})-v_i(S)\le1$ for every absent good, there is a deterministic polynomial value-query algorithm partitioning the goods into $n$ labeled bundles, one per agent, with subsidies $0\le p_j<2+5\log_2 n$. Each agent maximizes her own value plus subsidy at her assigned bundle. Empty bundles are allowed.

## Why it works

Start empty with zero subsidies and label weights $w_j=1$. Maintain $p_j<2+\log_2w_j$. For $k$ goods left take roots with $p_j\ge1$, first adding one to all if none qualify. For each root $x$ and unused good $g$ introduce a sink offer $(B_x+g,p_x-1)$. From each old package draw edges to all packages and offers, of length the current owner's utility loss. Lengths are nonnegative and the own-offer edge costs at most one.

Rank roots by distance **from** them to each offer, with one common tie order. Use the [ordered cycle](ordered-repeat.md) on roots, arrows $x\to r$ labeled $g$. If $k$ is at least the root count, pair roots to distinct goods and follow first choices to a cycle instead. Discard from the root set all skipped roots and double their weights. For each package or offer raise subsidy by its distance from the remaining root set capped at one. Along each chosen shortest path from $r$ to the offer of $x$, shift owners forward. Retain only chosen offers in place of their original labels.

CHECKED. Capped distances satisfy all edge inequalities. Cycle roots survive, so the selected distances are at most one and telescoping forces equality along the paths. Two paths meeting would make the closer or tie-winning root win both sinks by suffix exchange. Thus all moves coexist. Replacements pay the one-unit increase out of the offer discount, retained roots stay fixed, nonroots stay below two, and discarded roots have a doubled allowance.

## Limits

CHECKED. With $b$ assignments, total weight $W$ is unchanged for $k\ge n$. Otherwise $W'/W\le1+4b/k\le((k+1)/(k-b+1))^4$. Hence $W_{\rm final}\le n^5$. This does not settle constant subsidy. I did not audit exact operation counts or a bit model.

## Tried on

- Constant subsidy for arbitrary monotone valuations (2026-12-26), ARGUED. Seek a constant bound on maximum cumulative exception cost. Test repeated rankings that always skip one heavy label before attempting a global amortization. Open.
- Yang–Mills (2026-12-26), ARGUED. No matching or bounded marginal utility structure identified.
