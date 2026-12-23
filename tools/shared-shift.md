---
name: Reusing a local perturbation across block contractions
does: Evaluate all changes of blocked triangle contractions with three rectangular products and a local final sum.
use_when: The same perturbation is added inside every block and only one free local index must be retained.
kind: computation-to-proof
field: Algebraic complexity
status: proved
checked: Codex checked the telescoping order and all three rectangular dimensions by hand
source: Note 000077 [Definition 8.7 and Lemma 8.8, p. 12, Lemma 9.1(b), p. 15](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000077-key-agreement-from-triangle-detection/key-agreement-from-triangle-detection.pdf)
found: 2026-12-22
---

## Statement

**PROVED** in characteristic two. **CHECKED** for an arbitrary commutative ring. Write $v_i=(b_i,x_i)$ with $B_i$ blocks of size $s_i$, $N_i=B_i s_i$. For three pair tables consider every
$$C(b_1,b_2,b_3,x_1)=\sum_{x_2,x_3}A_{12}(v_1,v_2)A_{23}(v_2,v_3)A_{31}(v_3,v_1).$$
Add to each table $U_{ij}(x_i,x_j)$, independent of block labels. All increments in $C$ can be computed with three matrix products of shapes $(m,k,n)$ meaning $m\times k$ by $k\times n$,

$$ (s_1,s_2,B_2N_3),\quad (s_1,s_3,B_3N_2),\quad (N_1B_2,s_2,s_3),$$

plus $O(B_1B_2B_3(s_1s_2+s_1s_3+s_2s_3))$ ring operations. The third product can instead have shape $(N_1B_3,s_3,s_2)$.

## Why it works

Telescope one factor at a time. Each term has one designated perturbation and two ordinary tables, possibly already updated. For $U_{12}$ first multiply it by the table indexed by $x_2$ and $(b_2,v_3)$. This result is reused for all $b_1$. Sum against the remaining table over $x_3$. For $U_{31}$ exchange roles of 2 and 3. For $U_{23}$ flatten the other factor with row $(v_1,b_2)$ and column $x_2$, multiply by $U_{23}$ and reuse for all $b_3$.

## Limits

This computes a difference, with no smallness guarantee. The saving disappears if perturbations depend on all blocks. Uniform shifts over a finite field make each fixed block uniform but the blocks remain correlated. The source's complexity hypotheses were not assessed.

## Tried on

- **Yang–Mills (2026-12-22) — ARGUED, untested.** Useful only for computing a repeated perturbation in a finite tensor truncation. Check whether the same perturbation survives the block-dependent boundary weights. If it changes with every block the saving disappears. No direct gap implication.
