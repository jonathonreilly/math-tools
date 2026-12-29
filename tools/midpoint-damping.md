---
name: A flat damping test for stage-based relaxation
does: Separates strict dissipation at sampled stages from eventual acceptance of the unmodified step.
use_when: A proof uses the sign of a step-dependent loss to dominate a higher-order error.
kind: counterexample
field: Numerical ODEs
status: claimed
checked: CHECKED by Codex, counterexample here to Theorem 4. Lean checked both cleared integer inequalities in work/Midpoint.lean.
source: https://arxiv.org/pdf/2612.40997v1 §3.1 (26) and Theorems 3–4, pp. 7–9, compare §3.2 Theorem 6
found: 2026-12-26
---

## Statement

**ARGUED** source claim under test. For an order-$p$ Runge–Kutta method with smooth field $f$, stage states $k_j$, derivatives $f_j$ and weights $b_j$, Theorem 4 asserts that $\sum b_j\langle k_j,f_j\rangle<0$ implies the factor (26) equals one at sufficiently small steps. The following **CHECKED** counterexample uses strict negativity at every positive step. It is my test of the paper.

Take the Euclidean plane, $f(x,y)=(-y,x)-y^4(x,y)$, start $z=(1,0)$, and use explicit midpoint with $k=z+hf(z)/2$, $v=f(k)$, update $z+hv$. Then $\langle w,f(w)\rangle=-w_2^4\|w\|^2\le0$, with strict negativity at the weighted stage $k=(1,h/2)$. For every $h=2/n$ with $n$ a positive integer the full step increases squared norm, hence (26) gives a factor strictly below one.

## Why it works

**CHECKED.** Write $(a,b)=n^5v=(-n^4-n,n^5-1)$. The sampled inner product has numerator $na+b=-n^2-1$. The squared norm increase times $n^{12}$ is
$$(n^6+2a)^2+(2b)^2-n^{12}=4n^7(n-1)+4n^2+4>0.$$
Thus $-2\langle z,v\rangle/(h\|v\|^2)<1$ even before subtracting the nonnegative safety term and clipping at one. The mechanism is that damping vanishes to fourth order along the tangent, so its step contribution is smaller than the rotational overshoot.

## Limits

The sign and an $O(h^{-1})$ upper bound in the proof give no divergent lower bound. This test has zero initial dissipation. It does not challenge Theorem 6 under strict initial dissipation. Lean 4.33.1 checked the two integer signs only (sampled, overshoot), with propext, Classical.choice and Quot.sound. The reduction and limiting argument are by hand. Other order claims are unaudited.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) — No direct use. The analogy is a warning against inferring a cutoff-uniform decrement from a strict sign on each mesh.
