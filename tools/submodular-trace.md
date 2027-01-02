---
name: Extending a prescribed trace in submodular order
does: Lift a dominated interface distribution to all coordinates without increasing any submodular cost.
use_when: Local cut measures must agree exactly on overlaps but only inequalities propagate.
kind: local-to-global
field: Metric embeddings
status: proved
checked: CHECKED by Codex via separation and a three-bit incomparability test
source: https://hexagonmath.org/2612.09501v4 §2.3 pp. 7–8, Lemma 2.2, used in §7
found: 2026-12-29
---

## Statement

PROVED. On subsets of a finite B let \(\sigma\) be a finite nonnegative measure. For \(A\subseteq B\) let \(\nu\) be its pushforward by intersection with A. Write \(\mu\preceq\nu\) for \(\int F\,d\mu\le\int F\,d\nu\) for every real F with \(F(S\cup T)+F(S\cap T)\le F(S)+F(T)\). For a nonnegative measure \(\mu\) on subsets of A with this property there is \(\lambda\preceq\sigma\) on B with trace exactly \(\mu\). Total mass and bit marginals are preserved, and any almost sure implication between bits under \(\sigma\) survives.

## Why it works

Separate the compact convex set of nonnegative extensions from the closed translate of the cone of signed submodular-cost decreases at \(\sigma\). Any functional F bounded above on the translate is submodular by testing the directions \(\delta_{S\cup T}+\delta_{S\cap T}-\delta_S-\delta_T\). Its minimum over extensions is the \(\mu\)-integral of \(f(a)=\min_{S\cap A=a} F(S)\). Unions and intersections of minimizers show f is submodular. Hence the minimum is at most \(\int f\,d\nu\le\int F\,d\sigma\), contradicting strict separation. Both signs of modular functions and the submodular implication-violation bit give the extras.

## Limits

No lower bound on disagreements is preserved. Unit mass on each even three-bit string versus each odd string has equal one- and two-bit marginals. Integrating \(\min(j,|S|)\) gives 3 versus 4 for j=1 and 6 versus 5 for j=2. Neither direction works. I did not check the full minor decomposition or replay §13.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED. Open as a diagnostic for sewing binary centre-flux data. Match the marginals first, then test both truncated cardinalities on three boundary bits. A reversal already kills this order. Even success needs a separate lower bound and control of the continuous conditional weights. No Wilson comparison established.
