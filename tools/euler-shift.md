---
name: Hadamard shift along an Euler tour
does: Build a unimodular bounded-entry matrix with a long amplifying inverse.
use_when: A large nilpotent shift is needed but individual entries must be small integers.
kind: construction
field: Matrix games
status: proved
checked: CHECKED the determinant and bilinear inverse witness in the adapted basis
source: https://hexagonmath.org/2612.05818v1 §3.1 p. 6, Lemma 2.2 pp. 5–6
found: 2026-12-22
---

## Statement

PROVED. For a normalized Hadamard matrix of order $r\ge4$ (orthogonal sign columns, first row and column all ones) and integer $q\ge1$, set $s=r(r-1), b=qr/2$. There is an $(r^2+r)$-square integer matrix $A$ with entries in $\{0,1,q\}$, $|\det A|=1$ and $\max |(A^{-1})_{ij}|\ge b^{s-1}/r$.

## Why it works

Take a directed Euler tour of the complete loopless digraph on $r$ groups. Assign distinct nonconstant Hadamard columns to the departures of each group. Extend them by zero outside the departing group to form $h_0,\dots,h_{s-1}$ in tour order. Start with $I_{r^2}$ and for $i<s-1$ insert $(q/2)(J-\hat h_{i+1}\hat h_i^t)$ in block (next group, current group), hats dropping padding. No block repeats. Border this matrix by columns copying constants into each group and rows reading each first coordinate, with zero corner.

In the ordered basis of departures, constants, pins the top diagonal block is $I-bS$ for the forward shift with last image zero. Top right is zero. The remaining diagonal block is $\begin{pmatrix} W&I\\I&0\end{pmatrix}$, of determinant $(-1)^r$. Hence $h_{s-1}^tA^{-1}h_0=rb^{s-1}$ sums $r^2$ signed entries.

## Limits

The large entry does not by itself give a fully mixed equilibrium. The article separately borders and coordinates the signs of both inverse solutions. I did not check the all-ranks construction or order approximation.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. Failed as a model for a positive self-adjoint transfer operator. The amplification uses a nonnormal shift. A direct use is extremal inverse entries for binary matrices.
