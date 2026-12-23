---
name: High moments by repeated trials in one environment
does: Turns an upper bound on successive successes under partial revelation into a tail estimate for the conditional success probability.
use_when: A random environment is reused, a single trial exposes little of it and uniform control over a class of tests is needed.
kind: concentration
field: Conditional probability
status: proved
checked: CHECKED by Codex both by conditioning on the environment and by successively conditioning on the revealed history.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000039-pke-from-circular-shallow-cipher/tex/ideal.tex#L19-L23 (Step 2, many games, and Step 3).
found: 2026-12-22
---

## Statement

**PROVED** in note 39 for a finite random environment. **CHECKED** abstract form. Fix $m\ge1$. In one environment $W$ run $m$ trials whose success events $E_i$ are independent conditional on $W$, each with conditional probability $p(W)$. Let $\mathcal F_{i-1}$ include the preceding success indicators and any **partial** history revealed before trial $i$. Suppose
\[
 \Pr(E_i\mid\mathcal F_{i-1})\le b_i
 \quad\text{on }\bigcap_{j<i} E_j
\]
almost surely for deterministic $0\le b_i\le1$. Then for $u>0$
\[
 \mathbb E p(W)^m\le\prod_i b_i,\qquad
 \Pr(p(W)\ge u)\le u^{-m}\prod_i b_i .
\]
For a family of $H$ tests satisfying the same conditions, multiply the tail bound by $H$. No independence between tests is required.

## Why it works

**CHECKED.** Compute the chance of all successes twice. Full conditioning makes it the moment $\mathbb E p^m$. The smaller histories let us peel off the last success at a cost of at most $b_m$, and so on. On $p\ge u$ that moment pays at least $u^m$ times the event probability. Only histories with all successes need control. For a signed statistic $X\in[-1,1]$ use a trial with $p=(1+X)/2$ and repeat separately for $-X$.

For the source constants $S\ge1$, $m=\lceil4S^4\rceil$, $b_i=(1+1/(2S))/2$, $u=(1+1/S)/2$, one has $b_i/u=1-1/(2S+2)\le1-1/(4S)$. Thus each one-sided tail is at most $e^{-S^3}$. The estimate assumes that the partial-history bound remains true through the last trial.

## Limits

**CHECKED.** The first-trial average alone is useless for powering. If $W$ is a fair bit and every trial succeeds exactly when $W=1$, conditional independence holds, but $\mathbb E p^m=1/2$ for all $m$. The first success makes the next certain. Drawing a fresh environment each time instead estimates $(\mathbb E p)^m$. The source-specific bound on each revealed history has not been checked here.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, untested.** Hold a boundary fixed, resample the interior, and take success to be a specified large influence event. Before seeking a tail bound, compare the one-trial and two-trial probabilities. If sharing the boundary makes the second conditional probability almost one, repetition gives no useful exponent. The pinned-exterior obstruction motivates an averaged test but supplies no partial-revelation estimate, and multiplicity of possible boundary tests can swamp the gain.
- **Random constraint satisfaction (2026-12-22) · ARGUED, untested.** A useful diagnostic for rare instances with unusually large conditional event probabilities. First check the law of the unrevealed constraints after conditioning on prior successes.
