---
name: Critical energy from first differing digits
does: Test finiteness of the least Riesz energy of a separated symbolic set by one series including endpoint corrections.
use_when: Dimension records exponential scale but the equality case depends on a slowly varying factor.
kind: counterexample
field: Fractal geometry
status: proved
checked: Reader checked the prefix minimum and polynomial correction. Ambient extension and disk attachment not checked.
source: https://arxiv.org/pdf/2612.40132v1 §2, Proposition 2.16, pp. 13–14
found: 2026-12-26
---

## Statement

PROVED, abstracted. Suppose a homeomorphic image of the full one-sided shift on B≥2 letters has distances between c a_n and C a_n for pairs first differing at n≥1, with 0<c≤C and a_n positive decreasing to zero. For u>0 its minimum probability energy with kernel distance to power −u lies between \(C^{-u}(B-1)S\) and \(c^{-u}(B-1)S\), where \(S=\sum_{n\ge1} B^{-n}a_n^{-u}\). Infinite values are allowed.

## Why it works

CHECKED. Put w_n=a_n^{-u}. Integrate w at the first difference by writing it as \(w_1+\sum_{j\ge1}(w_{j+1}-w_j)\mathbf1_{\text{same first j}}\). Each collision probability is a sum of squared cylinder masses ≥B⁻ʲ, with equality simultaneously for uniform independent digits. For planar digits in an M×M integer grid, B=M², take coefficients \(B^{-n/s}(1+n/L)^p e^{-\eta n\lambda}\) for 0<s<2, p>1/s, |λ|<1. Choose M large, η>0 small and L large so successive modulus ratios are uniformly below \(1/(1+\sqrt2(M-1))\). The tail cannot erase a leading difference. At u=s the series converges exactly for Re λ≤0, including equality because ps>1.

## Limits

The Bernoulli law minimizes the comparison energy exactly. It need not minimize the Euclidean energy. Without separation the upper bound can fail.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, untested. A tree of gauge-invariant boundary labels would need a comparison between kernel loss and first differing depth. Test a coarse bin containing distinguishable fine sectors before summing collisions.
