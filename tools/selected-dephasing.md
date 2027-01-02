---
name: Gaussian dephasing on a separated subfamily
does: Lower-bound a second moment of an oscillatory sum when only selected phases separate from all other phases.
use_when: Many contributions have distinct linear responses to a tiny random perturbation but the remaining responses can coincide.
kind: bound
field: Hyperbolic dynamics
status: proved
checked: Codex checked Fourier damping, diagonal lower bound and the cost of the unseparated remainder.
source: https://arxiv.org/pdf/2612.37561v1 §§5.5–5.6, (5.22)–(5.26), Lemma 6 and Appendix A.6, pp. 19–20, 52
found: 2026-12-31
---

## Statement

PROVED estimate, with the separation scale left explicit. For $T\ge1$, take finitely many real $t_i$, vectors $v_i\in\mathbb R^m$ with $|v_i|\le CT$, complex $|a_i|\le1$, and one shared standard Gaussian vector $Z$. Let
$$R_i=t_i+\sigma v_i\cdot Z,\qquad W_i=a_i R_i e^{-(R_i-T)^2}e^{ibR_i},$$
with $b,\sigma>0$. Assume $\sigma CT\le1/8$ (a sufficient choice here). On a subset $S$ require $|a_i|=1$, $|t_i-T|\le1/4$, and $|v_i-v_j|\ge\delta>0$ for every $i\in S$, $j\ne i$ in the full list of size $N$. Then for absolute $C_0$,
$$E|\sum_i W_i|^2\ge \tfrac18e^{-1/2}T^2|S|-C_0N^2(1+T)^2e^{-\sigma^2 b^2\delta^2/4}.$$

## Why it works

CHECKED. On a selected diagonal, probability at least $1/2$ gives $|R_i-t_i|\le1/4$ by Chebyshev, so $|R_i|\ge T/2$. For mixed terms Fourier invert $xe^{-(x-T)^2}$, whose transform has modulus $\sqrt\pi|T-is/2|e^{-s^2/4}$. The shared Gaussian gives damping from the squared norm of $b(v_i-v_j)+s v_i+t v_j$. Bound that square below by $b^2\delta^2/2-2C^2T^2(s^2+t^2)$, absorbing the loss in the Fourier Gaussians. Leave the entire unselected sum squared intact and nonnegative.

## Limits

The argument produces a large realization, with an additional tail estimate needed to restrict its size. In the paper $\delta\gtrsim T^{-q}$ and $b=\sigma^{-1}T^{q+2}$ beat exponentially many terms. I did not check the orbit construction, resonance trace formula or viscosity limit.

## Tried on

- Yang–Mills (2026-12-31). ARGUED, no direct use. The conclusion concerns some perturbed phases, whereas the required pressure is at the prescribed real coupling.
- Fast dynamo problem (2026-12-31). PROVED use for generic volume-preserving Anosov fields in the paper's setting. ARGUED obstacle to a fixed-field version — changing periods may be essential to avoid cancellation.
