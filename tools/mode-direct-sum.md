---
name: Direct sum of Gaussian mode certificates
does: Multiply lower bounds on nondegenerate modes while adding both dimensions and component counts.
use_when: A product construction spends too many components and equal mixing weights matter.
kind: construction
field: Gaussian mixtures
status: proved
checked: Codex checked determinant matching and gave a compact perturbation proof.
source: https://doi.org/10.5281/zenodo.25646915 §§2–3, pp. 5–11, Proposition 3.1 and Theorem 1.1(a)
found: 2026-12-26
---

## Statement

PROVED. For \(i=1,2\) let \(f_i\) be equal-weight mixtures of \(k_i\ge1\) nonsingular Gaussian densities on \(\mathbb R^{d_i}, d_i\ge1\). Suppose each has \(m_i\) distinct maxima with negative definite Hessian. Then a mixture of the same type in dimension \(d_1+d_2\) with \(k_1+k_2\) components has at least \(m_1m_2\) such maxima.

## Why it works

CHECKED. Extend each component by a centered independent Gaussian in the missing coordinates. For block \(i\) choose the new precision \(\epsilon_i I\) with
\[
 \epsilon_i=2\pi\big[\alpha(k_1+k_2)/k_i\big]^{2/d_{3-i}} .
\]
With equal weights, dividing the density by \(\alpha>0\) gives \(f_1(x)e^{-\epsilon_1|y|^2/2}+f_2(y)e^{-\epsilon_2|x|^2/2}\). This converges locally in \(C^2\) to a sum with block-diagonal Hessian at each pair. Choose finitely many separated small balls with uniform strict concavity and a center-to-boundary drop. Both persist and supply new interior maxima, permitting iteration.

## Limits

The parameter can be arbitrarily small. No condition-number guarantee. A flat strict maximum alone gives no Hessian margin. The paper's quantitative shift bound and specific seed certificates were not replayed.

## Tried on

- Yang–Mills (2026-12-26) ARGUED. No direct use. Counting modes of a density gives no transfer spectral gap.
- Maximum Gaussian mixture mode count (2026-12-26) ARGUED, open. Combine certified planar seeds from [slab lifting](slab-lifting.md) and compare the product with the best same-budget construction.
