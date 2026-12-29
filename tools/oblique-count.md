---
name: Oblique occupation counts as entanglement witnesses
does: Convert suppressed fluctuations of a non-Hermitian collective count into a negative direction of a pair partial transpose.
use_when: A permutationally symmetric tensor has fixed populations in linearly independent but nonorthogonal modes.
kind: bound
field: Quantum information
status: proved
checked: CHECKED (Codex) by contracting the swap explicitly, testing a state with only permutation invariance and rederiving the variance bound.
source: https://github.com/ElBumdeminGo/dicke-particle-loss/blob/597d0ac805360dcfb2e50bcb942f25f2fe81c646/note.pdf pp. 1–3, Thm 1, eqs. (1)–(5)
found: 2026-12-28
---

## Statement

PROVED. Let $\rho$ be a density matrix supported in $\operatorname{Sym}^N(\mathbb C^d)$, $N\ge2$, with one- and two-site marginals $\rho_1,\rho_2$. For any nonzero matrix $B$, $G=\sum_i B_i$ acting sitewise,
$$
\lambda_{\min}(\rho_2^{T_2})\le
\frac{\operatorname{Tr}(\rho G^\dagger G)/N-\operatorname{Tr}(\rho_1 B^\dagger B)}
{(N-1)\operatorname{Tr}(B^\dagger B)}.
$$
In particular split the local space as $U\oplus W$ with no orthogonality requirement. For a state supported on the span of symmetrized tensors with exactly $0<k<N$ slots from $W$ and the rest from $U$, every marginal retaining at least two sites has negative partial transpose across any nontrivial cut.

## Why it works

CHECKED. With $F$ the swap, the vector $\sum B_{ij}|ij\rangle$ tests $\rho_2^{T_2}$ against $\sum\bar B_{ij}(\rho_2)_{is,rj}B_{rs}$. Use $\rho_2F=\rho_2$ to interchange $r,j$ and get $\operatorname{Tr}\rho_2(B^\dagger\otimes B)$. Expanding $G^\dagger G$ gives $N$ equal diagonal terms and $N(N-1)$ copies of this cross term. Center the projection onto $W$ along $U$ by subtracting $(k/N)I$. This $B$ is invertible while $G$ kills the support. A cross-cut pair survives further partial trace, which would preserve positivity.

PROVED alternate input (§4). For qubit spinors on one closed great semicircle rotate one occupied endpoint to $|0\rangle$ with multiplicity $N-k$ and write the other factors as $(a_i,b_i)$, $a_i\ge0,b_i>0$. If $1\le k<N$, the number $J$ of measured ones has probabilities proportional to $([z^j]\prod_i(a_i+b_i z))^2/\binom Nj$. By Newton, dividing these by $\binom kj$ gives a log-concave sequence without holes. Regard it as the mass per string of $k$ bits. Summing adjacent entries preserves log-concavity, so a pair has nonpositive covariance. This gives $E[J(J-1)]\le (k-1)(EJ)^2/k$ (immediate for $k=1$). In the physical $N$ sites the $00,11$ partial-transpose minor thus has determinant at most $-(N-k)(EJ)^2/[kN^2(N-1)]$.

## Limits

CHECKED. The equal mixture of 01 and 10 is permutation invariant and has a fixed count, yet is separable. Symmetric **support** is essential. The oblique projection can have unbounded norm as directions coalesce. Strict negativity need not be uniform. I did not check the claimed full multiplicity refinement.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED failed as a general transfer test. A Gauss constraint can annihilate a total charge without symmetric support of link pairs. Even with that support the sign alone gives no excitation bound.
