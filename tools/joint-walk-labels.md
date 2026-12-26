---
name: Simultaneous difference and quotient extraction
does: Convert restricted differences and quotients on a dense graph to two unrestricted bounds on the same large set.
use_when: Two small projections use different group operations and applying separate extraction lemmas risks disjoint good sets.
kind: algebraic
field: Additive combinatorics
status: proved
checked: Codex checked the walk count and reconstructed each internal vertex from either label sequence.
source: https://github.com/openai/math/blob/25d68c071b/preprints/A-Counterexample-to-Rysers-Covering-Conjecture-September-23-2026/paper.pdf §2, simultaneous extraction lemma and the four projective pencils
found: 2026-12-26
---

## Statement

PROVED. For a field $F$, finite $A,B\subset F^\times$, $G\subset A\times B$, let $D=\{a-b:(a,b)\in G\}$, $J=\{a/b:(a,b)\in G\}$. If $n>0,V\ge2$, $|A|,|B|,|D|,|J|\le Vn$ and $|G|\ge n^2/V$, some $S\subset A$ satisfies
$$
 |S|\ge3n/(8V^2),\qquad \max(|S-S|,|S/S|)\le 2^{20}V^{22}n .
$$

## Why it works

PROVED. Set $\tau=1/(512V^8)$. Pairs in $A$ with fewer than $\tau n$ common neighbors occur at most $|A|^2\tau n$ times over all neighborhoods in $B$. At least $n/(2V^2)$ of the neighborhoods have size at least $n/(2V^2)$, by counting edges. Choose such a neighborhood $A_0$ with at most $|A_0|^2/16$ bad ordered pairs. Remove vertices with more than $|A_0|/4$ bad partners. Each remaining endpoint pair now has at least $|A_0|/2$ possible middle vertices in $A_0$ good for both.

CHECKED. This gives at least $n^3/(2^{20}V^{18})$ walks $a,b_1,c,b_2,a'$ per pair, repetitions allowed. Orient all edge labels from $A$ to $B$. Either four differences or four quotients and the initial $a$ reconstruct the walk. Their alternating sum or product with exponents $+1,-1,+1,-1$ determines the endpoint difference or ratio even without $a$. Choose one pair per output and divide the number of available label strings by the walk bound. The pruning depends only on $G$.

PROVED. In projective coordinates, three anchors on the line at infinity in directions vertical, horizontal and diagonal, plus the origin, read out $a,b,a-b,a/b$ on a point $(a,b)$ off the axes. Four small pencils thus supply the lemma's input.

## Limits

CHECKED. A zero coordinate breaks the quotient recovery. The high power of $V$ works well with subpower losses and can lose all information for sparse graphs. I did not verify every pruning step used to find the four anchors.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use seen. Wilson holonomies have no given pair of small, invertible label sets.
- Erdős–Szemerédi sum-product conjecture · ARGUED. This can consolidate two dense restricted-operation estimates when they hold on a common graph. The $V^{22}$ loss makes a polynomially sparse input a poor test.
