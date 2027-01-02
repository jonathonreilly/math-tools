---
name: Reversing a reflected sum by saving the terminal height
does: Produce a homogeneous bi-Lipschitz bijection between real ℓ¹ and a closed half-space.
use_when: A positive-part recursion loses information at each reflection.
kind: construction
field: Nonlinear Banach geometry
status: proved
checked: Assistant checked both inverse recurrences and telescoped their difference bounds
source: https://arxiv.org/pdf/2612.36990 §3 Lemma 3.1 and Prop. 3.2 pp. 13–14
found: 2026-12-29
---

## Statement

PROVED. For \(u\in\ell^1(\mathbb N;\mathbb R)\) put \(a_0=0,\ w_j=u_j+a_{j-1},\ a_j=(w_j)_+,\ b_j=(-w_j)_+\). Then
\[
 \Phi(u)=(s,v),\qquad s=\lim_j a_j,\quad v_j=w_j-a_{j+1}
\]
is a positively homogeneous bijection onto \([0,\infty)\times\ell^1\), with both Lipschitz constants at most 3 for the sum norm. Given \((s,v)\), take \(a_0=0\) and for \(j\ge1\)
\[
 a_j=\max\{0,\sup_{m\ge j}\sum_{i=j}^m v_i,\ s+\sum_{i=j}^\infty v_i\},\qquad u_j=v_j+a_{j+1}-a_{j-1}.
\]

## Why it works

CHECKED. Forward increments satisfy \(|a_j-a_{j-1}|\le|u_j|\), and \(v_j=-u_{j+1}-b_j-b_{j+1}\). Backward, \(a_j=(v_j+a_{j+1})_+\) with limit \(s\). Two solutions have nondecreasing absolute difference tending to zero. Now \(b_j\le |v_j|\), so the same identity gives summability. For two inputs, \(|\Delta a_j|+|\Delta b_j|=|\Delta w_j|\) telescopes in either direction. Thus \(|\Delta s|+\|\Delta b\|_1\le\|\Delta u\|_1\) and \(|\Delta a_1|+\|\Delta b\|_1\le|\Delta s|+\|\Delta v\|_1\). Use the formula for \(v_j\) and \(u_1=a_1-b_1\) for the claimed constants.

## Limits

PROVED. Normalizing \(\Phi^{-1}(1-\|x\|,x)\) gives a map from the closed ball to the sphere. ARGUED. The telescoping uses the sum norm. I did not verify optimal distortion bounds.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, no direct use. A signed sequence of scale errors would first need absolute summability.
