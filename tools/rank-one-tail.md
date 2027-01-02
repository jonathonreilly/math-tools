---
name: Uniform Fourier tail control by rank-one Gram collisions
does: Force almost all squared coefficient mass onto finitely many large entries uniformly in the dimension.
use_when: Frequencies record first and second products of vectors over one fixed finite alphabet.
kind: concentration
field: Harmonic analysis
status: proved
checked: CHECKED by hand the width argument, tensorization, factorial comparison and exact isolation.
source: https://arxiv.org/pdf/2612.36759v1 §2.2 pp. 8–11 Lemma 2.2 and Proposition 2.3
found: 2026-12-29
---

## Statement

PROVED. Fix finite nonempty $S\subset\mathbb Z$ and $M<\infty$, $M\ge0$. For $z\in S^r$ let $v_z=(1,z)^T$ and $\lambda_z$ be the upper triangle of $v_zv_z^T$ listed once. On the corresponding unit torus set $P_b(y)=\sum b_z e^{2\pi i\lambda_z\cdot y}$. Then
$$\lim_{\eta\downarrow0}\ \sup_{r\ge1,\ \|P_b\|_\infty\le M}\ \sum_{|b_z|\le\eta}|b_z|^2=0.$$
Also any linearly independent sublist of the $v_z$ has sum of absolute coefficients at most $\|P_b\|_\infty$.

## Why it works

CHECKED. For independent columns $V$, $V\operatorname{diag}(c)V^T$ has rank equal to the support size of $c$. Its top-left entry fixes normalization. Averaging over the annihilator of the chosen frequencies thus isolates exactly them and independent phases align.

PROVED. In a $2p$ moment, frequency collisions are $XX^T=YY^T$ on two lists of $p$ columns. Thus $Y=XO$ for an orthogonal $O$ fixing the ones vector. For fixed $p,S$ finitely many maps suffice since the set of distinct paired rows determines a partial isometry. Strip coordinate matches. Each remaining orthogonal block $V$ has at least two nonzeros in every row and column. For some $\alpha<1/2$,
$$\sum_{x\in S^s,\ xV\in S^s}\prod_i(\mu_i(x_i)\nu_i((xV)_i))^\alpha\le1$$
for any coordinate laws. At $1/2$ equality requires two product supports carried onto each other. Their width vectors satisfy $v=|V|^Tu,\ u=|V|v$. Both maps strictly increase nonzero nonnegative total width, hence only atoms qualify. Near paired atoms with total marginal leakage $\delta$, the main term is at most $e^{-\alpha\delta}$, others at most $\delta^{3\alpha}$ since at least three coordinates change. Choose $\alpha>1/3$ close to $1/2$, using compactness elsewhere. Condition on all but the last row to tensorize.

For small-coefficient part $a$, suppose $\|a\|_2^2\to B>0$. Apply the inequality to normalized squares for $a$ and for $a$ or $b$. The exponent slack saves at least $(\eta^2/\|a\|_2^2)^{s(1/2-\alpha)}$ on every nonpermutation block. Permutations give both $\|P_a^p\|_2^2$ and $\langle P_a^p,P_b^p\rangle$ limit $p!B^p$ since repeats cost $O_p(\eta^2\|a\|_2^{2p-2})$. Cauchy–Schwarz gives $p!B^p\le M^{2p}$ for every fixed $p$, impossible.

## Limits

ARGUED. Alphabet fixed before the tail limit. No useful rate asserted. I have not checked the subsequent random sampling construction.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED worth testing on a finite set of coarse flux labels. Look for independent twists coupling to all pair products with a uniformly bounded generating polynomial. A missing mixed source or a required alphabet growing with cutoff kills this use. Even success controls squared mass only. See the trace test in the reading record.
