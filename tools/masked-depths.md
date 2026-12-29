---
name: Sparse depth witnesses and variable masking
does: Force large equations by retaining many different derivative depths on one side while charging the other side by syntax.
use_when: A single action erases label distinctions but a parallel term can expose many different continuation lengths.
kind: logic
field: Process algebra
status: proved
checked: CHECKED by Codex by independent Lean proof of the masking bound and a counterexample to the prose shortcut
source: https://doi.org/10.5281/zenodo.25655886 §§3–5 pp. 4–9, accompanying source lines 654–699 and 1656–1658
found: 2026-12-26
---

## Statement

PROVED in the supplied argument with the masking correction below. Terms are built from deadlock 0, variables, one prefix a.p, choice p+q and asynchronous interleaving p∥q. A prefix steps to p, choice takes a step of either branch discarding the other, and interleaving retains the other. On closed terms let ≤₀ be universal. Define ≤_{j+1} by the largest simulation contained in the converse of ≤_j. A simulation matches each left step by a right step whose destinations are still related. Write ≡_j for mutual comparison. Size counts all syntax nodes.

For N≥2 let a^k denote a chain of length k ending at 0. Set Ψ=Σ_{i=1}^N a^{2i}, P=a.0∥Ψ, Q=a.Ψ+Σ_{i=1}^N a^{2i+1}. Though P and Q are bisimilar, no equations sound under all closed substitutions for ≡₃ and of size <N on both sides derive P=Q by substitution and congruence. Hence no finite ground-complete basis exists.

CHECKED transferable step. Let D₁(t) collect maximum remaining lengths after one step. In an open term stop descent at a prefix, recurse on both children of choice and parallel, and count one for each exposed prefix or variable, zero for deadlock. If each exposed variable initially has at most one distinct successor depth, then after replacing any subset of variables by 0, the number of distinct successor depths of the whole instantiated term is at most that count.

## Why it works

The witness has N different even successor depths and a special nondeterministic successor Ψ with only odd chain successors. Mark the presence of a top-level parallel summand equivalent to P with both factors live, looking through choices and dead parallel siblings. P is marked and Q is not. The third simulation level forces matched successors to agree at level two. In a parallel decomposition producing Ψ after a step, if both factors still lived, stepping either would force the other to be chain-like. This would make their product chain-like too. Thus the spent factor has depth one. The odd depths in Ψ and the even depths in P constrain exposed variables. For a surviving parallel inside the other factor step each sibling separately to transfer determinism. Parity alone cannot be used through a live sibling.

For a mark coming from a variable, substitute a chain longer than both equation sizes together, setting other live variables to one step. Its successor depth forces that variable to be exposed on the opposite side. For a mark from an actual parallel, keep its variables and zero out the rest. Soundness preserves the N different depths. Unmarked parallel summands under the witness profile are deterministic before masking by the paper's dichotomy. For the depth cover, take unions at choices and at a parallel translate each child's list by the **new** depth of the other child, then concatenate. A prefix costs one regardless of its body. This yields the size contradiction.

## Limits

CHECKED correction to p. 8. A deterministic parallel need not retain one successor depth after masking. Take (a.x + a²)∥a¹ with x=a¹. Its successor depths are 2,2,2. After x becomes 0 they are 1,2,2. The attached file actually calls det_cover_D1, which uses the additive list bound. [Independent proof of that bound and example](../work/MaskedDepth.lean) and [kernel log](../work/mask-1.log). This check concerns the depth recursion. I did not replay the imported benchmark or verify every simulation and congruence lemma.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. No application seen. There is no identified analogue of finitely many rewrite axioms preserving all possible depths.
- Single-action finite-basis questions for weaker simulation equivalences, ARGUED. First check whether successor matching still forces identical derivative-depth sets in the special branch. If the extra simulation level is lost the rigidity step needs replacement.
