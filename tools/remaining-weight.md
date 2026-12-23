---
name: Exponential budget for repeated partial revelations
does: Control the maximum mass and cumulative activity of an adaptive splitting process without paying for its duration.
use_when: Each item can be touched only a few times and each noisy step affects little current mass.
kind: concentration
field: Martingale inequalities
status: proved
checked: CHECKED by Codex from the one-step exponential estimate, keeping the cumulative charge.
source: [126 · one phase, exponential supermartingale](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000126-random-oracle-two-party-computation/tex/short-proof.tex#L182-L221)
found: 2026-12-22
---

## Statement

**PROVED** in the source's mass process. **CHECKED** the following stand-alone form. A finite collection of items starts with deterministic masses $m_v\ge0$ and remaining integer counts $0\le n_v\le k$, $k\ge1$. At each step, using past information, select a set of positive-count items of total mass $h$ and decrease each selected count by one. Either keep their masses or, when $h\le p$ with $p>0$, split them into two classes before tossing one fresh fair coin. Double all masses of the winning class and erase those of the other. Unselected items stay fixed. Arbitrary extra decreases of masses or counts are allowed. Let $m(t)$ be the current total and $S(t)$ the cumulative sum of the pre-step $h$ values. For $0<\gamma\le1$, $\alpha=\gamma/(3k)$ and $b>0$,
$$
\Pr\{\exists t:\ m(t)+\alpha S(t)/2\ge (1+\gamma/2)m(0)+b\}
\le e^{-\alpha b/(2p)} .
$$

## Why it works

**CHECKED.** Set $M=\sum_v m_v(1+\alpha)^{n_v}$, so $m\le M\le(1+\gamma/2)m$ by convexity of $e^{\gamma/3}$ on $[0,1]$. Let $g$ be the selected contribution with decremented counts and old masses. Then $h\le g\le 2h$. The weighted increment is at most $-\alpha g$ plus a fair sign times a predictable difference of absolute value at most $g$. For a noisy step, $g\le2p$. At $\eta=\alpha/(2p)$ the noise has exponential moment at most $e^{\eta^2g^2/2}\le e^{\eta\alpha g/2}$. Thus $\exp(\eta(M-M(0)+\alpha S/2))$ is a nonnegative supermartingale. Stop at the first crossing, first with bounded horizon and then pass to the limit.

## Limits

The two classes share one coin. No choice can depend on its outcome. A deterministic step may handle a large mass, but a random step above $p$ invalidates the compensation. Conditioning on an event of probability $q$ can cost $1/q$. The general statement retains the charge that the source can discard for its maximum bound.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open for a positive expansion.** Use items for terms in a finite sign expansion and counts for unrevealed signs on their supports. Test first whether the reveal is conditionally fair and whether every noisy update has small total activity. In the Wilson law the center sign of a link is generally biased. Even with a fair reference, winding supports can force $k$ to grow with the cutoff. Either loss blocks direct use.
