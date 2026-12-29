---
name: Absorbing a reciprocal phase by a causal contraction
does: Remove a singular Fourier phase while preserving radial support and a total Fock moment cap.
use_when: Separate kernel perturbations diverge near a soft endpoint but the same phase acts before squaring.
kind: comparison
field: Quantum field theory
status: proved
checked: CHECKED by Codex (verifying the Fourier sign, weighted layer integral and commuting-energy argument).
source: https://hexagonmath.org/2612.07465v1 §9.2–9.3, radial contraction and Gram transfer
found: 2026-12-27
---

## Statement

PROVED. Extend $L^2(0,\infty;dr)$ by zero and use the unitary Fourier transform with negative exponent. Write $Jf(r)=rf(r)$. For $c\ge0$ there is a contraction $T_c$ preserving every support threshold $[b,\infty)$ such that for $Jf\in L^2$,
$$
\mathcal F(JT_cf)(x)=e^{ic/x}\mathcal F(Jf)(x)\quad\text{a.e.}
$$
Use it fiberwise for measurable $c=c(v,\theta)\ge0$ with measurable lower limit $b(v,\theta)\ge0$ and flat radial measure. Let $v\ge0$ be the fiber energy. For any normal bosonic Fock state $\rho$ with finite total $p$-moment of $v+\delta r$, $\delta\ge0,p>0$, the loss channel with one-body contraction $T$ produces a normal state $\sigma$ satisfying
$$
\operatorname{Tr}\sigma\,d\Gamma(v)^p\le \operatorname{Tr}\rho\,d\Gamma(v+\delta r)^p.
$$
For finite mean particle number the normal and anomalous covariances become $T\gamma T^*$ and $T\alpha T^t$. Thus one intertwining before taking products also handles complex pairings on bounded tests.

## Why it works

CHECKED. Regularize $x$ to $x-iy$, $y>0$. The exponent has real part $-cy/(x^2+y^2)$ and $(x-iy)^{-1}=i\int_0^\infty e^{-yt-itx}dt$. Power series and the strong boundary limit yield a causal isometry $S$ on the half-line. For $P_b=1_{(0,b)}$, $P_bS=P_bSP_b$. Integrate $\|P_bSJf\|^2\le\|P_bJf\|^2$ against $2b^{-3}db$ to extend $J^{-1}SJ$ contractively. Lift $T\oplus\sqrt{1-T^*T}$ as a column isometry and discard the environment. Retained and lost energies commute and sum to input total $v$, so scalar monotonicity applies to every positive power.

## Limits

The opposite sign destroys the bounded regularization. The output may have no radial upper cutoff. No preservation of total $v+\delta r$ is asserted. The paper's residual square estimates and extension to unbounded physical probes were not checked.

## Tried on

- Yang–Mills (2026-12-27). ARGUED, no application seen. A positive Euclidean transfer multiplier is not a common reciprocal phase. Inspect the unprojected radial factor before attempting any Fock comparison.
