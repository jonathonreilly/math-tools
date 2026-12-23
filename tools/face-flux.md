---
name: Coercivity from line averages and projected divergence
does: Controls the full discrete gradient and norm of a bond field by curl, part of the divergence and a compatible coarse field.
use_when: A block constraint removes coarse modes but gauge fixing controls only the gradients of mean-zero site fields.
kind: bound
field: Lattice gauge theory
status: proved
checked: Codex checked the face crossing, projection and absorption argument, including the fine spacing factors. No project replay.
source: https://github.com/marikgoldstein/qed3-mass-gap/blob/ae798153b56caf21b5efdfac843fa8aeece07744/paper/mass_gap_abelian_higgs_3d.pdf Appendix C, (C.1) and Lemma C.6 pp. 62–65. Formal cross-reference in §13 to LitG.coerOf.
found: 2026-12-22
---

## Statement

**PROVED** Consider a periodic three-dimensional cube of integer side $M\ge1$, fine spacing $\eta=1/l$, $l=5^k$, $k\ge1$. Use $D_\mu=(T_{\eta e_\mu}-I)/\eta$, the corresponding exterior difference $d$, fine norm squared $\eta^3\sum|\,\cdot\,|^2$, and counting norm $|\cdot|$ at unit spacing. Let $P$ average sites over $B_y=y+\eta\{0,\dots,l-1\}^3$. Set
\[
 (QA)_\mu(y)=l^{-4}\sum_{x\in B_y}\sum_{j=0}^{l-1} A_\mu(x+j\eta e_\mu),\qquad
 R=\operatorname{proj}_{\Delta\ker P},\quad -\Delta=d^*d\text{ on sites}.
\]
For every real bond field, with an absolute $C$ independent of $k,M$,
\[
 \sum_\nu\|D_\nu A\|^2+\|A\|^2\le
 C\bigl(\|dA\|^2+\|Rd^*A\|^2+|QA|^2\bigr).
\]

## Why it works

**PROVED** Let $G=(-\Delta+P^*P)^{-1}$, $Y=GP^*$. The range of $I-R$ is the range of $Y$, since $\Delta f$ must be block constant. Testing with mean-one bumps in each block of uniformly bounded Dirichlet energy gives $|\omega|\le C\|Y\omega\|$. Set $\lambda=Gd^*A$, $z=P\lambda$, $A'=A-d\lambda$. Then $d^*A'=P^*z$ and pairing $Y\omega=(I-R)d^*A$ with $d^*A$ gives $\|(I-R)d^*A\|\le C|z|$.

**CHECKED** Telescoping gives $Qd=d_1P$. Let $F$ be the mean of $A'$ on normal bonds crossing each coarse face. Summing divergence gives $d_1^* F=z$. Each line in $QA'$ crosses the face once. Comparing to that value by Cauchy–Schwarz along the length-one line and summing starts gives $|QA'-F|^2\le\|\nabla A'\|^2=\|dA\|^2+|z|^2$. Thus
\[
 |d_1 z|^2+|z|^2=\langle d_1 z,QA-QA'+F\rangle
 \le |d_1z|^2+\tfrac12(|QA|^2+\|dA\|^2+|z|^2).
\]
Absorb, use the curl-divergence identity for $A$, then block Poincaré (component means differ from the line means by at most a constant times the gradient).

## Limits

**PROVED** Simple component block means lose the commuting relation. The paper gives the alternating block potential counterexample after Lemma C.6. In an even torus choose the least-Laplacian-norm extension of the checkerboard and take its gradient. The projected divergence and curl vanish, while the component means tend to zero.

**CHECKED** At $Q A=0$ this controls high modes. The $|QA|^2$ term carries the unsolved low modes.

## Tried on

- **ARGUED · Pure Yang–Mills (2026-12-22), open.** First extend the flat inequality to four dimensions component by component, then measure the commutator error on a small-curvature block in a specified gauge. Kill a proposed interacting estimate if transport errors grow with the number of fine links, or if a flat holonomy is silently penalized. A nonlinear mass gap cannot follow from the flat estimate.
