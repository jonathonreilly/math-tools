---
name: Scheduling capacity zeros with an injective second coordinate
does: Prescribe countably many polar images while keeping capacity positive on their accumulation set.
use_when: Collapsing a geometric code would destroy injectivity unless another coordinate retained its digits.
kind: counterexample
field: Potential theory
status: proved
checked: Reader checked summability, separation, the all-measures bound and the shear. Other capacity comparisons not checked.
source: https://arxiv.org/pdf/2612.40132v1 §2.1, Theorem 1.1, equations (2.1)–(2.4), pp. 6–7
found: 2026-12-26
---

## Statement

PROVED. Let Z={a_j:j≥1} consist of distinct nonzero points isolated in Z in the open unit disk, with relative limit set A. In ℂ² there is a compact K and a jointly continuous family of ambient homeomorphisms F_λ, F₀=id, holomorphic in the disk parameter at each point, with logarithmic capacity zero exactly on Z and discontinuities exactly on A. Capacity means \(\exp(-\inf_\mu\iint\log(1/|x-y|)\,d\mu(x)d\mu(y))\) over probabilities on the image. On A∪{0} it has a uniform positive lower bound.

## Why it works

CHECKED. Set \(L_j=\lceil\log(1/\min(1,\mathrm{dist}(a_j,A\cup\{0\})))\rceil,\ N_0=0,\ N_j=N_{j-1}+1+L_j\).
For binary digits ω_n take the two sums with coefficients \(p_n=8^{-n}\prod_{N_j\le n}(a_j-\lambda)\) and \(b_n=e^{-4^n}\) respectively, with K the image at zero. The second coordinate separates codes. First differences at n give first-coordinate separation ≥2|p_n|/3 by the ratio bound 1/4. Fair bits first differ there with probability 2⁻ⁿ. On A∪{0} the extra expected log cost is ≤\(\sum_j 2^{1-N_j} L_j\le2\). At a_j the first coordinate is constant per length-N cylinder for N≥N_j. Its second-coordinate tail diameter is ≤\(2e^{-4^{N+1}}\). Every probability has collision probability ≥2⁻ᴺ on those cylinders, forcing infinite log energy. Extend the first-coordinate series as a function of the second real coordinate by interpolating digit functions linearly on gaps, constant outside the hull. Shear the first coordinate by this function at λ minus its value at parameter zero.

## Limits

CITED continuity argument. Away from the closure all step multipliers locally have a positive lower bound giving inverse Hölder control, hence dominated convergence for a fixed extremizer. At zero-capacity images use upper semicontinuity. The second complex coordinate is essential to this construction.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. The counterexample warns against inferring continuity of a singular energy from injectivity and Hausdorff convergence alone.
