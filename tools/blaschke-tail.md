---
name: Blaschke recurrence with a prescribed Fourier tail
does: Eliminate every free harmonic in a one-sided fractional-energy minimization and recover the leading constant.
use_when: A degree-one phase is approximately analytic, its angular derivative is band limited and one low mode is fixed.
kind: bound
field: Harmonic analysis and quantum transport
status: proved
checked: Codex checked the recurrence, boundary term, dual weight norm and matching truncated sequence by hand.
source: https://hexagonmath.org/2612.05782v1 §§2–4, calibrated rigidity, sharp lower bound and matching train
found: 2026-12-22
---

## Statement

PROVED with CITED degree-one rigidity. Use normalized measure on the circle, $v=\sum v_k e^{ik\theta}$. Fix $0<a<1$ and finite $P\ge(1+a^2)/(1-a^2)$. For real trigonometric polynomials $\nu$ of degree at most $M$ with $\nu_0=1,\nu_1=a,\|\nu\|_2^2\le P$, put $g=\exp(i\int^\theta\nu)$ and $N_-=\sum_{k<0}|k||g_k|^2$. Then
$$\inf N_- \sim a^{2M+2}/((1-a^2)M).$$
The choice $\nu_k=a^{|k|}$ for $|k|\le M$ attains the leading term.

## Why it works

Small $N_-$ puts the phase near a Blaschke factor in the homogeneous half-derivative seminorm (Deng–Sun–Wei, CITED). The power cap gives compactness excluding escape of its zero to the boundary. The first mode of $|g|^2=1$ controls the missing mean. Calibration fixes the zero up to $O(\sqrt{N_-})$. After a constant rotation write $g=B_a e^{i\phi}$, $B_a=(z-a)/(1-az)$, with $\|\phi\|_{H^{1/2}}=O(\sqrt{N_-})$, $\|\phi\|_\infty=o(1)$. The nonlinear remainder is smaller by the latter factor.

Set $x_n=i\phi_{-n}$ and $y_n=(iB_a\phi)_{-n}$ for $n\ge1$. Then $x_1=0$, $x_n=a^n/n$ for $n>M$. The denominator of $B_a$ gives $y_n-ay_{n+1}=x_{n+1}-ax_n$. Multiply by $a^{M-n}$ and sum to $M$:
$$a^{M-1}y_1+(1-a^2)\sum_{n=2}^M a^{M-n}y_n=x_{M+1}+ay_{M+1}.$$
CHECKED the plus sign by moving the last shifted term across. The identity $B_a(a)=0$ gives $y_{M+1}=O_a(a^{M+1}/M^2)$ by subtracting the constant denominator in the tail convolution. The squared dual norm of the weights against $\sum n|y_n|^2$ is asymptotic to $(1-a^2)/M$. Cauchy–Schwarz gives the bound and $x_n=0$ up to $M$ matches it by a geometric sum.

## Limits

The cutoff is on the angular velocity. The estimate is for fixed $a,P$. No uniformity as the pole approaches the circle. I did not reprove the quantitative rigidity theorem or audit the noise model.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested. Search for an adjoint recurrence killing all free local counterterms in a character expansion. Reject it if its dual norm diverges after conversion to physical units or if the endpoint is unknown. The scalar filter has no nonabelian selectivity.
- ARGUED — relevant to sharp higher-degree stability for circle-valued half-harmonic maps, where several moving zeros complicate calibration.
