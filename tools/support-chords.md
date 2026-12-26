---
name: Rigidity from equality of averaged chord energies
does: Recover a scalar-affine motion on the equilibrium support from harmonic logarithmic capacity.
use_when: A variational extremum is harmonic and each off-diagonal integrand is subharmonic.
kind: rigidity
field: Several complex variables
status: proved
checked: Reader checked the equality case, support upgrade and independent chord argument. Other capacities not checked.
source: https://arxiv.org/pdf/2612.40132v1 §3.1, Theorem 1.4 and Corollary 3.1, pp. 18–19
found: 2026-12-26
---

## Statement

PROVED. Let F_λ be a jointly continuous motion of a compact K⊂ℂᵐ of positive logarithmic capacity over the unit disk, holomorphic pointwise, injective at each λ and based at the identity. Define U as the supremum over probabilities on K of the average of \(\log|F_\lambda(x)-F_\lambda(y)|\) under two independent draws. If U is finite harmonic, each maximizer at zero remains maximizing, and on its support S every distinct chord retains its complex line direction. If S lies in no complex affine line then on S one has \(F_\lambda(x)=a(\lambda)x+b(\lambda)\) with a nowhere zero scalar and a,b holomorphic.

## Why it works

CHECKED. The fixed maximizing measure is nonatomic. Its average is subharmonic by a common upper bound on compact parameter sets, reverse Fatou and integration of the submean inequality. Subtract U and apply the maximum principle at zero. Every circular mean deficit now integrates to zero. It is nonnegative and continuous off the diagonal, hence zero at every distinct support pair. For a nonvanishing holomorphic chord v, harmonicity of log‖v‖ forces equality in \(\|v\|^2\|v'\|^2\ge|\langle v,v'\rangle|^2\). Thus the projective direction is constant. Compare two independent chords based at one point and their difference to force a common scalar, then compare every other chord to one of these two.

## Limits

Only the support is constrained. In a complex line the direction condition carries no information. Approximate mean equality alone gives no uniform support bound.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen. The Wilson pressure is not known to meet a harmonic envelope with such pointwise equality.
