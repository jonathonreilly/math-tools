---
name: Collapsing wrong-support beliefs before minimization
does: Solve sure reachability with a unique active coordinate by retaining one minimum per state and coordinate plus a single losing state.
use_when: Some observed successors may disappear under budget caps but an adversary can always preserve a bad support.
kind: logic
field: Partial-information games
status: proved
checked: CHECKED by the reader, the losing trap, feasibility, empty observations and a variant with prescribed support size.
source: https://arxiv.org/pdf/2612.40230 pp. 4, 13, 20–21, Assumption 1 and Thm. 6
found: 2026-12-26
---

## Statement

**PROVED** Let hidden states, actions and observations be finite. A belief is a set of pairs \((s,u)\) with \(0\le u\le K\) integral vectors of length \(m\ge1\). Each action at \(s\) offers finitely many \((t,o,c)\) with \(c\ge0\) integral independent of \(u\), **at least one with zero cost**. The successor observed at \(o\) contains all \((t,u+c)\) with \(u+c\le K\). Goal and failure sets are disjoint and absorbing with frozen costs. From a nonempty belief the controller must avoid failures and force, in finite time against all nonempty observations, all remaining states into the goal with every remaining vector supported on the same singleton.

Map any belief containing any vector with support size other than one to a losing sink. Else retain just
\[
 d_{s,i}=\min\{\ell\ge1:(s,\ell e_i)\text{ is present}\}
\]
with missing minimum infinite. The winning region is exactly computed on these summaries. For \(n\) states their number is at most \(1+\prod_i(1+K_i)^n\).

## Why it works

**CHECKED** For every action the adversary can follow a zero-cost transition of the offending pair. The support stays wrong forever. This proves the sink reduction even for zero support, which could otherwise be repaired. From an ordinary summary, test \(d_{s,i}e_i+c\le K\) for each finite entry and edge of the chosen observation. If it fails, every larger entry fails. A feasible new coordinate sends this observation to the sink. Otherwise take the incoming minima of \(d_{s,i}+c_i\). The all-infinite summary is an impossible observation, distinct from the sink. Goal, failure and common support read directly from the finite entries. Iteratively add safe summaries with an action whose nonempty successors all win at the previous stage, starting with targets.

**CHECKED** For a common support of size exactly \(r\), the same trap applies to wrong sizes. Keep the minimal vectors on each surviving support by state. Any support increase loses, and coordinatewise domination preserves all remaining feasibility tests. Only \(r=1\) guarantees a single minimum on each support by this reasoning.

## Limits

**CHECKED** If a zero-vector state has only a unit-cost transition to a goal with one available unit, it wins in one step despite the wrong initial support. Thus the zero-cost assumption matters. The sink preserves winning, not all subsequent observations. I did not check the paper's hardness reductions.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) — No direct use seen. A persistent flux label could furnish an obstruction, but the cost-free adversarial continuation has no supplied analogue controlling statistical weights.
