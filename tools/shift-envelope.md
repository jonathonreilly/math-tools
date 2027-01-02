---
name: Shift-invariant extraction above a polynomial growth threshold
does: Construct a positive linear functional normalizing a spiky sequence while annihilating slower errors.
use_when: A product inequality has shifted defects and no regular variation or ratio limits.
kind: comparison
field: Commutative algebra
status: proved
checked: Codex checked the boundary term, normalization and domain of the shifts.
source: https://hexagonmath.org/2612.09433v1 §5 polynomial-killing mean (lines 633–730), §6 elimination lemma
found: 2026-12-29
---

## Statement

**PROVED.** Suppose \(b_n>0\) for n≥0, \(b_n=O_\rho(\rho^n)\) for every ρ>1 and \(\sup_n b_n/(n+1)^q=\infty\) for an integer q≥0. Put \(B_n=\sum_{k\ge0}2^{-k}b_{n+k}\). On the real vector space of f with \(|f_n|\le C_f B_n\) there is a positive linear functional Λ invariant under every fixed forward shift, with Λ(b)=1 and Λ(f)=0 whenever also \(f_n=O((n+1)^q)\).

## Why it works

**CHECKED.** Weight by \(t^{|n-N|}\) divided by the sum of these weights times B. For each t tending to one from below choose N so that \(B_N/(N+1)^q\) dominates \(2\sum_{m\ge0}(m+1)^q t^m+B_0\) by an unbounded factor. The weighted polynomial moment and boundary term at zero vanish. Adjacent weights differ relatively by at most \(1/t-1\), giving invariance in a free ultralimit μ. All shifts stay controlled since \(B_{n+1}\le2B_n\). Now \(B=b+B_{\cdot+1}/2\) gives μ(b)=1/2, so take Λ=2μ.

## Limits

This is not a probability average. Even constants may be annihilated. In a two-bound defect first verify envelope control by one bound, then apply polynomial smallness from the other. The order of iterated means cannot simply be exchanged. I did not verify all resolution length estimates.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED · Failed as a method for a pressure sequence assumed bounded at fixed physical side. Such boundedness, itself an open input, is incompatible with the super-polynomial-ratio premise even for q=0. A divergent count of states could instead be tested against a separate subexponential upper estimate, currently absent.
