---
name: Pair-anchored subtraction of mixed detector terms
does: Isolate a two-detector amplitude without modeling the mixed one-detector contribution.
use_when: Common hard factors leave three distinct recoil powers in a normalized correlation.
kind: comparison
field: Collider energy correlations
status: conditional
checked: Codex checked the normalization, cancellation and error amplification algebra. No shower replay.
source: https://arxiv.org/pdf/2612.35626v1 §§3.1–3.5, especially (3.37), (3.42), (3.45)–(3.47), §4.2
found: 2026-12-26
---

## Statement

ARGUED physical ansatz, PROVED conditional extraction. Keep energy $Q>0$ and detector coordinates $0<\zeta_1,\zeta_2<1$ fixed in the frame of an ordered pair of nearly opposite anchors. Let $z=(1-\cos\theta_{ij})/2<1$, $x=(1-z)^{-1/2}$, $J=\prod_{a=1,2}[\zeta_a(1-\zeta_a)]^{-3/2}$ and $R$ be the anchor energy correlation with two extra energy detectors divided by that without them (denominator nonzero). Assume
$$Q^2 R/J=\Omega_2/16+B/x+C/x^2$$
at the sampled recoils with $B,C,\Omega_2$ fixed there. Put $Y=x^2 Q^2R/J$, $D_{ij}=(Y_i-Y_j)/(x_i-x_j)$. For nonzero denominators,
$$\Omega_2=16(D_{12}-D_{34})/(x_1+x_2-x_3-x_4).$$
The boost test is collapse at fixed $\tfrac12\log[(1-\zeta_1)\zeta_2/(\zeta_1(1-\zeta_2))]$.

## Why it works

PROVED. The first operation removes the purely perturbative contribution. The second removes the mixed source even when its soft matrix element changes because a radiated gluon carries color. CHECKED by applying the two slopes to $1,x,x^2$ separately. The distinctive step is the anchor choice and recoil normalization that make the unknown mixed source a linear coefficient.

## Limits

ARGUED. Shared evolution inside an integral does not imply exact cancellation outside it. The power model neglects logarithmic and power corrections and is tested on showers. CHECKED. If each $Y$ has error at most $e$, the final error is bounded by $32e(|x_1-x_2|^{-1}+|x_3-x_4|^{-1})/|x_1+x_2-x_3-x_4|$. Narrow bins can amplify residuals.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no direct use. A Wilson defect already cancels the extensive term. Extra scale differences could remove the very finite term one seeks. Test the proposed subtraction on a constant residual before fitting any data.
