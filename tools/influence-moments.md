---
name: Trading variance reduction for boundary influence loss
does: Prove contraction even when a block's stiffness and its boundary response are correlated.
use_when: A mean estimate loses a standard deviation while averaging child responses dissipates variance.
kind: decay-and-gaps
field: Hierarchical spin glasses
status: proved
checked: CHECKED by Codex in the Lean 4.33.1 kernel for the generalized moment implication in work/Moments.lean
source: https://hexagonmath.org/2612.07449v1 §3, local loss, joint contraction and conditioning on separating vertices
found: 2026-12-28
---

## Statement

PROVED. Start with an edge and replace it recursively by $n$ parallel strings of $b$ edges, $n,b\ge2$. Take iid almost surely finite real couplings and Ising weight $\exp(\beta\sum J_{xy}\sigma_x\sigma_y)$ at fixed $0<\beta<\infty$, with no field. For generation $j$ write the partition function conditional on the two pole signs as $c_j e^{\xi_j st}$. Set $u_j=E e^{-2|\xi_j|}$. For free, fixed or identified poles at generation $N$,
\[
 |V_N|^{-2}\sum_{x,y}E\langle\sigma_x\sigma_y\rangle^2
 \le C_{b,n}\exp[-\sum_{j<N}u_j^2/(16b)] .
\]

CHECKED extension. Let $m,v$ and $m',v'$ be successive means and standard deviations, $t,t'$ overheads, $0\le m'\le m$, $0\le q\le1/4$, $4c^2\le q$. If
\[
 m-m'\ge q(m-t)-cv,\quad
 m'^2+v'^2\le m^2+v^2/2+E,\quad 4t'^2\le t^2,
\]
then $H=2m^2+v^2+t^2$ satisfies $H'\le(1-q/4)H+E$. No independence premise enters this implication.

## Why it works

An interior mean conditioned on signs $s,t$ is $a_xs+c_xt$. Sum $|a_x|+|c_x|$ over interior vertices, divide by $d^j$, $d=bn$, and add overhead $t_j=n(b-1)d^{-j}/(d-1)$ to pay for future junctions. Two neighboring children with $W_i=e^{-2|\xi_i|}$ reduce one junction influence by at least $W_1 W_2$. Reflection splits the expected weighted influence evenly between poles. Independence across children and covariance Cauchy within a child give $q=u_j^2/(2b)$, $c=u_j/(2b)$. Averaging gives variance coefficient $1/d$. Conditioning on the skeleton $k$ generations from the top leaves a same-cell penalty $O(d^{-k})$, skeleton fraction $O(d^{k-N})$ and a squared mean term. Use $k=\lceil\sum_{j<N}u_j^2/(16b\log d)\rceil$.

CHECKED separately by completing squares. Multiply the loss of $H$ by four. The mean drop contributes at least $4m(q(m-t)-cv)$. Use $(2cm-v)^2$ and $q(m-2t)^2$ to charge both cross terms. The remaining slack includes $(1-q)v^2+(3-5q)t^2$. Lean declaration MomentLoss.step uses ordered commutative rings with denominators cleared. Its reported axioms are propext, Classical.choice and Quot.sound.

## Limits

The kernel check begins at the moment inequalities. It covers neither the stochastic model nor the later rank estimates for the converse. Uniform loss per generation gives power decay in geometric length. Exponential decay in physical separation would require a different relationship between steps and distance.

## Tried on

- Yang–Mills (2026-12-28) — CHECKED, averaging four spatial translates fails for the centered slice sum of plaquette traces. It has positive variance and is translation invariant. For four conditionally iid copies given one boundary, the exact half-variance test is $3\operatorname{Var}(E[X\mid\mathcal B])\le\operatorname{Var}(X)$. See [the boundary test](../work/2026-12-25/b29/wilson-tests.md#4-four-translates-and-a-common-boundary). ARGUED, open for a particular slab response. Require the other two moment bounds and a non-Abelian loss bounded away from zero per physical step. If $E/H\ge q/4$ this certificate gives no strict contraction.
