---
name: An additive supermartingale for retaining search options
does: Lifts a single-candidate restart value to an unrestricted search bound that is exact with at most one advantage.
use_when: One paid observation changes only one candidate and a fresh replacement is always available.
kind: comparison
field: Sequential decision theory
status: proved
checked: CHECKED by Codex the action inequalities, truncation and equality argument. Scalar policy structure taken from the paper.
source: https://arxiv.org/pdf/2612.41060v1 §4 Lemma 8, Theorem 3 and Corollary 3, pp. 26–28
found: 2026-12-26
---

## Statement

**PROVED.** Infinitely many independent binary types have good prior $\alpha\in(0,1)$ except for a finite multiset $S$ of current posteriors. Conditional observations are independent with common good and bad densities $f\ne g$ relative to a dominating measure. Sampling one costs one. Stopping pays $R>0$ for a good choice and zero otherwise, with fresh choices allowed. Let $W(S)$ be the supremum of expected net reward for nonanticipating rules allowing recall. Let $V(p)$ be the value with one current posterior and free irreversible replacement by a fresh one. Then
$$W(S)\le V(\alpha)+\sum_{p\in S}(V(p)-V(\alpha)).$$
Equality holds with at most one $p>\alpha$, giving $V(\max(\{\alpha\}\cup S))$.

## Why it works

**PROVED** earlier in the paper, $V$ is nondecreasing, flat up to $\alpha$, dominates $Rp$ and satisfies $\mathbb E V(Y_p)-1\le V(p)$ for the next posterior $Y_p=pf/(pf+(1-p)g)$ under the predictive mixture. **CHECKED.** Subtract the baseline once per coordinate. The displayed bound dominates the reward for immediate acceptance. Only the sampled coordinate changes, and its expected increase is at most the cost of one sample. Sampling fresh inserts a zero-credit coordinate first. Backward induction bounds any truncated rule. For integrable sample counts truncating at $n$ changes the expected terminal reward by at most $R\Pr(N>n)$ and the expected cost by the vanishing excess tail. Infinite expected cost cannot help. With only one positive credit, ignoring every other candidate attains the bound in value.

## Limits

Shared unknown parameters can update every candidate. Two positive credits need not be simultaneously redeemable. I did not check the full threshold analysis or simulation.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) — No direct use. Resampling one Wilson link changes the conditional laws of neighboring staples. First test a pair sharing a plaquette, where the unchanged-credit identity already lacks its premise.
