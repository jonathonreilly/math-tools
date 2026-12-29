---
name: Exponential smoothing after a transitive Gibbs pin
does: Turn one small positive Laplace test into bounds for all fixed powers of the likelihood ratio.
use_when: Normalized Gaussian revelations have ordered tilt parameters and a symmetry permutes the terminal states transitively.
kind: concentration
field: Spin glass fluctuations
status: proved
checked: CHECKED by Codex by expanding the joint density and deriving the small-tilt bound. No verification of the SK positive window or the continuum hierarchy.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-low-temperature-Sherrington-Kirkpatrick-fluctuation-scale-September-24-2026/The-low-temperature-Sherrington-Kirkpatrick-fluctuation-scale-September-24-2026.pdf §7, augmentation and one-dimensional estimates (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-low-temperature-Sherrington-Kirkpatrick-fluctuation-scale-September-24-2026/build/sections/fluctuations.tex#L499-L627) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-low-temperature-Sherrington-Kirkpatrick-free-energy-limiting-law-September-24-2026/The-low-temperature-Sherrington-Kirkpatrick-free-energy-limiting-law-September-24-2026.pdf §4, stopped change of measure (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-low-temperature-Sherrington-Kirkpatrick-free-energy-limiting-law-September-24-2026/build/sections/04-reduction.tex#L57-L172)
found: 2026-12-28
---

## Statement

PROVED for the spin hierarchies, with the one-level device credited to Aronow and Lopatto. CHECKED finite formulation. Take independent standard Gaussian vectors $g_0,\ldots,g_L$, a finite nonempty label set $S$, affine forms $H_\sigma$ on these vectors, and $0<v_1\le\cdots\le v_L\le a$. Define
$$F_L=a^{-1}\log\left(|S|^{-1}\sum_\sigma e^{aH_\sigma}\right),\qquad
 F_{i-1}=v_i^{-1}\log E_{g_i}e^{v_i F_i}.$$
Assume blockwise orthogonal transformations preserving the levels permute the forms transitively. Write $G=F_0(g_0)$, $K(s)=\log E e^{s(G-EG)}$. For $0<\lambda\le v_1$ (or $\le a$ if $L=0$), $G$ plus an independent rate-$\lambda$ exponential has a log-concave density. Along a family with $s>0$, $s/\lambda\to0$ and $K(s)\to0$,
$$s^2(\operatorname{Var}G+\lambda^{-2})=O(K(s)+(s/\lambda)^2),\qquad
\|e^{sG}/Ee^{sG}\|_p=1+o(1)$$
for each fixed $1\le p<\infty$. The paper only needs boundedness.

## Why it works

CHECKED. Each revelation has conditional density multiplier $e^{v_i(F_i-F_{i-1})}$. Append the Gibbs label of probability $e^{a(H_\sigma-F_L)}/|S|$. The original law of $G$ survives marginalization, and by transitivity also survives fixing any one label. With $v_{L+1}=a$, the log density for this label and smoothed value $z$ on $z\ge G$ is, up to a constant,
$$-\|g\|^2/2+aH_\sigma-\lambda z-(v_1-\lambda)G-\sum_{i=1}^L(v_{i+1}-v_i)F_i.$$
All continuations are convex by Hölder. Apply Prékopa’s marginal theorem (CITED). For the centered smoothed variable $Z$ of deviation $d$, $\log Ee^{sZ}=K(s)-s/\lambda-\log(1-s/\lambda)$. A centered log-concave density gives $P(Z\ge cd)\ge c$ and exponential tails on scale $d$ (PROVED in the scale paper via survival secants and fourth moments). On that event $e^{sZ}-1-sZ\ge (scd)^2/2$, and it is nonnegative elsewhere. This bounds $sd$. Integrating the tails gives $\log Ee^{psZ}=O((psd)^2)$ for small $psd$. Jensen removes the independent noise.

## Limits

The transitive pin is essential to this argument. A mixture of log-concave laws need not be log-concave. The stop concerns a deterministic transform. Conditioning the Gaussian data on a tail event would require a new argument. No estimate is uniform for arbitrary increasing $p$.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED · failed for a direct pin. Gauge transformations preserve plaquette traces, so even two link configurations with different traces occupy distinct orbits. The disorder symmetry required for a single pinned law is missing.
- Spin glasses in an external field (2026-12-28) · ARGUED · untested. For fluctuations below the Almeida–Thouless line, first check whether a pin costs a growing change of measure. A deterministic field breaks the zero-field transitivity.
