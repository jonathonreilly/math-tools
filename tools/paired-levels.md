---
name: Paired reduction of intervention alphabets
does: Bound the size of a counterexample to identification under a family separation condition.
use_when: Two positive graphical models agree on reported cells but disagree elsewhere.
kind: logic
field: Causal inference
status: proved
checked: CHECKED by Codex by eliminating children and tracking retained cell weights
source: https://hexagonmath.org/2612.09588v1 pp. 2–3, 5–6, Lemma 2.1 and Theorem 1.1
found: 2026-12-28
---

## Statement

**PROVED.** On a finite DAG with \(n\) observed vertices use strictly positive conditional probability tables. Specified alphabets are binary, others finite of any size at least two. A report is a marginal after fixing a set \(J\) by intervention, each intervened coordinate either at a named index or at every index. Include passive reports. Let \(r\) be the largest named index (one-based, default zero), \(s\) the number of distinct intervention sets including the target's and the empty set. Mark all reported vertices and their ancestors. Let \(B\) be the unspecified vertices with a marked child.

If each marked vertex together with its parents meets \(B\) at most once, any two models of equal sizes agreeing on all studies but differing on a target report have a replacement pair with the same agreement and a disagreement at sizes at most \(r+2s(r+2)^{n-|B|}\). Named levels must exist. This is an existential assertion over pairs.

## Why it works

**PROVED.** Replace interventions by independent uniforms and retain the assignment in the joint table. Discard unmarked dependencies. Merge unspecified sinks to at most \(r+2\) levels, isolating the offending cell and named levels. At each \(X\in B\) take one vector per unnamed level, indexed by model, regime and off-\(B\) assignment. Its entries multiply the rows of \(X\) and its children. These factor groups are disjoint. Preserve the vector sum by nonnegative weights with support at most the dimension. Eliminate along a dependence oriented so the witness weight never decreases.

**CHECKED.** Summing the preserved identity over children in reverse topological order leaves just normalization at each parent setting. For an observed surviving level the common weight factors out of the marginal, for an unobserved one the sum is unchanged. Intervention probabilities divide out. Split a sole survivor into two clones if necessary.

## Limits

The original numerical report values need not survive. Interacting free coordinates can destroy the product factorization. I did not audit the entire undecidability reduction.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — No direct use. Separated integration sites still see a growing number of boundary assignments. The dimension bound already grows with the cutoff.
