---
name: One triple to resolve pairwise holonomy ambiguity
does: Recover the two possible simultaneous conjugacy classes from pair data and select a single distinguishing triple.
use_when: Pair products determine relative signs within two families but leave their joint orientation undetermined.
kind: rigidity
field: Group theory and graph spectra
status: proved
checked: CHECKED (Codex) by the two-sign argument and a separate quaternion calculation for SU(2). The cover enumeration was not repeated. Lean verified the two quadratic-form certificates for the planar blocks.
source: https://github.com/SalienceCassandra/palomar-dihedral-covers/blob/f54c76628698e21604709b420d220d5e8d77deaf/paper/DihedralCovers.pdf pp. 2, 5–6, Thms 4.2 and 5.1
found: 2026-12-28
---

## Statement

PROVED. For an additive abelian group $L$ use $L\rtimes\{\pm1\}$ with inversion, writing rotations $R(u)$ and reflections $S(a)$. Two labelled tuples agree on conjugacy classes of all words of length at most two (inverses allowed) iff for common $\epsilon,\eta\in\{\pm1\}$ and $t\in L$ their parameters satisfy $u'_i=\epsilon u_i$, $a'_j=\eta a_j+2t$. Simultaneous conjugacy requires that one can take $\epsilon=\eta$. There are exactly two orbits iff some $2u_i\ne0$ and some $2(a_j-a_k)\ne0$. Any such $R(u_i)S(a_j)S(a_k)$ separates them.

## Why it works

CHECKED. Rotation classes see sign, reflection classes see residues modulo $2L$. Two opposite sign choices preserving a difference up to sign imply one double vanishes. Apply first to rotations, then to differences from a fixed reflection. Mixed pairs see only residues. Triple agreement would identify $u_i+a_j-a_k$ and $-u_i+a_j-a_k$ up to sign, impossible.

PROVED spectral example. On a $3\times3$ array with identity first row and column put $(1,s,r,r^{\pm1}s)$ in row order in the remaining block, $r^4=s^2=1$, $srs=r^{-1}$ in the order-eight dihedral group. For $r$ the quarter-turn and $s=\operatorname{diag}(1,-1)$ let $B$ be the resulting block matrix. For exponent $-1$, $8I-BB^\top$ is strictly diagonally dominant with positive diagonal. For $+1$ its form on $(5,1,5,0,2,4)$ is $-3$. Thus even a spectral threshold can differ.

## Limits

ARGUED. This finite example does not identify the Wilson transfer matrix. A product of conjugacy classes loses the joint word.

## Tried on

- Yang–Mills (2026-12-28) — CHECKED for based SU(2) loops. Write unit quaternions $(a_i,v_i)$. Half-traces of singles and pairs give $a_i$ and $v_i\cdot v_j=a_i a_j-\tfrac12\operatorname{tr}(U_iU_j)$. The Gram matrix gives the vectors up to O(3), simultaneous conjugation gives SO(3). Rank below three leaves one orbit by extending an isometry on the complement with the desired determinant. Otherwise select any independent triple by its Gram determinant. Its half-trace contains $-\det(v_i,v_j,v_k)$ in addition to scalar and dot terms. The tuples $(i,j,k)$ and $(i,j,-k)$ agree through pairs and disagree on the triple. ARGUED open test — measure how much normalized transfer rows vary between the two orientations. Equality almost everywhere kills the orientation contribution. U(1) has no such triple.
