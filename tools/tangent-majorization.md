---
name: Majorization from a single matrix derivative
does: Bound all leading spectral sums of a homogeneous concave map from its trace derivative at the identity.
use_when: The full map is nonlinear but its linearization preserves normalized trace.
kind: comparison
field: Matrix analysis
status: proved
checked: Codex derived the vector envelope and dual projection bound
source: https://hexagonmath.org/2612.08387v1 Theorem 1.3, pp. 4–5
found: 2026-12-26
---

## Statement

PROVED. Suppose $\Phi$ maps positive definite $d\times d$ matrices into positive semidefinite matrices, is concave in Loewner order and homogeneous of degree $0<s\le1$, with $\Phi(I)=I$. Suppose it is differentiable at $I$ and $\operatorname{tr}D\Phi(I)[H]=s\operatorname{tr}H$ for all Hermitian $H$. For every $Y>0$ and $1\le k\le d$, in decreasing order,
\[
\sum_{j\le k}\lambda_j(\Phi(Y))^{1/s}\le\sum_{j\le k}\lambda_j(Y).
\]

## Why it works

CHECKED. Set $D=D\Phi(I)/s$. Homogeneity gives $D(I)=I$. The tangent bound $\Phi(tY)\le(1-s)I+stD(Y)$ forces $D(Y)\ge0$ as $t\to\infty$. For each unit vector $v$ use the tangent at scale $c=\langle v,D(Y)v\rangle>0$. The upper bound $(1-s)c^s+sc^{s-1}\langle v,D(Y)v\rangle$ equals $c^s$. Sum after taking the $1/s$ power on the leading eigenvectors of $\Phi(Y)$. For their projection $P$, $D^*(P)$ lies in $[0,I]$ with trace $k$, proving the claim in an eigenbasis of $Y$.

## Limits

The scale varies by vector. No Loewner comparison after taking the power is implied. The map-specific barycentre identities need separate verification.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, open screening test. For a proposed nonlinear transfer comparison, first remove the common vacuum, then test the derivative on rank-one invariant probes and check homogeneity. Even success gives only nonincrease at the identity. A strict, group-sensitive deficit and control of trace tails remain necessary.
