---
name: Hellinger modulus for adaptive finite studies
does: Read the minimax rate from pairs of admissible probability tables even for a nonclosed relation.
use_when: The observation law is finite and a target may be only partially identifiable.
kind: bound
field: Mathematical statistics
status: proved
checked: Codex checked affinity iteration, empirical-radius constants and the variation obstruction.
source: https://hexagonmath.org/2612.09442v2 §§1–3 Classification and two-sided bounds
found: 2026-12-29
---

## Statement

**PROVED.** Each model in a nonempty relation specifies s ≥ 1 study laws, each on at most K outcomes, and a target in \(\mathbb R^d\), \(d\ge1\). In n ≥ 1 adaptive rounds choose a study and take a conditionally fresh draw. Let R be minimax expected sup-norm error and ω(h) the supremal sup-norm distance between targets for two models with \(\max_j\|\sqrt{P_j}-\sqrt{Q_j}\|_2\le h\). For \(0<h<1/\sqrt n\),
\[
 (1-h\sqrt n)\omega(h)/2\le R\le
 \int_0^\infty e^{-t}\omega(3\sqrt{s(sK+t)/n})\,dt.
\]
For a semialgebraic relation, unbounded targets give infinite risk. Otherwise if ω is positive at every positive radius, \(\omega(h)\sim c h^\alpha\) at zero for rational \(0\le\alpha\le1\), and \(R\asymp n^{-\alpha/2}\). If ω vanishes near zero, observing every study once suffices exactly when each different-target pair has disjoint supports in some study. Otherwise risk lies between two positive exponentially decreasing bounds.

## Why it works

**CHECKED.** History affinity is at least \((1-h^2/2)^n\) by conditioning on the common history. Hence common mass is at least \(1-h\sqrt n\). For the upper estimate use uniform study choices, then fit the empirical joint law within \(0.1/\sqrt n\) of the best Hellinger distance. Sequential binomial conditioning splits n times relative entropy into terms with conditional tails ≤ min(1,2 exp(−z)). Each half-exponential moment is ≤ \(2\sqrt2\), giving \(nH^2\le2.1sK+2t\) except with probability \(e^{-t}\). Triangle inequality and max versus RMS give the stated radius.

**CITED.** Quantifier elimination and semialgebraic growth give the power. If it exceeded one, choose a bounded semialgebraic section over an interval of target values in the closure. It has finite variation V, so some one of k equal steps moves at most V/k, incompatible with a target increment of order 1/k.

## Limits

Take the right limit of ω at zero. Boundary pairs can be missing. I did not check the paper's full binary probability realization or decision procedure.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED · For a fixed finite surrogate, look for indistinguishable local reports with different trace tails. A feasible pair would defeat that inference. The true Wilson family is neither given by these finite tables nor supplied with uniform s,K, so there is no gap bound.
