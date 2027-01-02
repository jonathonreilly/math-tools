---
name: Elimination by a return sweep of quarter turns
does: Eliminate every third term of a range-two anticommuting chain by conjugations that cancel all intermediate triple products.
use_when: An elementary rotation creates extra words and a second rotation can clear their original positions.
kind: algebraic
field: Quantum spin chains
status: proved
checked: Codex counted anticommutations and squared the return generator.
source: https://arxiv.org/pdf/2612.37507v1 pp. 8–13, equations (3.3)–(3.10), Theorem 3.1
found: 2026-12-31
---

## Statement

PROVED. Let $h_1,\dots,h_M$ be Hermitian involutions that anticommute at distances 1 and 2 and commute farther apart. For $H=\sum b_jh_j$ with real coefficients take $3\le m\le M$, $b_{m+1}=0$ (extend by zeros). Start $(c_m,s_m)=(1,0)$. In descending order $i=m-2,m-4,\ldots>0$ form
$$r_i=\|(c_{i+2}b_i,b_{i+1})\|_2,\qquad (c_i,s_i)=-(c_{i+2}b_i,b_{i+1})/r_i,$$
using $(1,0)$ for zero norm. Conjugate successively by $R_i(\theta)=\exp(\theta h_i h_{i+1}/2)$ with cosine and sine $c_i,s_i$. Then conjugate in reverse index order with angles $\pi/2$. Only the chosen pairs change, to $(-s_{i+2}b_i,r_i)$. This deletes position $m-2$. Starting with $m=M$, repeat for $M-3,M-6,\ldots$ while $m\ge3$ to reduce the graph to a path in $O(M^2)$ rotations.

## Why it works

CHECKED. $h_jh_{j+1}$ anticommutes only at $j-2,j,j+1,j+3$. The higher rotation puts part of $h_i$ into $T_i=h_{i+2}h_{i+3}h_i$. The current generator sees two sign changes in $T_i$ and fixes it while rotating its pair to $-r_i h_i$. Lower gates leave both terms alone. Returning first moves $-h_i$ to $h_{i+1}$, then maps $T_i$ to $-h_i$ since $(h_{i+2}h_{i+3})^2=-1$.

## Limits

An occupied $m+1$ produces an uncontrolled word. No periodic extension or verification of the separate charge diagonalization here.

## Tried on

- Yang–Mills (2026-12-31). ARGUED, failed for bare plaquette multipliers. They commute and are not involutions. No direct use.
