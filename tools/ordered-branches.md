---
name: Joint priority ordering for rare query collisions
does: Bound simultaneous visits to two prescribed branches using prospective failures outside their union.
use_when: A greedy process stops at the first successful child and naive path counting overwhelms a rare survival probability.
kind: counting
field: Random greedy processes
status: proved
checked: CHECKED by Codex by conditioning on selected priorities and recomputing the fork and exponential costs. No audit of the full embedding count.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Sharp-Terminal-Leave-in-Random-Triangle-Removal-September-25-2026/The-Sharp-Terminal-Leave-in-Random-Triangle-Removal-September-25-2026.pdf §§3–6, especially §4 final product bound and §6 visitation lemma
found: 2026-12-22
---

## Statement

PROVED (visitation estimate in abstract form). In one or two fixed rooted call trees give each child occurrence an independent uniform $[0,1]$ priority. Start all roots at threshold 1. A call scans children in increasing order below its threshold, recursing at each child's own priority and stopping at the first true reply. Return true iff none succeeds. Assume finite lists and almost sure termination. At every nonroot, deleting up to two children, suppose the probability of no successful remaining child before $t$ is at most $2b(t)$, $b(t)=(1+2Dt)^{-1}$, $D>0$, for all $t\in[0,1]$. Success here means a hypothetical child returning true at its priority.

Fix the union of two root-to-node paths in advance. They have $h$ shared steps and arms of lengths $j,k$ (disjoint trees give $h=0$). Put $\ell=h+j+k$, $C=1+2D$, $\mu=\log(C)/(2D)$. Then
$$\Pr(\text{all specified calls visited})\le C^3(2\mu)^\ell/(h!j!k!).$$
Thus if the expected number of candidate patterns before priority sampling for each triple is at most $A D^{-B}(4D)^\ell$, the probability of any visited pattern is at most $A D^{-B}C^{15}$.

## Why it works

CHECKED. Condition only on the selected priority coordinates. At each nonroot all outside candidates before the latest required child must fail. These prospective tests use disjoint subtrees. A fork costs at most $C$ since $b(\max(u,v))\le Cb(u)b(v)$. At most two missing first-step weights cost $C^2$. Integrate the resulting product on each decreasing segment separately, dropping intersegment order. Each length $d$ gives $\mu^d/d!$. Summing three exponential series gives $e^{24D\mu}=C^{12}$.

PROVED application. A triangle candidate tests both other edges together in one ordered list. In the independent unfolding the two no-success probabilities multiply, giving the needed square after deleting at most two factors. Couple a finite priority to its first exposure, charging any repeat even in an unvisited part of an exposed list. The paper counts an extra edge in a two-path witness with $B=50$, plus a separate root overlap term.

## Limits

No conditioning on actual visits. Reused clocks or testing sides sequentially can destroy the product bound. Obtaining the pattern count is a separate geometric job.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No direct use seen. Wilson plaquette factors do not provide independent descendant clocks or a first-success rule. A proposed greedy polymer construction fails this test if two off-path subtrees share even one unconditioned link.
- Random greedy design completion (2026-12-22) · ARGUED · For sharp terminal leaves of larger clique removals, first count overlaps sharing multiple edges. The power saving must exceed the cost of all forks. Untested.
