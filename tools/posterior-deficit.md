---
name: One-sided posterior bounds from partial assignments
does: Converts losses under hard reveals into an expected probability-change bound under arbitrary conditionally independent soft reveals.
use_when: A rare event has lower bounds on all small patterns but no comparable upper bounds.
kind: concentration
field: Decision trees
status: proved
checked: CHECKED by Codex by a randomized mixture of hard reveals and by the tower property
source: https://arxiv.org/pdf/2612.41299#page=13 (§3.3, Lemmas 3.6–3.7, pp. 13–15)
found: 2026-12-26
---

## Statement

**PROVED (abstract form of the block step).** Let independent bits have common bias $\alpha\in(0,1)$ towards one. Write $\beta=\Pr(E)$ for an event of those bits. Assume that fixing any pattern on $s$ coordinates reduces the probability of $E$ by at most $Ls$. For a random transcript $T$ under which the bits remain conditionally independent with biases $\alpha_i(T)$,
$$\mathbb E|\Pr(E\mid T)-\beta|\le
\frac{2L}{\min(\alpha,1-\alpha)}\sum_i\mathbb E|\alpha_i(T)-\alpha|.$$
For a union of $n$ events each of probability $\beta$, independent both before and conditionally after observing $T$, its mean absolute change is at most $(1-\beta)^{n-1}$ times the sum of their mean absolute changes.

## Why it works

**CHECKED.** At each transcript, independently force bit $i$ to one with probability $(\alpha_i-\alpha)/(1-\alpha)$ if its bias rises, or to zero with probability $(\alpha-\alpha_i)/\alpha$ if it falls. Otherwise redraw at the old bias. The expected forced count gives the one-sided bound. The posterior has unchanged mean, so its mean absolute fluctuation is twice its expected decrease. For the union instead use twice the expected increase. Replace all decreases by zero and increase coordinates successively. Each gain is discounted by at least the requirement that all other events fail, giving the displayed upper factor.

## Limits

The redraw represents a conditional distribution, not the actual reveal process. A parity transcript can preserve every individual bias while deciding parity, violating conditional independence. I did not recheck the paper's entire random gate construction.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, untested on conditionally independent link blocks. Try revealing links on a set with no shared plaquette at fixed exterior. Reject if the desired event depends on the unrevealed exterior or worst-case pins cost order one per link. The independent-bit lemma alone has no nonabelian content.
