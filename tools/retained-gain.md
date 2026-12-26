---
name: Truncating gains at the inverse sampling floor
does: Retain a fixed fraction of a small expected gain despite arbitrary dependence between discard decisions.
use_when: Independent proposals may be discarded together, with only a conditional per-proposal loss guarantee.
kind: concentration
field: Randomized fair division
status: proved
checked: CHECKED by Codex by scaling the truncation to the minimum cell probability.
source: https://arxiv.org/pdf/2612.40953v1 §4 Lemma 15, p. 10, Appendix B p. 24
found: 2026-12-26
---

## Statement

PROVED with parameters $m=k/20$, $g=L/16$, $p=K\gamma$, $b=\ell/(2k)$ and a larger cap. CHECKED general form. A finite collection of independent agents each participates with probability $p>0$ and on participating draws one of finitely many labels, each with probability at least $b>0$. Gains $G_{ij}\ge0$ are deterministic functions of agent and label. At least $m\ge1$ agents have conditional mean gain at least $g>0$ if participating. Each positive proposal, conditional on its agent participating and its label, is discarded with probability at most $\epsilon$. With probability at least $1-4/(mpb)-4\epsilon$ the retained gain is at least $mpg/4$.

## Why it works

CHECKED. Cap individual gains at $g/b$ only for the analysis. If a cap is hit in an agent's table, that label alone contributes at least $g$ conditionally. Otherwise nothing changed. The sum $S$ before discards has mean $\Lambda\ge mpg$ and variance at most $(g/b)\Lambda$. Chebyshev bounds $\Pr(S<\Lambda/2)$ by $4/(mpb)$. Expected discarded capped gain is at most $\epsilon\Lambda$ by conditioning on each proposal separately. Markov bounds the probability of losing more than $\Lambda/4$ by $4\epsilon$. The uncapped retained sum dominates.

## Limits

Independence is needed before discards. An unconditional discard probability would allow the rule to erase precisely the rare large gains. The lower bound on label probability matters only on the positive support. No verification of the paper’s full round constants.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, no direct use. A proposed gain from independent trial blocks would need conditional control of rejection given the actual block content. A cutoff-dependent lower floor $b$ with $mpb$ small makes this bound vacuous.
