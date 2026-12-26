---
name: Asymmetric products forcing a transvection
does: Produce a rank-one commutator of two conjugates from one rank-s perturbation over a finite field.
use_when: One ordered product can vanish while the reverse retains exactly one image dimension.
kind: construction
field: Finite linear groups
status: proved
checked: CHECKED by hand here, dimensions, determinant adjustment and the rank-one conclusion.
source: https://arxiv.org/pdf/2612.39918 §4, Lemmas 4.1, 4.3, 4.4 and Proposition 4.5, pp. 12–15
found: 2026-12-26
---

## Statement

**PROVED.** Let \(A=A^{-1}\) generate \(SL_n(\mathbf F_q)\) and contain \(h=1+\theta\), with \(s=\operatorname{rank}\theta\ge1,\ n\ge3s\). There is a word \(x\) of length \(<(2ns+1)^{2qs^2}\) for which \([h,xhx^{-1}]\) is a transvection. Here the group commutator is \(aba^{-1}b^{-1}\).

## Why it works

**PROVED.** Put \(I=\operatorname{im}\theta,\ K=\ker\theta,\ \delta=\dim(I\cap K)\). Choose \(I'\subset K\) of dimension \(s\) disjoint from \(I\) and decompose \(V=I\oplus K_1\oplus I'\oplus R\) with \(K=(I\cap K)\oplus K_1\oplus I'\). Choose a hyperplane \(I_1<I\), a \(\delta\)-plane \(J\le I'\), \(e\in I\setminus I_1,\ f\in (I'\oplus R)\setminus J\). Set \(K'=I_1+K_1+J+\langle e+f\rangle\).

**CHECKED.** \(\dim K_1=n-2s-\delta\ge0,\ \dim R=\delta\). Projection to \(I\) and \(I'\oplus R\) gives \(\dim K'=n-s,\ I'\cap K'=J,\ I\cap K'=I_1\). An adapted basis map \(y\) carries the old pair to the new, and rescaling one basis vector makes determinant one. Thus \(\theta\theta'=0,\ \operatorname{rank}(\theta'\theta)=1\) for \(\theta'=y\theta y^{-1}\).

Write \(\theta=ip\) through dimension \(s\). Impose \(pxi=0,\ px^{-1}i=py^{-1}i\) by multiplying \(1-z^{q-1}\) over the \(2s^2\) entry errors. Shorten this polynomial witness on \((xi,px^{-1})\) as in [block Gram reduction](conjugate-gram.md). The commutator minus identity has rank one since it is the additive commutator times an invertible matrix. Determinant one forces its rank-one difference to square to zero.

## Limits

**ARGUED.** The degree cost grows with \(q\). This is the small-field step. Neither the cited transvection diameter theorem nor the paper's Lean files were checked.

## Tried on

- **Yang–Mills (2026-12-26), CHECKED, failed for unitary holonomies.** A unitary rank-one perturbation of identity with determinant one is identity by diagonalization. Thus the terminal witness is unavailable even before estimating word lengths.
