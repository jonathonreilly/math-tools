---
name: Sharing factor width by pruning a tensor tree
does: Construct small-rank ordered measurements while controlling the entire forward absolute row sum.
use_when: Lower entries can be large and a tensor construction has rare expensive rows invisible to a typical-row estimate.
kind: construction
field: Linear algebra
status: proved
checked: CHECKED by Codex · multiplied the blocks, tracked both row lists and verified the height budget
source: https://hexagonmath.org/2612.09593v1 · §3, binary tree width theorem, split, node update and extraction
found: 2026-12-29
---

## Statement

PROVED. For integers \(n,m\ge1,\ 0<p<1,\ 0<\delta<1,\ 0<\epsilon\le1\), put \(\beta=((1/2)^p+(3/2)^p)/2\). Choose nonnegative integers \(a,b\) with \(\beta^a\le\delta\epsilon^p/2,\ \beta^b\le1/2\). There is a real \(n\times w\) matrix \(P\) with absolute row sums one and ternary \(w\times n\) matrix \(Q\) such that \(PQ\) has unit diagonal, entries bounded by one in modulus, and \(\sum_{j>i}|(PQ)_{ij}|\le\epsilon\), with
\[
 w\le\min(n,n/((1-\delta)m)+2^{m(a+4b)}).
\]

## Why it works

Build a balanced tree with \(m\) leaves, storing also a normalized square pair \(BH=I\) on the width indices. All four matrices start as \((1)\). At remaining height \(h\) take tensor powers \(t=a+bh\) of
\[
 D_0=\tfrac12\begin{pmatrix}1&1\\-1&1\end{pmatrix},\
 F_0=\begin{pmatrix}1&-1\\1&1\end{pmatrix},\
 T_0=\begin{pmatrix}1&0\\-1&1\end{pmatrix}
\]
to obtain \(D,F,T\). Stack \(D\otimes P_1\otimes B_2\) above \(I\otimes I\otimes P_2\) for \(P\). Concatenate \(F\otimes Q_1\otimes H_2\) and \(T\otimes I\otimes Q_2\) for \(Q\). Take \(B=D\otimes B_1\otimes B_2,\ H=F\otimes H_1\otimes H_2\). Use lexicographic order within each block.

CHECKED. Rows per width add. Track forward sums \(U\) and absolute row sums \(Z\) of \(BQ\). The only new contribution to left \(U\) and to \(Z\) is a row sum of \(DT\) times a separate-index \(Z_2\). Right \(U\) is inherited by triangularity. Thus bounds \(u,1+u\) on mean \(p\)-powers update by adding at most \(\beta^t(1+u)\) to each, since the split factors are \(1/2,3/2\). At the root \(u\le\delta\epsilon^p\), and summed internal heights are at most \(4m\). Repeat by direct sum until at least \(n/(1-\delta)\) rows, then keep good rows and matching columns in order.

## Limits

At \(p=1\) contraction disappears. Both-sided small row sums are incompatible with such compression below one by diagonal dominance. I did not check the optimization of all asymptotic constants.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED · No direct use on a self-adjoint transfer operator. The construction exploits the uncharged opposite triangle.
