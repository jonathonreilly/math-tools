---
name: Concentration on histories compatible with an event
does: Control the mean score conditional on a hidden environment using drift only on prefixes still compatible with a good event.
use_when: Conditioning on the good event would destroy the distribution needed for the drift estimate.
kind: concentration
field: Probability
status: proved
checked: CHECKED by Codex by conditional exponential moments and a two-point example separating joint and conditional bounds.
source: [125 · concentration lemma](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000125-sfe-without-ot-oracle/tex/tools.tex#L94-L109)
found: 2026-12-22
---

## Statement

**PROVED.** Let $O$ be a random environment and $A\in\sigma(O)$ of positive probability. Let discrete histories $h_0,\ldots,h_K$ generate an increasing filtration $\mathcal F_i$, and $s_i\in[-1,1]$ be $\mathcal F_i$-measurable, $1\le i\le K$. Suppose $\mathbb E[s_i\mid\mathcal F_{i-1}]\ge\rho$ whenever $\Pr(A\mid\mathcal F_{i-1})>0$. For $K\ge1$, $\gamma>0$,
$$
\Pr\left(A\cap\left\{\frac1K\sum_{i=1}^K\mathbb E[s_i\mid O]\le\rho-\gamma\right\}\right)
\le e^{-K\gamma^2/2}.
$$

## Why it works

**CHECKED.** Replace $s_i$ by $\rho$ on prefixes where the conditional probability is zero. These replacements are predictable, and affect no paths in $A$ except a null set. For the modified scores $s_i'$ iterate Hoeffding's lemma to get $\mathbb E\exp(\gamma\sum_i(\rho-s_i'))\le e^{K\gamma^2/2}$. On the event in the display, conditional Jensen given $O$ bounds the conditional exponential moment below by $e^{K\gamma^2}$. Markov finishes. The hidden environment need not be revealed by the histories.

## Limits

The probability is joint. Dividing by $\Pr(A)$ can remove all gain. Take $K=1$, trivial initial history, a fair sign $O=s_1$, $A=\{O=-1\}$, $\rho=0$, $\gamma=1$. The conditional failure probability is one although the joint probability is only $1/2$. No claim about the rest of the note is used.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** Let $O$ be an exterior field, $A$ a regular exterior event and scores be bounded losses of a fixed observable under successive block redraws. Try proving drift under the original law up to the first incompatible prefix. Stop if any compatible pin forces smaller expected loss, or if the cost of $A^c$ and a union over observables overwhelms the exponential gain. This controls typical environments, without a worst-boundary guarantee.
