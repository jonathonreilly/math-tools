---
name: A two-term factorization of matrix-valued equality
does: Realize a large array of Kronecker deltas times an identity by two rectangular products in opposite orders.
use_when: An ordinary one-sided factorization has to pay for every label and a reversed product is allowed.
kind: construction
field: Linear algebra
status: proved
checked: Codex checked the overlap count, unique witness and extension to subtraction by hand
source: Note 000068 [Lemma 20.3 and equation (20.4), p. 71](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000068-pke-from-plain-minrank/pke-from-plain-minrank.pdf)
found: 2026-12-22
---

## Statement

**PROVED** with addition over $\mathbb F_2$. **CHECKED** with subtraction over any field. For integers $1\le q\le d$, $\omega\ge64d^2/q$, set $N=2^\omega$, $R=2^{\omega+q}$. There exist binary matrices $B_v,C_v$ of shape $N\times R$ and $A_v,D_v$ of shape $R\times N$ indexed by $v\in\{0,1\}^d$ such that
$$B_v A_w-C_w D_v=1_{v=w}I_N.$$
By contrast the single product would require inner dimension $\ge 2^d N$ by flattening the block identity.

## Why it works

First take $\omega=md$ by rounding down, tensor with an identity at the end. In $d$ groups of $m$ positions choose one position per group independently for each label $a$, giving $J_a$. For $a\ne b$ the expected $4^{|J_a\cap J_b|}$ is $(1+3/m)^d\le e^{q/21}\le2^q$. Fix a choice with the sum over ordered distinct pairs at most $4^d2^q$.

Index $N$ rows by $(a,x)$ with $x$ the bits outside $J_a$. Row $(a,x)$ of $B_v$ selects the word obtained by filling $J_a$ with $v$ in group order. Take $A_w=B_w^t$. Within the same label the result is exact. Across labels $a\ne b$, equality of two filled words factors in the opposite order.

**CHECKED.** An intermediate index is $(a,b,y)$ where $y$ records the common word on $J_a\cap J_b$ and outside $J_a\cup J_b$. The left factor checks consistency of $x,w,y$ where specified, the right checks $x',v,y$. On a position in just one set only one of these two checks needs to compare a label with a supplied bit. On the other positions $y$ enforces agreement uniquely. There are $2^{\omega-2d}4^{|J_a\cap J_b|}$ such indices per ordered pair. Sum and pad to $R$ to get $C_w,D_v$. Subtract to remove the off-diagonal blocks.

## Limits

This trades a huge identity dimension for a small aspect ratio. The two middle factors use opposite labels. Neither positivity nor a small operator norm is guaranteed. The source's surrounding applications were not checked.

## Tried on

- **Yang–Mills (2026-12-22) — ARGUED, untested.** A matching of two seam labels could be expanded before taking a signed trace. Reject if the argument needs positivity term by term or pays the auxiliary dimension in the trace. No direct gap estimate seen.
