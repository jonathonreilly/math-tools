---
name: Recovering positive prefixes from graded support
does: Local rules on degree supports detect the identity among fractions of positive words.
use_when: An action on graded objects preserves enough degree information to read a left divisor.
kind: rigidity
field: Categorical braid actions
status: proved
checked: Codex kernel-checked the abstract implication in Lean 4.37.1, Audit.Rules.detect, using propext, Classical.choice and Quot.sound
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/faithful-categorical-braid-action.html §§5, 7, EJ 2.1 and its linked background proof, rules 1–8
found: 2026-12-28
---

## Statement

CHECKED. Let $s_i$ be injective self-maps of a set $G$, indexed by a graph. Distinct nonneighbors commute, neighbors satisfy $s_i s_v s_i=s_v s_i s_v$. Call $x$ positive if obtained from $e\in G$ by a finite word, including the empty word. Take sets $A_v(x)\subseteq\mathbb Z$ with $0\in A_v(e)\subseteq(-\infty,0]$. Require for all $x$ and distinct $i,v$
$$
\begin{aligned}
A_i(s_i x)&=A_i(x)+1,\\
A_v(s_i x)&\subseteq A_v(x)\cup A_i(x),\\
A_v(x)&\subseteq A_v(s_i x)\cup A_i(s_i x),\\
A_v(s_i s_v x)&\subseteq A_i(x)\qquad(i\sim v).
\end{aligned}
$$
The first rule is required for every $i$, also for a one-vertex graph. If $t$ commutes with all $s_i$, preserves every $A_v(x)$ pointwise as a set of levels, and sends some positive $x$ to a positive point, then $t(e)=e$. For a group with left generators and $t(x)=xb$ this detects $b=1$ whenever $b=a^{-1}c$ for positive $a,c$.

## Why it works

CHECKED. A nonempty word has a highest level $k>0$. At each prefixing step the old maximum survives or rises by one. For a word $s_i z$ attaining $k$ at $v\ne i$, level $k$ must occur at $v$ in $z$, since at $i$ it would rise. Induction gives $z=s_v u$. Commute distant letters. For neighbors the last rule puts $k$ at $i$ in $u$, so induct again and braid $ivi$ to $viv$. This proves left divisibility by the observed letter. Peel it from both $x$ and $t(x)$, cancel by injectivity, repeat. The empty word cannot match a nonempty one.

PROVED. In the [background proof of EJ 2.1](https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/faithful-categorical-braid-action-background.html) the levels come from internal plus cohomological degrees in images of a sum of simples.

## Limits

The invariant must agree after all left contexts, not merely at the base point. The local Lean proof covers the abstract rules above. The construction of the actions, their level rules and the positive fraction property were not replayed. Longer braid relations need different rules.

## Tried on

- Yang–Mills mass gap (2026-12-28) · ARGUED. No direct gap use. The support is unchanged by nonzero rescaling of an operator. It cannot certify a ratio of singular values.
