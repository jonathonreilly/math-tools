---
name: Uniform spectral thresholds away from a collapsing Gaussian
does: Turn a smooth Fourier test bound into a uniform CDF estimate without a variance floor.
use_when: The limiting distribution can collapse to a point while the threshold stays separated from that point.
kind: bound
field: Quantum probability
status: conditional
checked: Assistant obtained the sharp abstract rate by using interval Fourier decay and a localized moment counterexample
source: https://arxiv.org/pdf/2612.37016 Thm 1.6 pp. 6–7, Thm 2.1 p. 8, §5.2 pp. 17–19
found: 2026-12-29
---

## Statement

PROVED in the paper with rate \(N^{-1/17}\) for its mean-field setting. CITED input there, a smooth-test estimate. CHECKED below is a sharpened abstract implication, with uniformity in the test function made explicit.

Let \(\mu_{N,t}\) be probability measures and \(\nu_t=\mathcal N(0,\sigma_t^2)\), allowing \(\sigma_t=0\). Suppose all second moments are bounded by \(M\), and for every smooth compactly supported \(g\),
\[
 \sup_t|(\mu_{N,t}-\nu_t)(g)|\le A N^{-1/2}
 \int (1+s^2)^{5/2}|\widehat g(s)|\,ds
\]
with the same \(A\) for all \(g,N\). For every fixed \(\lambda\ne0\), the supremum of the CDF differences in absolute value at \(\lambda\) is \(O_{M,A,\lambda}(N^{-1/12})\). This exponent is optimal for these hypotheses, even for a single fixed nondegenerate limiting Gaussian.

## Why it works

CHECKED. Truncate to \([-K,\lambda]\), \(K=\delta^{-1/2}\), costing at most \(2M\delta\) in the two tails. Convolve the indicator of this interval expanded or contracted by \(\delta\) at both ends with a nonnegative smooth unit-mass bump supported on \([-\delta,\delta]\), scaled from one fixed bump. These two functions sandwich the indicator. For small \(\delta\) the boundary strips avoid zero, and the Gaussian density at \(x\ne0\) is at most \(1/(|x|\sqrt{2\pi e})\) by maximizing over the variance. The limiting error is \(O_\lambda(\delta)\), also for the point mass.

The interval transform has modulus at most \(\min(K+|\lambda|+2\delta,2/|s|)\) in angular frequency. On \(|s|\le1\) pay \(O(K+|\lambda|+1)\). Above 1 integrate \(O(s^4(1+\delta|s|)^{-7})\) for \(O(\delta^{-5})\). Balance \(N^{-1/2}\delta^{-5}\) with \(\delta=N^{-1/12}\). The gain over the paper's smoothing estimate comes from using \(2/|s|\) at high frequency.

CHECKED, matching lower example. Use a fixed standard normal density \(\varphi\), a smooth compactly supported function \(\psi\) in \((-1,1)\) with \(\psi^{(4)}(0)\ne0\) (take \(y^4\) times a bump equal to one near zero), and \(\delta=N^{-1/12}\). Use the probability density
\[
 \varphi(x)+c\,\psi^{(5)}((x-\lambda)/\delta).
\]
A sufficiently small fixed \(c>0\) ensures positivity on the common compact support of the perturbations, and integration by parts preserves all moments of degrees zero through four. The CDF change at \(\lambda\) equals \(c\delta\psi^{(4)}(0)\). Five integrations by parts bound the Fourier transform of the perturbation by \(c\|\psi\|_1\delta^6 |s|^5\), so Fourier inversion gives the hypothesis with a fixed \(A\). This example concerns the abstract input only.

## Limits

CHECKED. At zero take \(\mu_{N,t}=\delta_{N^{-1/2}},\nu_t=\delta_0\). Fourier inversion gives the assumed test bound but the CDF error at zero is one. I did not verify the dynamics behind (1.18). No bound uniform as \(\lambda\to0\) is asserted.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, open for spectral transfer. First test smooth comparisons of centered spectral measures for a dense class of field words at a fixed positive energy. A Gaussian limit generally has low-energy weight, so a gap needs an independent empty interval or vanishing mass there. Test a boundary atom before using sharp cutoffs.
