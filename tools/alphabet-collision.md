---
name: Alphabet separation by a forced letter collision
does: Construct a language inclusion detecting exactly whether the alphabet has at most a prescribed size.
use_when: A universal inclusion must hold for arbitrary substitutions but fail for a valuation by single letters.
kind: counterexample
field: Formal languages
status: proved
checked: CHECKED by Codex by checking empty factors, exact lengths and zero-length suffixes.
source: https://doi.org/10.5281/zenodo.25652626 §2, Lemmas 2.1–2.3, pp. 3–6
found: 2026-12-26
---

## Statement

**PROVED.** Let $N\ge0$, $L_0,\ldots,L_N$ be arbitrary languages over $\Sigma$, $U=\Sigma^*\setminus\{\epsilon\}$, $U^0=\{\epsilon\}$. Write products in index order, empty product $\{\epsilon\}$. The inclusion
\[
\prod_{i=0}^N L_i\ \subseteq\ U^{N+2}
\cup\bigcup_{i=0}^N\prod_{k\ne i} L_k
\cup\bigcup_{0\le i<j\le N} U^j L_i U^{N-j}
\]
holds for every valuation iff $|\Sigma|\le N$. Only concatenation, union, the unit and its complement are needed.

## Why it works

**CHECKED.** An empty chosen word permits deletion. With no empty factor, one long word puts the product in $U^{N+2}$. Otherwise two letters coincide when the alphabet is small, so earlier language $L_i$ matches position $j$. Conversely assign different singleton letters to every variable. At length $N+1$ the two outer factors of a collision term must both attain minimum length. The forced letter at $j$ is wrong. This includes $j=N$ and the case $N=0$ where no collision terms occur.

## Limits

Expression size increases with $N$. This refutes uniform stabilization across expressions. It says nothing against stabilization for each fixed expression. The formal file was not replayed.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No apparent use. The counterexample depends on freely assigning distinct letters, with no group relations or energy weights.
