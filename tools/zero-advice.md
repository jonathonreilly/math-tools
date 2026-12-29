---
name: Exact repetition by zeroing latent contributions
does: Extracts independent untouched questions from a joint experiment whose observable sums overlap.
use_when: The strategies can be reconstructed locally once a random subset contributes no advice, with question-independent probability.
kind: local-to-global
field: Parallel repetition and probability
status: proved
checked: Codex checked conditioning, uniformity of the sum and the generating function, without redoing the cited repetition theorem
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Perfect-completeness-for-2-to-1-games-September-23-2026/paper.pdf §7.2–7.4, exact law, reconstruction and clean repetition, §2.1 for the cited bound
found: 2026-12-26
---

## Statement

**PROVED.** Conditional on a fixed independent exterior, let $n$ children carry independent tuples of iid edge records from a finite projection game of law $\mu$. Predesignate one record in each. Mark children independently with probability $\beta$. In a marked child $C$, independently sample $T$ uniform latent summands in a binary space $B_C$, and $\ell_D$ independent uniform rows in $H_D$ at every internal node $D$ of its subtree. Assume conditional independence over children and dimensions independent of the edge records when marked. Call the child clean if marked with all these variables zero. Its probability is
\[
 p_C=\beta\,2^{-T\dim B_C-\sum_{D\preceq C}\ell_D\dim H_D}.
\]
Expose the exterior, clean set, all nonclean data and the nondesignated records in clean children. The remaining records have exactly product law $\mu^{\otimes k}$ for $k$ clean children.

Suppose a favorable event implies success on all those records in a fixed projection game of value $\le1-g$, $0<g<1$, by strategies reconstructible from public data, independent tapes and each player's own remaining questions. Then the event has probability at most $\prod_C(1-p_Cg^2/16)$ for the fixed exterior. In the paper $B_C$ is the projected child product space and the game uses [odd lists](odd-lists.md). For $g=1/2$, $p_C=n^{-2/3}p_0$, this is at most $\exp(-p_0 n^{1/3}/64)$.

## Why it works

**CHECKED.** Sum the independent uniform summands by the surjection from their external direct sum onto the actual sum. All fibers have equal size even when summands overlap. Requiring zero **separately** preserves independence across children. The factor $p_C$ is constant in every designated record, so cancels from its conditional density. For each exposed record use the **CITED** Dinur–Steurer projection-game bound $(1-g^2/16)^k$ and average using independent flags.

**PROVED** local reconstruction in §7.3. Substitute zero in each player's own domain. Addition and multiplication of functions ignoring the hidden arguments cannot restore dependence. Drop unused slots. Run each original decoder with exactly its prescribed inputs and reference law, even if more information became public. Complete the strategies on bad inputs by defaults. Success is an event inclusion, never another conditioning step.

## Limits

Conditioning on a zero total can correlate summands. Dimensions depending on the hidden question bias the retained law unless the actual selection probabilities are equalized. A probability going to zero too quickly as $n$ grows prevents amplification. No common exact zero atom is available for generic continuous rows.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, failed for directly zeroing continuous link variables. Haar draws hit the identity with probability zero. A discrete expansion would need a positive, boundary-independent inactive weight uniform in the cutoff.
- Unique Games Conjecture (2026-12-26) — ARGUED, untested. Try to expose advice in a repeated verifier without leaking paired questions. First compare the exact clean probabilities for two different questions.
