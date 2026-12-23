---
name: Kernel evaluation with untrusted checkpoints
does: Certify a long partial computation from separately reducible endpoint equalities and an exact length identity.
use_when: A correct executable checker exceeds the reduction budget or its intermediate states are expensive to rediscover.
kind: computation-to-proof
field: Proof engineering
status: proved
checked: CHECKED by Codex by induction and a separate Lean kernel example in work/Checks.lean. Upstream developments not rebuilt.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000015-processor-model/lean/Isa/Kernel/Eval.lean#L19-L42 iter_add, iter_count | https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000002-fast-p521-p384/writeup/14-assurance.md#evaluation-in-leans-kernel §14, Evaluation in Lean’s kernel
found: 2026-12-22
---

## Statement

**PROVED** in 000015, applied in 000002. For a fixed partial step \(f:S\to S\cup\{\bot\}\), set \(F(0,x)=x,\ F(n+1,x)=F(n,f(x))\), propagating failure. If \(F(n_i,x_i)=x_{i+1}\) for every segment, all intermediate states are successful, and \(\sum n_i=N\), then \(F(N,x_0)=x_{\rm last}\), allowing failure in the final segment. Both the starting state and the specification of the final state must be tied to the original claim.

## Why it works

**CHECKED.** Induction on the first length gives the composition law even when the second part fails. Use a fast untrusted evaluator to *propose* intermediate values, then quote each value literally in an equality. Reduce each small equality in the kernel. Compose by the law, using named theorems to avoid unfolding the entire trace at once. A shared prefix can feed many continuations if their start states match exactly. A wrong intermediate state fails at an adjacent equality even when it would converge to the right final answer.

## Limits

The number of steps checked is still \(N\). Large state literals or an expensive single step can dominate. Checkpoints must include latent state such as the input cursor, counters and accumulated errors. Equality of rounded summaries alone needs a separate simulation proof. External parsing, correspondence of a checker to the desired theorem and termination of an unbounded search are separate obligations. Native evaluation is only a source of candidates here.

## Tried on

- **Yang–Mills (2026-12-22) · CHECKED on a toy recurrence only.** Use for exact rational strip certificates or finite lists of interval bounds. Deliberately change the state at a cut and check that the prefix equality becomes false. The local example includes such a negative control. This supports verification only. Without an induction covering unbounded cutoffs, no finite pass supplies the requested seed.
