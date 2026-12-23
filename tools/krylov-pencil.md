---
name: Krylov reduction of a stacked pencil
does: Convert a rational invariant subspace into a constant row and column compression with a dimension saving.
use_when: A rank pivot gives a two-variable pencil and identities annihilating every Krylov iterate.
kind: algebraic
field: Matrix spaces and noncommutative rank
status: proved
checked: CHECKED by Codex — verified support preservation, termination and the compression dimension inequality.
source: https://hexagonmath.org/2612.05724v1 — §2, Krylov compression lemma, proof parts 1–2
found: 2026-12-22
---

## Statement

PROVED (first stage). Over an algebraically closed field $k$ let
$$Q(t,x,y)=\begin{pmatrix}tI_r+P&B\\ C&0\end{pmatrix}$$
have homogeneous linear pencil blocks in $x,y$ of compatible sizes and $CP^jB=0$ for all $j\ge0$. Over $k(x,y)$ put $\mathcal K=\sum_{j\ge0}\operatorname{im}P^j B$. Constant row and column operations yield a cover by $p$ rows and $q$ columns (all entries elsewhere zero) with
$$p+2q\le2r-\dim\mathcal K.$$
It suffices to check $0\le j<r$ by Cayley–Hamilton.

## Why it works

Keep pivot coordinates $S$ supporting $\mathcal K$, initially all. Stack $P_{S^c,S}$ above $C_{*,S}$. CHECKED. This kills the restricted subspace because $P\mathcal K\subseteq\mathcal K$. Use the Kronecker form (CITED) of this binary pencil. Implement its constant column change by conjugation on $S$, preserving $tI$. Coordinates of regular and left-singular blocks vanish on the subspace. Remove them and rebuild the stack. Use the row change only to detect zeros until termination.

After at most $r$ rounds of deletion, only right-singular blocks and zero columns remain. For $s=|S|$ and final rank $h$, constant row operations concentrate the stack in $h$ rows. $B$ vanishes outside $S$. Cover $r-s$ pivot columns and $s+h$ rows. Since $\dim\mathcal K\le s-h$, the bound follows.

## Limits

A rational change of variables alone would not give a constant compression. More than two pencil variables lack this Kronecker step. The second reduction and bilinear syzygy estimates were not verified.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. No direct use. A linear pencil in two commuting parameters is missing. A natural application is the extremal noncommutative-to-commutative rank ratio in small-dimensional matrix spaces.
