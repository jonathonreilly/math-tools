---
name: Packing self-sufficient blocks across two capacity margins
does: Obtains a deterministic assignment deficit and a dependence-free asymptotic guarantee by rounding both sides in one unit.
use_when: Individuals require a minimum number of peers but all eligible groups can use any destination.
kind: construction
field: Combinatorial optimization
status: proved
checked: Codex checked the greedy packing identity and expectation bound without independence
source: https://arxiv.org/pdf/2612.36868v1 §§6.1–6.3, Lemmas 2–3 and Theorems 5–6, pp. 9–12
found: 2026-12-28
---

## Statement

PROVED. Let \(n\) unit-value users form \(Q\) disjoint cliques. Each may be unassigned or sent to any one of \(m\) activities of nonnegative integer capacities \(S_j\) totaling \(T\). User \(i\) needs at least \(b_i\) other members of its clique there, where \(b_i\) is a nonnegative integer independent of activity. For integer \(L\ge1\) discard the \(H\) users with \(b_i\ge L\). Write \(C\) for the sum of remaining clique sizes modulo \(L\) (take each remainder separately), \(R=\sum_j(S_j\bmod L)\). Packing full blocks gives
\[
 A=\min(n-H-C,T-R),\qquad 0\le OPT-A\le\max(H+C,R).
\]

## Why it works

Each block supplies its own \(L-1\) peers. No compatibility constraints remain, so match blocks to slots until one side runs out. Compare with \(\min(n,T)\).

CHECKED extension. For arbitrary dependence,
\[
 \mathbb E(OPT-A)/n\le n^{-1}\sum_i\Pr(b_i\ge L)+(Q+m)(L-1)/n.
\]
If \(Q+m=o(n)\), take \(L=\lceil\sqrt{n/(Q+m)}\rceil\). Vanishing mean tail at this scale suffices for convergence in mean and probability. This includes the paper's uniform geometric tails.

## Limits

Relative convergence needs additional scale information, e.g. optimum at least \(cn\) with high probability for fixed \(c>0\). Activity-dependent thresholds or missing routes break the minimum formula. I did not check hardness reductions.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. No use seen. This charges an error per group and only gives a vanishing density. The pressure target needs absolute control after subtracting the bulk.
