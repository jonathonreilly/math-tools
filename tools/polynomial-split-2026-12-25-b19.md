---
name: Simultaneous endpoint interpolation in cyclic nilpotent blocks
does: Make one polynomial approximate independent end actions on several blocks while staying small on a prescribed compact set.
use_when: A finite operator construction must survive adding normal summands or changing the number of invariant blocks.
kind: construction
field: Operator theory
status: proved
checked: CHECKED jet cancellation, interpolation exponents, norm errors and stability on a normal summand (assistant)
source: https://hexagonmath.org/pdf/2612.07452v1 §3, Lemmas 3.1, 3.3 and Proposition 3.4, pp. 8–12. Earlier single-block result at https://raw.githubusercontent.com/anthropics/formal-math/main/isp-hilbert-spaces/paper.pdf §§2–5, Lemmas 3.1–3.2, pp. 2–4
found: 2026-12-26
---

## Statement

**Several blocks.** PROVED. A model is a finite-dimensional complex Hilbert space $E=\dot\sum_{i\in I}A_i$ (finite nonempty index set, possibly oblique direct sum, common dimension $d>4|I|+2$) and a strict contraction $S$ preserving the blocks, with $T_i=S|_{A_i}$ cyclic nilpotent. Let $\mathcal W(E)$ consist of contractions acting as polynomials in $T_i$ divisible by $z^{2|I|}$ on each block. Take a compact connected $\Sigma$ containing zero in $|z|\le1/8$ and $|z-z_0|\le|z_0|$ for some nonzero $z_0$.

For $\gamma,\delta,\epsilon>0$ there exist $D\ge2d$, $dD\ge2d^2+4|I|+2$, a model $W$ on $E^D$ with blocks $A_i^D$ and $\|W-S^{\oplus D}\|<\gamma$, and $\theta,C>0$. Take any model $S'$ on $E^D\oplus R$ with $I'\supseteq I$, $|I'|\le2|I|+1$, $R$ finite-dimensional and $\|S'-(W\oplus N)\|<\theta$ for normal $N$ on $R$ with spectrum in $\Sigma$. For every $U,V\in\mathcal W(E)$ some $q(z)=\sum q_jz^j$ divisible by $z^{2|I'|}$ satisfies
$$\sum j|q_j|\le C,\quad\sup_\Sigma|q|\le\epsilon,\quad q(S')\in\mathcal W(E^D\oplus R),\quad
\|q(S')-(\operatorname{diag}(U,0,\ldots,0,V)\oplus0_R)\|<\delta.$$

**Earlier single-block version with reach.** PROVED. Let $t$ be cyclic nilpotent on a complex Hilbert space $K$ of finite dimension $d\ge1$, and $\tau>0$ with $\|t\|+\tau\le1$. Let $B(t)$ be the operator-norm unit ball in $t^2\mathbb C[t]$. Write $A=t^2\sum_{0\le i<d-2}c_i t^i$ uniquely, with an empty sum allowed. Put $L=\max(1,\sup_{A\in B(t)}\sum(i+1)|c_i|)$. There exist $D\ge2d+1$, a cyclic nilpotent contraction $S$ on $K^{\oplus D}$ and $\mu>0$ with all of the following.

* $\|S-x\|\le\tau$ for $x=\operatorname{diag}(t,\ldots,t)$.
* For each $A_\pm\in B(t)$ some $G\in B(S)$ is within $24L\tau$ of $\operatorname{diag}(A_-,0,\ldots,0,A_+)$.
* If $\|v\|,\|w\|\le2$ and $\|v_0\|,\|w_{D-1}\|\ge1/(2\sqrt2)$, some $A\in B(S)$ satisfies $\Re\langle Av,w\rangle\ge\mu$.

## Why it works

**Several blocks.** PROVED. Assign $2|I|=\nu$ distinct nonzero real tags of size at most one to the two ends of every block. With endpoint tags $u,v$, complete $(1-uz)(1-vz)$ to $1\bmod z^d$ by tiny factors. If the first error is $cz^k$, multiply by $(1-cz^k/m)^m$ and split each copy over its $k$ roots, taking $m>|c|/\tau^k$. Use the shift construction below with these tags to get $W_i^d=\eta Y_i$ with common small $\eta>0$, $Y_i$ within $2\tau$ of the tagged endpoint copies of $T_i$, and $W_i$ within $\tau$ of the repeated block.

CHECKED. For each power $\nu\le l<d$ interpolate its desired coefficients at the tags by $\sum_{r=1}^\nu a_{lr}w^r$ vanishing at zero. Substitute $\eta^{-r}z^{l+(d-1)r}$ for each $w^r$ in that sum and add over $l$. On each block this monomial is $W_i^{l-r}Y_i^r$. Error is at most $(l+r)\tau$ before coefficient and oblique projection costs. The lowest exponent is at least $2|I'|$. Multiply the polynomial by
$$1-(1-(1-z/(2z_0))^j)^{dD}.$$
This preserves its jet modulo $z^{dD}$. On $\Sigma$ the inner base has modulus strictly below one away from zero. Near zero use the original zero constant term and bounded coefficients. Choose one large $j$ uniformly for this fixed model, then $\theta$ small by telescoping powers. Use error below $\min(1,\delta)/4$ and rescale by $1+\min(1,\delta)/4$ to restore contractivity.

**Earlier single-block version.** PROVED. Choose integer $\nu\ge d\tau^{-d}$. Truncate $(1-z^2)^{-1/\nu}$ below degree $d$ and factor as $\prod(1-\lambda_i z)$, padding to $d-1$ factors. The nonconstant coefficients are at most $1/\nu$, so a root of modulus below $\tau^{-1}$ contradicts the geometric sum bound. Use $u_0=-1$, then $\nu$ copies of every $\lambda_i$, $2d-1$ zeros and $u_{D-1}=1$. Thus $\prod(1-u_jz)=1\bmod z^d$.

Set $(yv)_j=u_jtv_j+\tau v_{j-1}$ with $v_{-1}=0$. Each factor $y-u_jx$ sends vectors starting in slot $j$ into the next tail. They commute. CHECKED their product is zero and equals $y^D$, by the congruence and $x^d=0$. Given a cyclic $e$ in slot zero, $x^iy^je$ for $i<d,j<D$ span by the same tail shift and hence form a basis. Add to $x$ a wrap sending $x^{d-1}y^je$ to $\epsilon y^{j+1}e$, zero elsewhere. Choose $\epsilon>0$ after fixing this basis. Now $S^d=\epsilon y$.

With end projections $E_\pm$, $y$ lies within $2\tau$ of $Z=x(E_+-E_-)$. CHECKED $(y^2\pm Sy)/2$ lie in $S^2\mathbb C[S]$ and approximate $x^2E_\pm$ within $(6+3)\tau/2$. Multiplication by the two coefficient polynomials at $S$ and telescoping powers cost at most $11L\tau$ in total. Rescale by $1/(1+12L\tau)$. For reach, $\mathrm{ran}\,S^{d^2}$ vanishes in the first slot. The last slot lies in $\ker S^{d^2}=\mathrm{ran}\,S^{dD-d^2}$. The ideal orbit of $v$ contains $\mathrm{ran}\,S^{d^2+1}$ by cyclicity. Normalize a map taking $v$ to the last component of $w$ and minimize the maximal pairing on the compact set of pairs.

## Limits

No uniform bound on coefficient cost, oblique projection norms or the reach margin in growing dimension. The multi-block result does not promise a universal positive pairing between unrelated blocks. I did not audit the infinite construction or replay the earlier formalization.

## Tried on

- Yang–Mills mass gap (2026-12-26) · ARGUED · Failed for self-adjoint transfer. A self-adjoint nilpotent is zero.
- Invariant subspace constructions (2026-12-26) · PROVED in the paper for a countably based continuous lattice with at least two elements. The finite extension is used with a separate separation argument to exclude extra invariant subspaces.
