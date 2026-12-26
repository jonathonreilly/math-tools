---
name: Cancel drift in a backwards heat representation
does: Bound the full-time product of a planar advected heat evolution with a static weak cubic multiplier.
use_when: The free term lacks the spatial derivative that makes the forced convolution integrable.
kind: decay-and-gaps
field: Fluid dynamics
status: proved
checked: Codex checked the reversed semigroup identity, energy factor and weak norm scaling.
source: https://arxiv.org/pdf/2612.41203v1, pp. 11–12, 14, 28–29, Lemmas 2.3 and 5.1, (5.2)–(5.3)
found: 2026-12-26
---

## Statement

PROVED. In \(\mathbb R^2\) put \(S_\alpha(t)g=(e^{t\Delta}g)(\,\cdot-\alpha te_1)\), \(\alpha>0\). For \(f\in L^{3,\infty}\), \(g\in L^2\) spatial vectors, and \(F\in L^2((0,\infty)\times\mathbb R^2)\) matrix valued, with \(P\) the Leray projection,
\[
\|f\otimes S_\alpha(\cdot)g\|_2\le C\alpha^{-1/3}\|f\|_{3,\infty}\|g\|_2,\quad
\left\|f\otimes\int_0^t S_\alpha(t-s)P\operatorname{div}F(s)\,ds\right\|_2
\le C\alpha^{-1/3}\|f\|_{3,\infty}\|F\|_2 .
\]
Left norms are on all positive space-time. The constant is absolute.

## Why it works

CHECKED for \(s\ge t>0\), \(S_\alpha(s)S_{-\alpha}(s-t)=S_\alpha(t)e^{2(s-t)\Delta}\). Differentiate in \(s\) and integrate to infinity, where the product applied to \(g\) vanishes in sup norm. Split the resulting \(-2\Delta\) into one derivative on each factor. The reverse-drift gradient has squared space-time norm \(\|g\|_2^2/2\) by translation and heat energy. Minkowski in time reduces both bounds to convolving a spatial \(L^2\) function with
\(H_\alpha(x)=\int_0^\infty(\sqrt s+|x-\alpha se_1|)^{-3}ds\).
The heat gradient and projected divergence kernel obey this majorant before integration. Since \(H_1\le2/(|x_1|+x_2^2)\), the superlevel volume is \(O(\lambda^{-3/2})\). Scaling \(\alpha H_1(\alpha x)\) gives \(\alpha^{-1/3}\) in weak \(L^{3/2}\). CITED Lorentz convolution into \(L^{6,2}\) followed by multiplication by weak \(L^3\) finishes.

## Limits

Uniformity fails at zero drift. The time-reversed parameter still acts for positive time. I did not verify the later nonlinear asymptotic expansions.

## Tried on

- Yang–Mills (2026-12-26) ARGUED, failed on the obvious transplant. There is no preferred drift in the isotropic box, and the constant diverges as the drift is removed.
