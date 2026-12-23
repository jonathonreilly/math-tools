---
name: Common error spaces for overlapping translated windows
does: Factor all unwanted translates through two small fixed spaces with cost independent of the number of translates.
use_when: Many interfering shifts move strictly uphill for a linear functional chosen for the desired window.
kind: bound
field: High-dimensional combinatorics
status: proved
checked: Codex checked the two-sided split, boundary convention and concentration exponent by hand
source: Note 000067 [§7.2, p. 13, with the geometry in §3.1, p. 6](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000067-pke-from-oil-and-vinegar/pke-from-oil-and-vinegar.pdf)
found: 2026-12-22
---

## Statement

**PROVED** for six products. **CHECKED** for any positive number $h$ of products over any field. Let $d,M,s,t\ge1$, $0<\rho\le1$, $U=\{0,\ldots,M-1\}^d$, and $J\subset\{0,1\}^d$ with pairwise Hamming distances at least $\rho d$. For $a,b\in J$, $1\le i\le h$, fix $t\times s$ matrices $A_{ai}$ and $s\times t$ matrices $B_{bi}$. Let $X_{uv}$ be arbitrary $s\times s$ blocks on $U^2$, extended by zero. Form

$$W(x,y)=\sum_{a,b,i} A_{ai} X_{x-a,y-b} B_{bi}.$$

For each $j\in J$ the matrix with blocks
$$W(u+j,v+j)-\sum_i A_{ji}X_{uv}B_{ji},\qquad u,v\in U,$$
equals $F_j C_j(X)+D_j(X)G_j$, with $F_j,G_j$ fixed independently of $X$, and each inner dimension at most
$$M^d(t+hs)\exp[-\rho^2d/(2M^2)].$$
In particular one pair of left and right projections killing the two fixed spaces removes the error for *all* arrays.

## Why it works

Set $\phi(u)=\sum_\ell(2j_\ell-1)(u_\ell-(M-1)/2)$. Output points with $\phi<-\rho d/2$ are low and input points with $\phi\ge\rho d/2$ high. Each tail occupies at most the displayed fraction by Hoeffding on uniform grid points, using range at most $M$ per summand. For $a\ne j$, $\phi(u+j-a)=\phi(u)+d_H(j,a)$. Every valid shifted input from a nonlow row is high.

**CHECKED.** Charge low output rows first, then low columns on the remaining rows, to coordinate spaces of width $t$ per point. On the remaining rectangle put all terms with $a\ne j$ in the first product. Index its inner blocks by $(i,u')$ with $u'$ high. The fixed factor at $u$ is $A_{u+j-u',i}$ if the index belongs to $J\setminus\{j\}$, zero otherwise. The other factor is $\sum_b X_{u',v+j-b}B_{bi}$. Only $a=j,b\ne j$ remain, handled on the right by the same construction. No union bound over $J$ occurs.

## Limits

Periodic wraparound invalidates the height increment. For the two-sided projection use a left annihilator of $F_j$ and a right annihilator of $G_j$. The retained signal may also vanish. Small rank says nothing about the size or sign of the discarded eigenvalues. No distributional claims or formalization checked.

## Tried on

- **Yang–Mills (2026-12-22) — ARGUED, open for a restricted comparison.** Try a finite grid of boundary representation labels with separated changes on many links. First check that each undesired move increases one common height, with the desired move fixed. A pair of opposite shifts on the same interior support rules this out immediately. Arbitrary Wilson moves include both directions, so a viable application would need a selected family and a separate trace bound for its complement. Uniform grid counting cannot replace the physical weights.
