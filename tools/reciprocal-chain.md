---
name: Two-sided cancellation for geometric interactions
does: Isolate one geometric mode with independently prescribed left and right amplitudes in a signed chain.
use_when: An interaction between blocks is a sum of powers of distance and internal signs must alternate.
kind: construction
field: Computational geometry and spectral analysis
status: proved
checked: CHECKED by Codex by direct convolution, elimination and a three-position sign test
source: https://hexagonmath.org/2612.08365v1 · Section on compensating for distance, weights lemma through the calibration equations
found: 2026-12-26
---

## Statement

PROVED (finite-mode core). For distinct $0<b_k<\cdots<b_1=\beta<1$ (allow k=1), let $d=2k$, $P(z)=\prod_i(b_i-z)(1-b_i z)$ and $R=P/[(\beta-z)(1-\beta z)]$. Use coefficients of $Q=P+R(h+h'z^2)$ at positions $0,\ldots,d$, with reverse $Q^*=z^dQ(1/z)$. Both vanish at $b_2,\ldots,b_k$. For any prescribed pair $(Q(\beta),Q^*(\beta))$ solve with matrix
$$R(\beta)\begin{pmatrix}1&\beta^2\\\beta^2&1\end{pmatrix}.$$
The coefficients alternate if $|h|,|h'|<\beta$. For two blocks starting s positions apart, $s\ge d+1$, the bilinear sum with kernel $x^{\mathrm{distance}-1}$ is $x^{s-d-1}Q_i^*(x)Q_j(x)$.

## Why it works

CHECKED. Sum first from the facing edges, so exponents split into the gap and two offsets. Reversal fixes R and interchanges h and h′. The determinant is $R(\beta)^2(1-\beta^4)$. For m blocks spaced D apart take reverse responses $a_i\beta^{Di}$ and forward responses $a_i\beta^{D(m+1-i)}$. All i<j interactions at β become $a_i a_j\beta^{D(m+1)-d-1}$. With one unperturbed factor, flipping the final sign loses $2\beta$ in the negative internal score. PROVED in the paper for its full construction, squaring a left/right recurrence forces alternation even with many modes.

## Limits

Close roots make inversion expensive. Response size can be exponentially tiny. The interpolation identity alone does not force free signs or bound a discarded spectrum. I did not replay the source's Lean development or audit the bit complexity.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Test a time-slice observable against its translates to remove known isolated transfer modes. Failed as a stand-alone gap detector. At x=1 the unperturbed response is $(-1)^k\prod_i(1-b_i)^2$. Normalizing it costs $\prod_i((1+b_i)/(1-b_i))^2$ in coefficient norm, divergent for even one fixed physical energy sampled at vanishing lattice time. Try physical time steps only if leakage is independently bounded.
