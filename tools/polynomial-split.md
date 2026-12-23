---
name: Endpoint interpolation in a single Jordan chain
does: Perturb repeated copies of a cyclic nilpotent so its contractive polynomial ideal acts almost independently on the two end copies.
use_when: You must preserve reachability between end slots while controlling two incompatible endpoint operators in operator norm.
kind: construction
field: Operator theory
status: proved
checked: Codex checked the product cancellation, range inclusions and norm loss. Source Lean audit cited only.
source: https://raw.githubusercontent.com/anthropics/formal-math/main/isp-hilbert-spaces/paper.pdf §§2–5, Lemmas 3.1–3.2, pp. 2–4
found: 2026-12-22
---

## Statement

PROVED. Let $t$ be cyclic nilpotent on a complex Hilbert space $K$ of finite dimension $d\ge1$, and $\tau>0$ with $\|t\|+\tau\le1$. Let $B(t)$ be the operator-norm unit ball in $t^2\mathbb C[t]$. Write $A=t^2\sum_{0\le i<d-2}c_i t^i$ uniquely, with an empty sum allowed. Put $L=\max(1,\sup_{A\in B(t)}\sum(i+1)|c_i|)$. There exist $D\ge2d+1$, a cyclic nilpotent contraction $S$ on $K^{\oplus D}$ and $\mu>0$ with all of the following.

* $\|S-x\|\le\tau$ for $x=\operatorname{diag}(t,\ldots,t)$.
* For each $A_\pm\in B(t)$ some $G\in B(S)$ is within $24L\tau$ of $\operatorname{diag}(A_-,0,\ldots,0,A_+)$.
* If $\|v\|,\|w\|\le2$ and $\|v_0\|,\|w_{D-1}\|\ge1/(2\sqrt2)$, some $A\in B(S)$ satisfies $\Re\langle Av,w\rangle\ge\mu$.

## Why it works

PROVED. Choose integer $\nu\ge d\tau^{-d}$. Truncate $(1-z^2)^{-1/\nu}$ below degree $d$ and factor as $\prod(1-\lambda_i z)$, padding to $d-1$ factors. The nonconstant coefficients are at most $1/\nu$, so a root of modulus below $\tau^{-1}$ contradicts the geometric sum bound. Use $u_0=-1$, then $\nu$ copies of every $\lambda_i$, $2d-1$ zeros and $u_{D-1}=1$. Thus $\prod(1-u_jz)=1\bmod z^d$.

Set $(yv)_j=u_jtv_j+\tau v_{j-1}$ with $v_{-1}=0$. Each factor $y-u_jx$ sends vectors starting in slot $j$ into the next tail. They commute. CHECKED their product is zero and equals $y^D$, by the congruence and $x^d=0$. Given a cyclic $e$ in slot zero, $x^iy^je$ for $i<d,j<D$ span by the same tail shift and hence form a basis. Add to $x$ a wrap sending $x^{d-1}y^je$ to $\epsilon y^{j+1}e$, zero elsewhere. Choose $\epsilon>0$ after fixing this basis. Now $S^d=\epsilon y$.

With end projections $E_\pm$, $y$ lies within $2\tau$ of $Z=x(E_+-E_-)$. CHECKED $(y^2\pm Sy)/2$ lie in $S^2\mathbb C[S]$ and approximate $x^2E_\pm$ within $(6+3)\tau/2$. Multiplication by the two coefficient polynomials at $S$ and telescoping powers cost at most $11L\tau$ in total. Rescale by $1/(1+12L\tau)$. For reach, $\mathrm{ran}\,S^{d^2}$ vanishes in the first slot. The last slot lies in $\ker S^{d^2}=\mathrm{ran}\,S^{dD-d^2}$. The ideal orbit of $v$ contains $\mathrm{ran}\,S^{d^2+1}$ by cyclicity. Normalize a map taking $v$ to the last component of $w$ and minimize the maximal pairing on the compact set of pairs.

## Limits

PROVED. The construction gives no uniform lower bound on $\mu$ as $d$ grows. In the tower one averages over end choices so that the squared norms contract in expectation. Future splitting errors must total less than a fixed fraction of every earlier reach margin. Coefficient conditioning can be severe.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no direct use. Self-adjoint nilpotents are zero, which kills a literal transfer to a self-adjoint transfer matrix.
- Invariant subspaces (2026-12-22) — PROVED in the manuscript as the finite step for its Hilbert-space construction. Only this step was examined algebraically here.
