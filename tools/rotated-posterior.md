---
name: Affine approximation by rotating two Gaussian observations
does: Bound the nonlinear part of a posterior event probability using either divergence of the observation law from noise.
use_when: Two nonnegative convex likelihoods nearly add to one and might cancel each other.
kind: concentration
field: Probability and information theory
status: proved
checked: Hermite multiplier and a tighter clipping estimate by Codex (hand check)
source: https://hexagonmath.org/2612.09512v1 §§3, 6–7, Gaussian rotation and posterior event lemma
found: 2026-12-29
---

## Statement

PROVED. For $Y=X+G$ in $\mathbb R^d$, $G$ standard Gaussian independent of the pair $(X,1_E)$, let $\gamma$ be its noise law and $q(y)=P(E\mid Y=y)$. No moment condition on $X$. Let $J$ be either finite KL divergence between the law of $Y$ and $\gamma$ in nats. With $\Pi$ the orthogonal projection on affine functions in $L^2(\gamma)$,
$$\|q-\Pi q\|_{L^2(\gamma)}^2\le896J.$$
CHECKED by hand. A variation below gives $96J$ for this scalar result.

## Why it works

Write $M(y)=E[1_E e^{X\cdot y-|X|^2/2}]$, $N$ the complementary contribution, $s=M+N$, $q=M/s$. Each term is convex and continuous by local domination. For independent standard $u,z$, set $y_\pm=(u\pm z)/\sqrt2$, $D=q_++q_-$, and use **cap two** for $A=\min(2,M_++M_-)$ and $B=\min(2,N_++N_-)$. CITED Gaussian correlation applied to their symmetric convex sublevel sets in $z$ and layer integration give $\operatorname{Cov}_z(A,B)\ge0$. Thus $\operatorname{Var}_z A\le E_z(A+B-2)^2$.

CHECKED. For each Hermite degree $k\ge1$ the contribution to $E_u\operatorname{Var}_z D$ is $(2-4\cdot2^{-k})\|q_k\|_2^2$ by conditioning on $u$. The multiplier is at least one for $k\ge2$. Bound this variance by $2E(D-A)^2+2E(A+B-2)^2$. Both absolute errors are at most $\min(2,|s_+-1|+|s_--1|)$, since capping leaves $D$ fixed and can only move the sum toward 2 when active. For $\psi(t)=t-1-\log t$ or $t\log t-t+1$, $\min(2,|t-1|)^2\le6\psi(t)$ by integrating the derivative up to 3 and using monotonicity above 3. Each squared error therefore averages at most $24J$.

## Limits

Reference law matters. The affine part could carry the entire signal. I did not check the general Hilbert target constants or sharp asymptotic and binary optimization arguments. Bounds.lean checks only the final scalar aggregation for the tighter result.

## Tried on

- Yang–Mills (2026-12-29), CHECKED, failed with bare noise. A Wilson Gaussian half step does kill the linear term for invariant events by vertex sign flips. For $N$ spatial SU(2) links the reverse divergence is at least $(2\beta-4\sqrt\beta)N$ and the forward divergence at least $(1+\beta/2-2\log 2)N$. See the [calculation](../work/2026-12-27/b07/Wilson.md) and the [conditional alternative](damped-affinity.md).
