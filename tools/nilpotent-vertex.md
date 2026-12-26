---
name: Square-zero vertex variables for matrix evolution
does: Extract a mixed interaction coefficient from one triangular matrix recurrence with nonsingular commutator solves.
use_when: Many time orderings feed one determinant and every specified vertex must occur once.
kind: algebraic
field: Cosmological perturbation theory
status: conditional
checked: CHECKED by Codex for the finite recurrence and the inverse norm only
source: https://arxiv.org/pdf/2612.41389 · §3, (13)–(18), PDF p. 3 and reference [55]
found: 2026-12-26
---

## Statement

**CHECKED** finite algebra of the paper's prescription. Take Hermitian $F$ and compatible square matrices $Q,V_0,V_1$ with $V_0,V_1$ linear in commuting $u_1,\ldots,u_m$ modulo $u_j^2=0$. Let $E(u_S)=(\sum_{j\in S}\kappa_j)u_S$ for squarefree monomials $u_S$, with $u_\emptyset=1$. For scalar $L$, the formal solution $X(0)=I$ of
$$zX'-i[F,X]=zL(E-Q+iV_0)X+iz^2L^2 V_1 X$$
is uniquely computed to any order. Set $X_{-1}=0,X_0=I$ and apply $(rI-i\,\mathrm{ad}_F)^{-1}$ to $L(E-Q+iV_0)X_{r-1}+iL^2V_1X_{r-2}$ for $r\ge1$. Here $I$ in the inverse acts on matrix space. For constant rectangular $B$, compatible $H$ and $R=B\sum_{r=0}^D X_r$, the full mixed derivative at zero of $\det(RHR^\dagger)$ is its $u_{[m]}$ coefficient, with adjoint on coefficients only and $u$ treated as real formal variables.

## Why it works

In an eigenbasis of $F$ divide entry $ab$ by $r-i(f_a-f_b)$, never smaller in modulus than $r$. The inverse Frobenius operator norm is at most $1/r$, independent of eigenvalue collisions. Store only subsets. Multiplication at $S$ sums ordered products over $A\subseteq S$ against $S\setminus A$. Overlapping labels can never return to a squarefree coefficient. Thus permutations of insertions survive without computing repeated-label terms.

## Limits

**CITED** physical prescription. Equations (13)–(17) use three labels, a six-dimensional evolution, a projection, division by the nonzero constant determinant and a scalar normalization. This algebra does not establish equality to the loop integral, cancellation of unwanted diagrams or the tail estimate after (18). Reference [55] points to supplemental material absent from both the PDF and source archive inspected. Cost in labels remains exponential.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), auxiliary only.** For finitely many marked plaquettes this extracts mixed derivatives without duplicate insertions. Test whether the representation remains finite with uniform norm bounds under refinement. A number of independent labels growing like the volume kills this implementation.
