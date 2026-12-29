---
name: Rotating a trace adjoint to place rank savings
does: Builds a family of binary linear maps dropping one rank on half the base field's size in prescribed norm-one coordinates up to rotation.
use_when: The maps must share a common additive term and two exceptional coordinates must keep full rank.
kind: construction
field: Finite geometry and coding theory
status: proved
checked: CHECKED by Codex the parametrization, norm test, adjunction and count of forbidden rotations.
source: https://arxiv.org/pdf/2612.41165v1 §3.2 Lemma 3.2, pp. 7–8
found: 2026-12-26
---

## Statement

**PROVED.** Put $q=2^s$, $s\ge3$, $E=\mathbb F_{q^2}$, $U=\{x:x^{q+1}=1\}$, $T=\operatorname{Tr}_{\mathbb F_q/\mathbb F_2}$, $\tau=\operatorname{Tr}_{E/\mathbb F_q}$. For any two distinct prescribed sites in $U$ there is a binary linear $\sigma:E\to\mathbb F_q$ such that $d_x(v)=\sigma(v)+\tau(vx)$ has binary rank $s-1$ at exactly $q/2$ sites and rank $s$ elsewhere, including both prescribed sites.

## Why it works

**CHECKED.** Pick $T(\delta)=1$ and a root $\theta\in E$ of $X^2+X+\delta$. For $T(\delta u)=0$ and $\epsilon\in\mathbb F_2$ define
$$\Gamma(u^2+u+\epsilon\sqrt\delta)=u^2+\epsilon\theta.$$
The input parametrization is bijective. Trace detects $\epsilon$ and the hyperplane excludes the nonzero kernel element one of $u^2+u$. For $w\in U$ define $\sigma$ by
$$T(\lambda\sigma(v))=\operatorname{Tr}_{E/\mathbb F_2}(w\Gamma(\lambda)v).$$
Trace duality makes the rank deficiency the dimension of $\{\lambda:w\Gamma(\lambda)=\lambda x\}$.

For $\epsilon=1$ the norm of $u^2+\theta$ is $u^4+u^2+\delta$, just the square of the input. The ratios are distinct by comparing the $\theta$ coefficients after cross multiplication. For $\epsilon=0$ a nonzero ratio lies in the base field and cannot equal one, hence is outside $U$. Thus the savings set rotates by $w$. Each forbidden site excludes $q/2$ rotations out of $q+1$.

## Limits

Three forbidden sites need not pass the union bound. This constructs rank profiles, with no assertion of optimality outside the paper's specific helper model. I did not test code implementations.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) — No direct use. Rotating a finite norm-one circle does not control a continuous noncommuting gauge integral.
