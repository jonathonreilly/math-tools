---
name: Absorbing negative coefficients with paths through a hub
does: Turns a signed polynomial matrix into a nonnegative doubled graph when hub paths cover the deficits.
use_when: A sequence of graph operations goes slightly negative only in high degrees.
kind: construction
field: Symbolic dynamics
status: proved
checked: Reader multiplied the block factors, checked truncation and traced the radius condition. No verification of the global conjugacy algorithm.
source: Absorbing negative terms https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000181-shift-conjugacy-decidable/tex/signed.tex#L5-L55 | Interior lemma https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000181-shift-conjugacy-decidable/tex/signed.tex#L57-L75
found: 2026-12-22
---

## Statement

PROVED · Let \(G\in M_n(\mathbb Z[t])\), \(G(0)\) nilpotent. Let \(J\) be all ones and \(J_0\) its row zero with all other rows zero. Let \(m\ge1\), \(g\in t\mathbb Z_{\ge0}[t]\), \(F=gE_{00}+t^m(J_0+J_0^\top)\). Assume coefficientwise
\[
G\ge F-t^{2m}(1-g)^{-1}J.
\]
There is a \(2n\)-vertex graph with nonnegative polynomial adjacency \(A\), nilpotent \(A(0)\), for which \(I-A\) is equivalent by invertible polynomial row and column operations to \((I-G)\oplus I\). In particular it preserves the presentation and determinant.

## Why it works

CHECKED · Put \(g_d=1+\cdots+g^d\) including all intermediate powers, \(Y=t^m g_d J_0^\top,\ Z=gE_{00}+t^m J_0\). Then
\[
T=G+YZ-Y-Z=G-F+t^{2m}g_dJ+t^mg^{d+1}J_0^\top.
\]
Take \(d\) at least the degree of every entry of \(G-F\), so all possible deficits are covered. Set \(A=\left(\begin{smallmatrix}Z&I\\T&Y\end{smallmatrix}\right)\). Its constant term squares to two copies of \(G(0)\). Subtract \(Y-I\) times the upper block row from the lower in \(I-A\). This leaves lower row \((I-G,0)\). Clear the upper left using the right block column, then swap columns and signs. The transpositions and minus signs cancel in the determinant.

## Limits

PROVED · This allows an actual neighborhood in the norm \(\sum |a_k|r^k\), \(0<r<1\), around an integral series \(G_*\ge F\) with nilpotent constant term if \(g(r)>1\) and two successive coefficients of \(g\) are positive. The first positive root \(r_1<r\) of \(g=1\) is simple and alone on its circle. Hence the available coefficients eventually dominate \(r^{-k}\) by the simple-pole expansion. A sufficiently small integral perturbation leaves earlier coefficients fixed. Without integrality the latter step fails. Determinant preservation alone implies no conjugacy.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, untested. Compare negative high-order coefficients in a finite transfer expansion with paths through the trivial representation. Kill the comparison at the first uncovered negative coefficient. Even a successful presentation identity does not preserve reflection positivity or the physical trace.
