---
name: Shared radicals for two triples of subspaces
does: Obtain four homogeneous rank bounds by tracking both kernels of a single evaluation pairing.
use_when: Only ranks of sums of six subspaces are observed.
kind: algebraic
field: Linear information inequalities
status: proved
checked: CHECKED by Codex by summing radical losses and eliminating the core rank
source: https://hexagonmath.org/2612.09575v1 pp. 2–3, Theorem 2.1, (2)–(7)
found: 2026-12-28
---

## Statement

**PROVED.** In a finite-dimensional vector space over any field take two triples \(E_i,F_i\). Subscripts on \(E,F\) denote sums, \(B=123,\ K=12,\ \bar i=B\setminus\{i\}\). Put \(W=E_B\cap F_B,\ n=\dim W,\ I_S=E_S\cap W,\ J_S=F_S\cap W\). Use annihilators in \(W^*\). Set
\[
 A_i=I_i,\ C_i=J_{\bar i}^\perp,\ U_i=I_{\bar i}^\perp,\ V_i=J_i,\quad
 r_{ij}=[A_i,C_j],\ m_{ij}=[U_i,V_j]
\]
where brackets are evaluation ranks. Write \(a_S,c_S\) for dimensions of sums of \(A_i,C_i\), respectively. Define \(a=a_{12}, c=c_{12}, A=a_1+a_2,C=c_1+c_2\),
\[
 D_A=(A+a_{13}+a_{23})/2-r_{31}-r_{32},\quad
 D_C=(C+c_{13}+c_{23})/2-r_{13}-r_{23}.
\]
Then
\[
 \sum_{i,j\in K}r_{ij}+3n+m_{33}\ge
 \sum_{i\in K}(m_{i3}+m_{3i})+a+c+\max(A,D_A)+\max(C,D_C).
\]
For observable bounds substitute \(a_{ij}\ge a_i+a_j-\dim(E_i\cap E_j)\), \(c_{ij}\ge c_i+c_j-\dim F_B+n\) for distinct indices. Cross intersections follow by inclusion–exclusion.

## Why it works

**PROVED.** Put \(N=[A_K,C_K]\), \(b=\sum_{i\in K}[A_i,C_K]\), \(e=\sum_{j\in K}[A_K,C_j]\). Project the intersection of the two \(C_j\) images in \(A_1^*\oplus A_2^*\) onto both axes to get \(\sum_K r_{ij}\ge b+e-N\) (both indices in \(K\)). Pair \(A_K^\perp,C_K^\perp\). Its radicals have dimensions \(c-N,a-N\), respectively. Let \(x,y\) be their dimensions inside \(U_3,V_3\), with \(u=\dim U_3,v=\dim V_3,q=m_{33}, M=\sum_Km_{i3},L=\sum_Km_{3i}\).

**CHECKED.** The perfect quotient gives \(u+v-n+a+c-q\le N+x+y\). Also \(x\le u-q,y\le v-q\). Since \(V_j\) kills the opposite \(C\) summand,
\(2(x+N)\le2u-L+2c-C+e\), and dually \(2(y+N)\le2v-M+2a-A+b\). Substitution together with \(b\ge M-2n+2c+2D_A-A\) and its transpose (rank on complementary annihilators) gives the four choices. For both \(D\)'s use half of \(b+e\) to bound \(N\) and the other half via these last bounds.

## Limits

Traces need not commute with sums. Replacing \(A_K\) by \(I_K\) can invalidate the calculation. No verification of the face enumeration.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — No direct use. Integer subspace dimensions do not bound small singular values or weighted trace tails.
- **ARGUED** Polyhedrality of the six-variable linear rank cone (2026-12-28) — untested beyond the paper's face. Compare further linked pairings against these four bounds before enumeration.
