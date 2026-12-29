---
name: Tail-adapted labels for weighted reconstruction
does: Obtain an absolutely summable synthesis map for a complete family on its bounded-coefficient domain.
use_when: No frame bounds are available and each original vector must receive one finite weight.
kind: construction
field: Hilbert space theory
status: proved
checked: Codex checked column finiteness, inverse norm, geometric tail and domain counterexample.
source: https://hexagonmath.org/2612.07582v1 §§2–5, main theorem and compact inclusion
found: 2026-12-28
---

## Statement

PROVED — Let $(f_n)_{n\ge1}$ have dense linear span in a real or complex Hilbert space, $A>0$, $0<\eta_n<\infty$. There are finite $w_n\ge\eta_n$ and vectors $u_n$ with $\sum\|u_n\|\le A^{-1/2}$. Put $M(x)=\sup_n w_n|\langle x,f_n\rangle|$. Then $M(x)\ge\sqrt A\|x\|$ allowing infinity, and whenever $M(x)<\infty$,
$$\left\|x-\sum_{n\le N}w_n\langle x,f_n\rangle u_n\right\|\le 2^{-N}A^{-1/2}M(x)\qquad(N\ge0).$$
The series converges absolutely and the finite-$M$ space with norm $M$ embeds compactly.

## Why it works

CHECKED — For closed tails $H_n$, the pieces $H_n\ominus H_{n+1}$ have dimension at most one. Give each piece label $n$ and assign distinct labels to a basis of the intersection, so at most two basis vectors share a label. Approximate each basis vector by $g_k=\sum c_{kn}f_n$ using finitely many terms from its labelled tail, within $\delta2^{-s(k)}$, $0<\delta<1$. Total squared error is at most $2\delta^2/3$, hence analysis $U$ by the $g_k$ is invertible with inverse norm at most $(1-\delta)^{-1}$. Column $n$ has at most $2n$ entries. Take
$w_n=\max(\eta_n,\sqrt A\,2^n\sum_k|c_{kn}|/(1-\delta))$ and $u_n=U^{-1}((\overline{c_{kn}}/w_n)_k)$, inner product linear first. Sum the column norms and verify the identity one finite row at a time.

## Limits

The reconstruction domain can be zero. Repeat every basis vector infinitely often with $\eta_n=n$. Each nonzero coordinate forces $M=\infty$. The quantitative tail gives compactness only in the stronger norm. No formal replay.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. Failed as a shortcut to the full-field gap. Even totality plus these weights does not guarantee any nonzero vector in the reconstruction domain. For a proposed family first test bounded weighted coefficients on a dense set of field words.
