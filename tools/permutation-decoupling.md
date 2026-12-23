---
name: Independent draws dominating a random permutation
does: Controls any convex moment of a sum indexed by a uniform permutation by one with independent row choices.
use_when: Each row has its own centered vector or matrix costs and only independence is missing for a concentration theorem.
kind: comparison
field: Probability in normed spaces
status: proved
checked: CHECKED by Codex by counting occupancy partitions and simplifying the conditional factor for all N at least two.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000040-pke-from-secret-sbox-cbc-mac/tex/low-degree.tex#L24-L30 (Making the terms independent).
found: 2026-12-22
---

## Statement

**PROVED** for the matrix norm moment in note 40. **CHECKED** convex form. Let $N\ge2$ and $x_{ij}$ belong to a real vector space, with $\sum_j x_{ij}=0$ for each row. Let $S$ be a uniform permutation of $[N]$ and let $F(1),\ldots,F(N)$ be independent uniform draws from $[N]$. Set
\[
 X=\sum_i x_{i,S(i)},\quad Z=\sum_i x_{i,F(i)},\quad
 c_N=1-(1-1/N)^{N-1}\ge1/2 .
\]
For every finite convex function $\Psi$ on the space,
$\mathbb E\Psi(c_N X)\le\mathbb E\Psi(Z)$. In particular, in any norm and for $p\ge1$,
\[
 (\mathbb E\|X\|^p)^{1/p}\le c_N^{-1}(\mathbb E\|Z\|^p)^{1/p}.
\]
One can center arbitrary entries by their row means. The two random sums need only have the stated marginal laws.

## Why it works

**CHECKED.** Independently of $S$, make a partition of the **rows** by equality of $N$ independent uniform labels. Pick a uniform representative in every block independently and let $r(i)$ be the representative of the block containing $i$. Set $F(i)=S(r(i))$. Conditional on a partition with $k$ blocks, their labels are uniformly distinct. This is exactly the conditional label law of the original independent draws, since all $N(N-1)\cdots(N-k+1)$ assignments were equiprobable.

There is one representative per occupied label, so $\Pr(r(i)=i)=1-(1-1/N)^N=:q$. Each other row has probability $(1-q)/(N-1)$. Conditional on $S$, row centering now gives
$\mathbb E[Z\mid S]=(q-(1-q)/(N-1))X=c_NX$.
Apply Jensen. The factor bound follows from $(1+1/(N-1))^{N-1}\ge2$.

## Limits

**CHECKED.** This is convex domination, not stochastic domination at every threshold. One must propagate the loss through the moment or Laplace transform. For $N=2$, choose rows $(1,-1)$ and $(-1,1)$. The permutation sum has absolute value two surely and the independent one has mean absolute value one. So the uniform factor two cannot be improved for $p=1$. A nonuniform permutation law or a cost depending on several selected columns per summand needs a new coupling.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, no direct use.** A permutation of exchangeable blocks would let one replace a centered additive error by independent choices. Check first whether conditioning on the two boundary slices leaves a uniform permutation. Wilson interactions distinguish neighbouring blocks. Neither the permutation law nor an additive representation of the pressure follows.
- **Combinatorial discrepancy (2026-12-22) · ARGUED, untested.** For a matching constraint on a vector-balancing problem, apply an independent vector moment estimate first. This can give existence by averaging but loses a factor up to two and cannot exploit adaptive sign choices.
