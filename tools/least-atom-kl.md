---
name: Sharp entropy comparison at fixed smallest atom
does: Bound relative entropy by Pearson divergence with the optimal constant for a given finite reference law.
use_when: A constant below one matters and optimizing separately at each likelihood ratio loses normalization.
kind: bound
field: Information theory
status: proved
checked: CHECKED by scan author using a support-mass shortcut at the boundary and an independent binary convexity argument.
source: https://arxiv.org/pdf/2612.40434v1 §1.7.2 Theorem 1.47, printed pp. 33–35 (PDF 92–94), also Theorem 1.37
found: 2026-12-26
---

## Statement

PROVED. For probability vectors $P,q$ on the same finite set of size at least two, $m=\min q_i>0$, natural logs and $0\log0=0$,
\[
 D(P\|q)=\sum_iP_i\log(P_i/q_i)
 \le L(m)\sum_i(P_i-q_i)^2/q_i,\qquad
 L(m)=-{1-m\over m}\log(1-m).
\]
Besides $P=q$, equality occurs exactly for conditioning $q$ on the complement of one minimum-mass atom.

## Why it works

PROVED. Maximize the difference on the simplex. At an interior maximum the likelihood ratios $u_i=P_i/q_i$ have common $\log u_i-2L(m)u_i$. On the tangent space $\sum q_i h_i=0$, the Hessian is $\sum q_i(1/u_i-2L(m))h_i^2$. Two coordinates below $1/(2L(m))$ would give a positive direction. The rest coincide by strict monotonicity. Grouping therefore reduces to a binary problem with minimum mass at least $m$.

CHECKED by a shorter route. For binary prior $(a,1-a)$ and first mass $p$, Taylor integration gives the ratio to Pearson divergence as
\[
 a(1-a)\int_0^1(1-t)\left({1\over a+t(p-a)}+{1\over1-a-t(p-a)}\right)dt.
\]
It is strictly convex in $p$, with continuous endpoint values $L(a),L(1-a)$, and $L$ decreases. On a proper support $S$, Cauchy gives $\chi^2\ge1/q(S)-1\ge m/(1-m)$. Jensen gives $D\le\log(1+\chi^2)$, and the log divided by its argument increment decreases. Equality requires constant ratio on $S$ and $q(S)=1-m$. This bypasses face-by-face stationarity.

## Limits

Zeros of the reference law are excluded. Under refinement $m\to0$ the constant tends to one. The author's Lean claims and the larger financial equilibrium arguments were not replayed.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. For a finite center-sector partition one could convert a second-moment comparison into entropy. First test whether the least sector mass stays positive and whether that entropy controls the full normalization. Refining a link mesh loses the strict gain, and sector data alone miss a common bulk factor.
- Sharp strong data-processing inequalities, ARGUED, open for a given channel. Test whether output posteriors can actually exclude a least atom. The bound applies before imposing that channel constraint.
