---
name: Matching representation of a penalized path and cycle cover
does: Express the best degree-two packing with an endpoint penalty as a maximum-weight matching and expose an edge increment through free ports.
use_when: Closing one long path changes the original objective extensively and one needs a local partition-function ratio.
kind: comparison
field: Random graphs and combinatorial optimization
status: proved
checked: Codex checked the gadget, term count and edge-insertion formula including the joint moment.
source: https://arxiv.org/pdf/2612.40658#page=6 §§2.2–3.2, Lemmas 3.1–3.2, pp. 4–7
found: 2026-12-26
---

## Statement

**PROVED.** On a finite simple graph \(G\) maximize occupied vertices minus \(2K\) times the number of nontrivial path components over edge subsets of maximum degree two, obtaining \(F_K\), \(K\ge2\) integral. Choose \(M>K+2,\ \beta\ge1\). Create two ports per vertex with joining edge of score \(2K-1\). For each edge \(uv\) create two new vertices, one at each end, joined with score \(2M\). Join each new vertex to both ports at its end with score \(M+K\). Let \(Z\) sum \(\exp(\beta\,\text{total score})\) over matchings, including empty. For \(n\) vertices and \(m\) edges,
\[
 0\le\beta^{-1}\log Z-2Mm-(2K-1)n-F_K
 \le(n+5m)\log(2)/\beta .
\]
In the matching law let \(Y_u\) count unmatched ports at \(u\). Adding a missing edge \(uv\) multiplies \(Z\) by
\(1+e^{2\beta M}+D E(Y_u+Y_v)+D^2 E(Y_uY_v)\), \(D=e^{\beta(M+K)}\).

## Why it works

**CHECKED.** In an optimum one active end alone is improved by using the central edge. With both ends active, gain \(2K\) relative to the central edge. Every occupied vertex loses its port edge once. Degree one thus pays \(1-K\) and degree two earns 1. Every allowed packing lifts, and at most \(2^{n+5m}\) matchings are summed. For insertion, fix the old matching and count the zero-, one- and two-end extensions. The last count is a product before expectation.

## Limits

The error is extensive. One needs a separate uniform estimate when \(K\) grows, see [the threshold argument](threshold-drift.md). In the random graph application local convergence precedes zero temperature, followed by removal of the penalty. Sprinkling uses windows near the path ends, giving quadratically many candidate joins at a linear trimming cost. I did not audit the full convergence proof.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, failed for an immediate Wilson expansion. A degree-two graph has at most two active ports and positive matching weights. Branched representation surfaces violate the first restriction. Replacing the joint insertion moment by a product would assume the needed decorrelation.
