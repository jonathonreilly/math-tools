---
name: Splicing state tests across a prefix code
does: Convert exact first-word split tests and a residual computation into graph languages with one extra level of iteration.
use_when: The two halves of a transition can choose witnesses independently and exceptional words can be handled recursively.
kind: logic
field: Formal languages
status: proved
checked: CHECKED by Codex — alignment and the necessity of the end guard by hand
source: https://github.com/openai/math/blob/25d68c071b/preprints/Generalized-Star-Height-at-Most-Three-September-25-2026/article.pdf §2, Split identity, and §§8–10 and https://github.com/openai/math/blob/25d68c071b/preprints/Generalized-Star-Height-at-Most-Four-September-25-2026/Generalized-Star-Height-at-Most-Four-September-25-2026.pdf §§5–7 and https://github.com/openai/math/blob/25d68c071b/preprints/Finite-Monoid-Computations-and-a-Uniform-Generalized-Star-Height-Bound-September-25-2026/Finite-Monoid-Computations-and-a-Uniform-Generalized-Star-Height-Bound-September-25-2026.pdf §§2, 8
found: 2026-12-27
---

## Statement

PROVED. Let $D$ be a prefix code of nonempty words and $D'\subseteq D$. Each $e\in D$ acts by a total map $G_e$ of a finite set $S$. Let $W_{xy}$ be the language of sequences from $(D')^*$ sending $x$ to $y$ under these maps. Assume $P_x,Q_y$ are languages such that any prefix $uv$ of any $w\in D^*$ with $u\in P_x,v\in Q_y$ is exactly the first codeword $e$ and $G_e(x)=y$. For every $e\in D\setminus D'$ and $x$, require $e\in P_x Q_{G_e(x)}$. Then the graph language on $D^*$ is
$$D^*\cap\left(W_{xy}\ \cup\ (\bigcup_i W_{xi}P_i)(\bigcup_{j,i}Q_jW_{ji}P_i)^*(\bigcup_l Q_lW_{ly})\right).$$
All indices range over $S$. With Boolean operations, concatenation and Kleene star, if $P,Q,D$ have star height at most one and $W$ at most $H\ge0$, the displayed test has height at most $\max(2,H+1)$.

## Why it works

CHECKED. From a true boundary the residual factor must consume whole words by prefix comparability. The next $P,Q$ pair must reestablish that boundary by hypothesis. Iterate. Conversely split every nonresidual word and group the runs between them. The star now encloses the suffix of one transition and the prefix of the next.

PROVED. In the height-three application, repeat each kind of offset at least $\mu$ times. The suffix tests candidate origins $t+p-p'$ for actual offset $p$ and proposed offset $p'$. If the true candidate always survives and fewer than $\mu$ ordered unequal pairs pass the exceptional predicate over the entire list, each kind has a copy decoding uniquely. Check the end again at the decoded origin. This allows the second split to use a total table on hypothetical inputs.

## Limits

Checking just full words in isolation is insufficient. For $D=\{a,bb\}$ a spurious split consuming $aa$ could pass inside $aa\in D^*$ while violating the boundary rule. Soundness must include the residual class too. I did not audit the geometric sparsity bounds or all compilation cases.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED · No evident use. Excursions can be concatenated, but the state space of a gauge slice and its accumulated weights are outside these finite Boolean hypotheses.
- Generalized star-height problem (2026-12-27) · ARGUED · A height-two route using one split would need to dispense with the residual recursion or compile the residual tests at height one. The first test is soundness on a prefix extending into the next episode.
