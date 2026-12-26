---
name: Testing near equality on data that will disappear
does: Convert tightness of a one-sided comparison into small expected absolute local first variations.
use_when: Intermediate test functions can be changed on disjoint supports erased by the next step.
kind: rigidity
field: Variational methods and random media
status: proved
checked: Checked the scalar optimization, admissible sign choice and failure with deterministic signs (Codex, by hand)
source: OpenAI 261 [§7, admissible tests and §9, adaptive affine adjustment](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Pure-Point-Spectrum-for-the-Two-Dimensional-Anderson-Model-at-Every-Positive-Disorder-September-23-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED on intermediate cell ports. CHECKED general form. Let $Q$ be a random positive semidefinite real quadratic form, $B_Q$ its polarization, $f$ current data, and $Y$ an integrable final cost. Suppose $\mathbb E Q(f)\le\mathbb E Y+e$. For a finite collection $\psi_j$, assume the numbers $h_j=B_Q(f,\psi_j)$ are measurable in the permitted information before the next operation. For each allowed choice of measurable signs put $\varphi=\sum_j\sigma_j\psi_j$. Suppose in particular the signs of $h_j$ are allowed and, for $0<t\le t_0$,

$$
 \mathbb E Y\le\mathbb E Q(f-t\varphi)+\delta,\qquad
 \mathbb E Q(\varphi)\le M,
$$

with the *same* final cost and finite nonnegative errors and bounds. Then

$$
 \mathbb E\sum_j|h_j|\le(e+\delta+t^2M)/(2t).
$$

This tends to zero with $e+\delta$ for fixed $M,t_0>0$.

## Why it works

CHECKED. Choose the signs before the unobserved restoration. Expand the square to obtain the bound and use $t=\min(t_0,\sqrt{(e+\delta)/M})$ when both numerator and denominator are positive. If the error is zero let $t\downarrow0$. If $M=0$ use $t_0$.

PROVED application. The supports are disjoint tiles. Subtract each tile's central affine value before multiplying by a cutoff of slope $O(1/R)$. The resulting $O(R)$ amplitude has bounded increments after cutoff. Only ports absent from the final comparison are changed. Disjointness controls the local increments. A separate energy estimate controls the possibly nonlocal quadratic cost.

## Limits

CHECKED. Deterministic signs are insufficient. Let $Q(x,y)=(x+\xi y)^2$ for a fair sign $\xi$, $f=(1,0)$, $\psi=(0,1)$, $Y=1$. Every deterministic sign passes with zero error and $|h|=1$. I did not verify all information restrictions in the random hierarchy.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, open and worth testing. Compare two consecutive slab integrations with boundary data varied only on links eliminated in the second. Check first whether the final partition ratio really ignores these variations and whether choosing their signs is legal before the hidden integral. Dependence of the final measure on a changed interior source kills the argument. Tight comparison would still have to be established.
