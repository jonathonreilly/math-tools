---
name: Completing a corner coherence by a finite product mixture
does: Realize a diagonal plus one conjugate pair of opposite-corner entries as a sum of product effects.
use_when: Positivity gives a norm cap on one surviving coherence and the failure effect must itself be separable.
kind: construction
field: Quantum information
status: proved
checked: CHECKED the phase characters, two-phase interpolation and cellwise positivity by hand. Full operational success classification not replayed.
source: https://github.com/diegoxfx/quantum-spin-preprints/blob/aa09278d736df9a3bc8766fed7d20906d8c2c20f/papers/bell-patterns/bell-patterns.pdf §§3.2–3.3, p. 4, also the phase twirl in the crossing paper §6
found: 2026-12-28
---

## Statement

PROVED for four flags, CHECKED for every $n\ge2$. For real $a$ and complex $v$ on $n$ binary factors, $aI+v|0^n\rangle\langle1^n|+\bar v|1^n\rangle\langle0^n|$ is a finite sum of positive product matrices exactly when $a\ge |v|$. For orthogonal cells labelled by a product basis of extra registers the criterion applies separately in each cell. Hence $I-t(I+v|\!0^n\rangle\langle1^n\!|+\text{adjoint of the cross term})$ has such a completion for $0\le t\le1/(1+|v|)$.

## Why it works

CHECKED. The corner minor forces the inequality. For $a>0$ mix two opposite unit phases so their mean is $v/a$. For each chosen phase take local matrices $\begin{pmatrix}1&z_i\\\bar z_i&1\end{pmatrix}$ with unit entries $z_i$ multiplying to that phase. Randomize the first $n-1$ by independent cube roots of unity, compensating on the last. Surviving exponents in $\{-1,0,1\}$ must agree modulo three, hence all agree. Only the diagonal and the two corners survive. Multiply by $a$. Zero $a$ is trivial. In the paper the two patterns give $v=-(1+e^{i\sigma})/2$ for each signed eigenangle sum $\sigma$, hence $\max|v|=\cos(\min\operatorname{dist}(\sigma,2\pi\mathbb Z)/2)$.

## Limits

ARGUED. A separable decomposition can still lack a local implementation. Binary random signs leave both orientations indistinguishable.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · No direct use. Applying this independently in local color bases would require a compatible global product basis.
- Single-copy Bell crossing (2026-12-28) · PROVED for a two-pattern separable completion. General local implementation remains open.
