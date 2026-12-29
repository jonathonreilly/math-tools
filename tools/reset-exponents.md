---
name: Exponent extraction by signed flow balance
does: Recover integer multiplication and a size bound from two types of weighted arrows.
use_when: Only signed marginals agree and a nonzero reset survives.
kind: logic
field: Finite model theory
status: proved
checked: CHECKED by Codex with orbit indicators and cuts for negative exponents
source: https://hexagonmath.org/2612.09588v1 pp. 11–12, Lemma 4.1, balance and extraction
found: 2026-12-28
---

## Statement

**PROVED** (isolated step). Let \(r,t\) be nonzero real numbers with \(|r|\ne1\). A finite signed flow on \(\mathbb R^2\) has equal source and destination measures. Arrows are either steps \((x,y)\mapsto(rx,ty)\) or resets \((u,v)\mapsto(1,1)\) with a common source and nonzero total reset weight. Then \((u,v)=(r^n,t^n)\) for a unique integer \(n\). At least \(|n|\) distinct first coordinates occur at sources of nonzero steps. In particular if \(t=r^m\) the second output encodes \(mn\).

## Why it works

**CHECKED.** Sum destination minus source indicators of the two-sided orbit of \((1,1)\). Steps contribute zero by bijectivity, so resets put their source on that orbit. Now use the set of points with first coordinate in \(\{r^h:h\le k\}\). For each integer between \(0\) and \(n\), including the lower endpoint only, the reset contribution is nonzero. Only steps starting at \(r^k\) can cancel it. This works with negative \(r\) and signed masses. The paper obtains balance by matching both marginals to a diagonal coupling.

## Limits

Zero total reset mass loses the implication. With unknown nonzero status of \(t\), first extract powers in the first coordinate across all gates as in the paper. The encoding of gates as probabilistic studies was not independently verified.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — No use seen. Continuous holonomies lack the isolated nonperiodic orbit and single forced reset.
