---
name: Weighted elimination that preserves the reduced flag
does: Test an entire filtration using one residue determinant per weight break.
use_when: A deformation matrix factors through the same ordered powers of a uniformizer on both sides.
kind: algebraic
field: Representation theory
status: proved
checked: Codex checked both triangular conjugations, the converse by minors and a failing pivot.
source: https://arxiv.org/pdf/2612.41071v1 pp. 24–26, (5.1)–(5.5), Lemma 5.1
found: 2026-12-26
---

## Statement

PROVED. Over $A=\mathbb C[[t]]$ take coordinate blocks $A^N=\bigoplus_{j=0}^s U_j$ of positive sizes $n_j$, integers $0\le d_0<\cdots<d_s$, $b\ge0$, $C\in GL_N(A)$, $D=\bigoplus t^{d_j}I_{n_j}$ and $M=t^b DCD$. The following are equivalent.

1. Every principal prefix of $C$ ending at a block boundary has nonzero determinant modulo $t$.
2. For each integer $h\ge0$, reduce the submodule $\{v:Mv\in t^h A^N\}$ modulo $t$ in the ambient space. Its image is exactly $\bigoplus_{b+2d_j\ge h}\bar U_j$.
3. The elementary divisor exponents of $M$ are $b+2d_j$ with multiplicities $n_j$.

For the paper's Boolean example on subsets of $[c]$, order by size and take $V_{T,I}=1_{I\subseteq T}$, $Q$ complementation, $C=QV^{-1}\operatorname{diag}(v_T)V$ with unit $v_T$. Complementing the target exchanges inverse weights for direct ones via $QD^{-1}=t^{-c}DQ$ when $D_{II}=t^{|I|}$.

## Why it works

CHECKED. The prefix tests let one eliminate $C=LBU$ without block permutations. Conjugating $L$ by $D$ and $U$ by $D^{-1}$ makes both unitriangular factors identity modulo $t$, so even the source flag is fixed. Dimensions of the flag give the exponents. Conversely a minor of size $l$ pays $bl$ plus its row and column weights and the valuation of the residual minor. At a block break only the two initial segments realize the minimum allowed by (3).

## Limits

CHECKED. With weights $0,1$ and $C$ the swap matrix, $DCD$ has exponents $1,1$ instead of $0,2$ despite the same total order. Leading scalar minors inside a tied block need not be units. The reduction from projective lifts to Boolean lattices and the category equivalences were not rechecked.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, no direct use seen. A formal filtration by coupling order lacks a norm estimate at positive coupling. Testing even a single block for that implication fails under rescaling by a small nonzero constant, which leaves all valuations unchanged.
