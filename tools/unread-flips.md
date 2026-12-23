---
name: Sparse differences from unqueried positions
does: Bound correlation with a transcript event by a fourth difference in sparse random directions.
use_when: Two partial transcripts independently certify that they missed two blocks each.
kind: comparison
field: Branching programs and Boolean analysis
status: proved
checked: Codex by hand, checked both directions of transcript invariance and the normalization
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000164-branching-program-time-space/tex/proof.tex#L27-L53 (Sparse flips, steps 2–4)
found: 2026-12-22
---

## Statement

PROVED within the trace argument. Take uniform $x$ on the binary cube and four disjoint blocks of $N$ coordinates. One deterministic adaptive procedure returns sets $U_1,U_2$ of unqueried positions in blocks 1 and 2. Another returns $U_3,U_4$ similarly. Each pair is empty on failure and both sets have the same fixed size $1\le s\le N$ on success. Let $A$ be joint success. For $|F|\le1$ real and integer $m\ge1$ let $d_j$ be the sum modulo two of $2m$ independent uniform coordinate vectors in block $j$, independently across blocks and of $x$. Then
$$|\mathbb E F(x)1_A|\le(N/s)^{4m}
\left(\mathbb E\prod_{\omega\in\{0,1\}^4} F(x+\sum_j\omega_jd_j)\right)^{1/16}.$$

## Why it works

CHECKED. Take independent length-$m$ lists $u_j$ with replacement. Requiring all entries in the corresponding $U_j$ multiplies the event mean by $(s/N)^{4m}$. Flip all listed positions with multiplicity, yielding uniform $w$ independent of the lists. For the first procedure it suffices to undo lists 3 and 4. If either version passes both containment checks, its answers are unchanged by flipping its two unread lists, hence the other passes too. Now check list 2 without list 1 and conversely. The other pair works the same way. Four Cauchy–Schwarz steps, one per omitted list, leave the box product. Independent copies of the lists supply the $2m$ flips after translating the origin.

## Limits

Counting many unread coordinates is insufficient if the selected sets depend on unread values. The loss grows exponentially with list length and a fourth derivative may have bias one. I did not verify the final asymptotic parameters.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested for a signed center expansion under uniform reference signs. Kill on any character alone. Its fourth multiplicative difference is identically one, so the test needs genuinely nonlinear dependence.
