---
name: Exact endpoint energy of a time slab
does: Eliminate piecewise linear interior time nodes and retain the two exact endpoint multipliers.
use_when: A coarse problem needs a norm that stays accurate when high spatial modes are unresolved in time.
kind: multiscale
field: Numerical analysis of parabolic equations
status: proved
checked: CHECKED by Codex by exact one-step integration and verification of the characteristic root.
source: https://arxiv.org/pdf/2612.41044v1 — §3, Lemma 11, (30)–(47), Theorem 12 and Lemma 18
found: 2026-12-26
---

## Statement

PROVED. For $h>0$, positive integer $m$, a finite-dimensional real Hilbert space and a positive definite self-adjoint $A$, minimize
$$\int_0^{mh}(\langle Au,u\rangle+\langle A^{-1}u',u'\rangle)\,dt$$
over continuous functions affine on each uniform step, with endpoints $a,b$. The minimum is
$$\tfrac12\langle\theta_+(hA)(a+b),a+b\rangle+\tfrac12\langle\theta_-(hA)(b-a),b-a\rangle.$$
For $x>0$ put $\rho=\sqrt{1+x^2/12}$, $z=(\rho-x/2)/(\rho+x/2)$, $\theta_\pm(x)=\rho(1\mp z^m)/(1\pm z^m)$.

## Why it works

CHECKED. In one mode $x=h\mu$, the step cost between $s,t$ is $c(s^2+t^2)+2dst$ with $c=x/3+1/x$, $d=x/6-1/x$. Thus $c^2-d^2=\rho^2$ and $z=-d/(c+\rho)$. Interior nodes satisfy $dp_{i-1}+2cp_i+dp_{i+1}=0$. Combine $z^i\pm z^{m-i}$ to fit the endpoints. Summing the quadratic form against its stationary values leaves only $a(cp_0+dp_1)+b(cp_m+dp_{m-1})$ in the scalar mode. Substitution gives the multipliers. For $m=1$ these are $c+d$ and $c-d$ as required.

## Limits

Use $0^0=1$ at $x^2=6$. The root is negative above this value. A continuum exponential in its place loses the sign. The formula assumes a constant reference operator and an exact uniform mesh. Equivalence for varying PDE coefficients and the complete iterative solver were not checked.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, open as a comparison on a quadratic reference slab. Eliminate the free interior modes before pricing the boundary error. Check the constant mode first, since $\theta_+(x)\to0$ for fixed $m$ as $x\to0$. Absent an independent non-Abelian bound it leaves the same low modes as an Abelian theory.
