---
name: A random residue pays for dilation error
does: Charge the discrepancy between a correlation and its prime dilates to a telescoping entropy per site.
use_when: Subsampling has the original law conditional on an origin mark and the marks are independent across primes.
kind: multiscale
field: Ergodic theory and discrepancy
status: proved
checked: CHECKED stationarity of the selector, both entropy inequalities and atom lifting by hand. No replay of the separate formal development.
source: https://hexagonmath.org/2612.08112v1 §§2–4, prime correlation lemma and Lifting an atom
found: 2026-12-26
---

## Statement

PROVED. Let a real process \(X_j,\ j\ge0\), with \(E X_0^2=1\), carry compatible marks \(R_d\bmod d\). Assume joint invariance under shifting left one site and increasing every mark by one. Suppose for every \(d\ge1\), conditional on \(R_d=0\), \((X_{dj})_{j\ge0}\) has the unconditional law of \(X\). For a finite-valued \(Z_j=f(X_j), |Z_j|\le B,\ a(t)=E[Z_0Z_t]\) and \(h\ge1\),
\[
 \sum_{p\ {\rm prime}} |a(ph)-a(h)|^2/p\le4B^4(h+1)b_0,\qquad
 b_0=H(Z_0,\ldots,Z_{2(h+1)-1})/[2(h+1)]
\]
in nats. For \(X\) itself the primes with error above any fixed \(\epsilon>0\) have finite reciprocal sum. For the spectral measure \(\mu\) on \(\mathbb R/\mathbb Z\) of \(E[X_0X_j]\), \(\mu\{t\}\le d\sum_{dx=t}\mu\{x\}\).

## Why it works

CHECKED. For primes in \([2^k,2^{k+1})\) take \(W_k\) the first \(L_k=(h+1)2^{k+1}\) symbols. Select \(i=(-R_p)\bmod p\) and test \(Z_i Z_{i+ph}\). Its mean is \(a(h)\) by shifting each residue to zero. With an independent mark it is \(a(ph)\). Pinsker charges squared difference at most \(2B^4 I(W_k;R_p)\). With \(U_k\) the marks below \(2^k\), CRT gives independence. Revealing them only increases each new mark’s information with the block. Chain rule thus bounds the sum by \(H(W_k|U_k)-H(W_k|U_{k+1})\). The second entropy is at least half the next block entropy with the same conditioning, since a shift just permutes marks. Divide by \(2^k\) and telescope. Approximate in \(L^2\) uniformly in the lag by stationarity.

For the atom bound take squared normalized Fourier averages along the subsequence. Dropping the conditioning costs \(d\), and the normalized squared Dirichlet kernel converges boundedly to the singleton indicator. Irrational atoms then have disjoint inverse images for different \(d\), impossible by harmonic divergence.

## Limits

The paper creates the symmetries by combining a harmonic starting index with independent uniform prime exponents in a growing box. The result concerns the resulting averaged process. The printed spectral classification also uses CITED prime distribution theorems. No uniform control of each prime or of exceptional starting sites follows.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Try replacing exact scaling by a summable error after blocking, measuring only a fixed finite alphabet of gauge-invariant observations. A mark independent of a stationary Wilson field makes the conditional premise exact only if lag one and lag p correlations already agree. No field-dependent marks or uniform error proved. The resulting test concerns scale selection. Decay requires further input.
- Chowla’s conjecture · ARGUED. Test whether the same selector controls higher products on the relevant logarithmic system without losing the original sequence to dilation averaging.
