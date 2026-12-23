---
name: "Inverse Laplacian interpolation on a torus"
does: "Bound a sum of Green energies by a geometric mean of two ordinary norms without a factor of the side length."
use_when: "Mean-zero local increments are numerous and a spectral-radius bound loses the square of the side."
kind: "bound"
field: "Random Schrödinger operators"
status: "proved"
checked: "Scan author checked the Fourier normalization, optimizing radius and aggregation by Hölder."
source: "Yang and Yin, https://arxiv.org/pdf/2612.36895#page=21, Lemma 4.1 and use after (4.47)."
found: 2026-12-23
---

## Statement

Let $\Delta$ be the unscaled positive nearest-neighbour Laplacian on $(\mathbb Z/L\mathbb Z)^d$ with $d\ge3$. For any finite family of mean-zero vectors in counting norms,
$$\sum_j\langle v_j,\Delta^\dagger v_j\rangle\le C_d\left(\sum_j\|v_j\|_1^2\right)^{2/d}\left(\sum_j\|v_j\|_2^2\right)^{1-2/d}.$$

## Why it works

Split nonzero frequencies at $r$. Low modes cost $C_d r^{d-2}\|v\|_1^2$ by the maximum Fourier coefficient, high ones $C_dr^{-2}\|v\|_2^2$ by Parseval. For $v\ne0$ take $r=(\|v\|_2/\|v\|_1)^{2/d}$. Sum by Hölder.

## Limits

Dimension two has a logarithmic obstruction. A delocalized lowest mode can still cost order $L^2$. Scaling the Laplacian scales the inverse reciprocally.

## Tried on

- Yang–Mills mass gap (2026-12-23). Open only after a comparison to a spatial Laplacian. Check one soft scalar mode and its mean first. The heat-bath generator acts on functions of the configuration, so the Fourier proof does not apply directly.
