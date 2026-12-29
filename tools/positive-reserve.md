---
name: Spreading a nonnegative loss with an inverse operator
does: Makes a pointwise inequality strict even where the original loss vanishes.
use_when: A local cost can be shaped by a linear operator with a positivity improving inverse and the perturbed loss stays nonnegative.
kind: local-to-global
field: Geometric analysis
status: proved
checked: CHECKED by Codex by hand for a one-sided perturbation and for the strict sign. Smooth geometric dependence is assumed in the abstract version.
source: https://doi.org/10.5281/zenodo.25644145 §15.3 Proposition 15.6 pp. 62–63, especially (15.5)–(15.9)
found: 2026-12-28
---

## Statement

**PROVED** on the sphere in the source. **CHECKED** general version. Let a linear operator $L$ on functions on a compact space have $L1=\ell\ge\ell_0>0$. Suppose $Lf=E\ge0$ for some $f$ with $c=\min f>0$. For $0<s\le1$, set $h_s=s(f-c/2)$. Suppose $F_s\ge0$ and $F_s\ge E-\eta_s$ pointwise for a number $\eta_s\le c\ell_0/4$. Then
$$h_s\ge sc/2,\qquad Lh_s-F_s\le-sc\ell_0/4.$$

## Why it works

**CHECKED.** Since $F_s$ dominates both $0$ and $E-\eta_s$, it dominates their convex combination $s(E-\eta_s)$. Subtract the constant before scaling. This eliminates a case split and tolerates uniform one-sided continuity without any specified modulus. The paper uses $L=(2/e)(1-\Delta_{S^2})$, $e=\exp(1)$, and $E$ the accumulated squared shear plus half the squared expansion. Moving the section by $-h_s$ changes the outgoing expansion to $Lh_s-F_s$. The other expansion remains negative by continuity at the chosen cut.

## Limits

**CHECKED.** A change of sign in the loss or degeneration of $\min f$ can destroy the conclusion. The geometric use needs a smooth common range of generators and a nontrivial flux.

## Tried on

- Yang–Mills (2026-12-28). **CHECKED, worked on a finite walk** in [exchange-potential](exchange-potential.md). **ARGUED, open** on Wilson slabs. A uniform spread estimate for the loss is required. Check for pairs of sectors that remain separated through every fixed number of steps.
