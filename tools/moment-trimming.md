---
name: Adaptive singular-value trimming with two kinds of contamination
does: Recover a diffuse matrix and its RMS size from an unknown low-rank corruption plus trace-norm noise.
use_when: Outliers have arbitrary amplitude and the clean fourth singular moment is controlled by its second.
kind: bound
field: Spectral statistics
status: proved
checked: Codex checked interlacing in both directions, the normalized moment powers and the noise split. Sampling and localization in the arithmetic application are unverified.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/Artin-twists-and-the-equivariant-Birch-and-Swinnerton-Dyer-conjecture-December-25-2026/build/main.tex#L11227-L11331 (Artin twists, §21, singular-value trimming and §§21–22 for the sampling application)
found: 2026-12-27
---

## Statement

**PROVED.** For \(N\times N\) complex matrices let \([M]_q=(N^{-1}\sum_i s_i(M)^q)^{1/q}\) with singular values \(s_i\). Use denominator \(N\) also for shorter lists, padding with zeros. Suppose \([M]_2=a,\ [M]_4\le Ca,\ C\ge1,\ P=M+U+E,\ \mathrm{rank}(U)\le\rho N,\ [E]_1\le\eta\). In increasing order of singular values of \(P\) retain the **longest** prefix \(s\) with \([s]_4\le4C[s]_2\), allowing the empty list. Write \(T\) for this part of any SVD. For sufficiently small \(\rho\) depending on \(C\),
\[
 \big|[T]_2-a\big|\lesssim_C a\sqrt\rho+a^{1/3}\eta^{2/3}+\eta,\qquad
 [T-M]_2\lesssim_C a\rho^{1/4}+a^{2/3}\eta^{1/3}+\eta.
\]
Only \(C\) is required in the rule.

## Why it works

**CHECKED.** Compare first to \(M'\) differing from \(P\) by rank \(j=\alpha N\). The smallest \(N-j\) values of \(P\) have each normalized moment at most that of \(M'\) by min–max. At most \(j\) extra retained values cost \(16C^2\sqrt\alpha[T]_2^2\) in squared mass. Absorb this term. In reverse, at worst \(2j\) of the largest singular values of \(M'\) are lost. If \([M']_4\le2C[M']_2\), their squared cost is at most \(\sqrt{2\alpha}[M']_4^2\). The prefix of length \(N-j\) therefore passes. The difference \(T-M'\) has rank at most \(2j\), giving the fourth-root bound by Hölder.

For small positive \(\eta/a\), keep in \(G\) singular values of \(E\) below \(u\) with \(u^3\eta=(a/4)^4\). Use \(M'=M+G\). Then \([G]_q^q\le u^{q-1}\eta\), and \(\alpha\le\rho+\eta/u\). The cross term uses \([M]_4[G]_{4/3}\), giving squared-size error \(O_C(a^{4/3}\eta^{2/3})\). For large noise take \(u\) a large multiple of \(\eta\) and use only the upper bound. Zero noise uses \(M'=M\).

## Limits

A single clean spike has fourth-to-second ratio \(N^{1/4}\). The rule can discard the very mode one seeks. **CITED** the min–max comparison is classical. In the paper each spurious pole produces a rank-one matrix, and location errors contribute trace norm through a Lipschitz bound. That realization uses IV's explicit formula and general BSD's prime covariance. The decoder is deterministic.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), failed as a direct gap test.** Add one soft excitation to a diffuse spectrum. It is indistinguishable from an allowed rank-one outlier and can determine the gap. Useful only for a bulk statistic with separate control of all discarded modes.
- **ARGUED · Pair correlation of zeta zeros, untested.** In an empirical window try rank-one encoding of uncertain reports. First check a uniform fourth-moment bound for the clean matrix.
