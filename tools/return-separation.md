---
name: Recovering joint returns from a separating diagonal algebra
does: Reconstructs a rooted permutation graph law from individual word return probabilities.
use_when: Single-word traces are known and some fixed-point tests distinguish translated vertices.
kind: rigidity
field: Invariant random subgroups
status: proved
checked: CHECKED by Codex by trace domination and a finite-cycle obstruction.
source: https://hexagonmath.org/2612.08208v1, Section Recovering a law from individual returns, Diagonal tests and the following separating-sequence lemma
found: 2026-12-26
---

## Statement

PROVED. Let $\theta$ be a re-rooting invariant probability on connected rooted Schreier graphs of a finitely generated free group. The colored permutations act by $U_g\delta_x=\delta_{gx}$ on each graph. Take the generated tracial von Neumann algebra, with trace the expected root diagonal. Put $q(g)=P(go=o)$. Suppose a countable family of projections $P_i$ is diagonal on these graphs and also diagonal under the canonical trace identification for **every** law with the same $q$. Suppose the tests $U_g^*P_iU_g$ together distinguish all vertices almost surely for $\theta$. Then $q$ determines $\theta$, and every word’s true fixed-set projection belongs to the algebra.

One available test for $u$ is its spectral projection at 1 if $q(u^m)=q(u)$ for all positive integers $m$.

## Why it works

CITED the tracial GNS construction identifies the named unitaries from all word traces. For word $w$, take the meet over translated tests $P$ of $1-(P-U_w^*PU_w)^2$. These diagonal indicators compare two bits at a vertex and its image. On the reference law their conjunction is exactly fixation. On a competitor it dominates fixation. CHECKED the nonnegative excess has expected root value $q(w)-q(w)=0$, hence vanishes at the root and, by countably many re-rootings, everywhere almost surely. Products and complements recover joint tests. All finite balls follow by comparing word endpoints.

## Limits

The power test excludes every finite orbit of size greater than one. An infinite orbit admits no nonzero invariant square-summable constant. A two-cycle would instead contribute the rank-one average, a nondiagonal projection. Separation alone on the reference without transported diagonality is insufficient for this proof. I did not verify all the paper’s Betti realizations.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED only as an observability test. Exhibit two distinct states indistinguishable by all translated proposed probes to kill that family. Wilson loop expectations are not automatically word-return traces.
- Invariant random subgroups (2026-12-26) — ARGUED test character uniqueness by finding a word with aperiodic translates of its fixed-set indicator. The paper handles special laws. General separation remains a separate input.
