---
name: Maximal correlation of random flags
does: Bounds normalized correlations across nested random subspaces by the dimension difference with an explicit density loss.
use_when: An averaging map sends each character uniformly onto an orbit and different orbits are disjoint.
kind: decay-and-gaps
field: Finite geometry and harmonic analysis
status: proved
checked: CHECKED by Codex by computing each singular block and retaining the output density in the restriction step.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000052-one-way-actions-not-enough/tex/linear.tex#L7-L10 (flags lemma in Three lemmas for building towers).
found: 2026-12-22
---

## Statement

**PROVED** in note 52. Let $F$ have order $Q$, $1\le k'\le k\le N$. Let $Y$ be uniform on a subset of $F^{k\times N}$ of density $\delta>0$, and independently draw a uniform full-row-rank $k'\times k$ matrix $R$. Suppose $Z=RY$ is uniform on a subset of $F^{k'\times N}$. Then
\[
 \operatorname{corr}_{\max}(Y,Z)^2\le Q^{-(k-k')}/\delta .
\]
Maximal correlation means the supremum of $|\mathbb E[f(Y)\overline{g(Z)}]|$ for centered unit $L^2$ functions, with zero for a constant variable. For the uniform flag $B\subset B'\subset F^N$ of dimensions $k',k$, the squared bound is $4Q^{-(k-k')}$. **CHECKED** if $\delta'$ denotes output density, the matrix bound improves to
\[
 \frac{\delta'}{\delta}\,\frac{Q^{k'}-1}{Q^k-1}.
\]

## Why it works

**CHECKED.** On full matrix spaces use normalized counting measure and the characters given by a fixed nontrivial additive character applied to the entrywise pairing. Averaging $g(RY)$ over $R$ sends frequency $H$ to the uniform average of frequencies $R^{\mathsf T}H$ having the same row space. To see uniformity, $R^{\mathsf T}$ is a uniform injection, and invertible changes of basis of its target act transitively on all matrices with that row space. Thus for a fixed row space of dimension $r$ every input character has the same image. There are
\[
 n_t(r)=\prod_{i=0}^{r-1}(Q^t-Q^i)
\]
matrices of $t$ rows spanning that space, by choosing $r$ independent coefficient columns in a fixed basis. The normalized Fourier block is rank one with squared norm $n_{k'}(r)/n_k(r)$. Distinct blocks are orthogonal. Exclude the constant block $r=0$. Each extra factor is at most one and the first is at most $Q^{k'-k}$.

Extend a centered unit output test by zero. Its full-space mean is zero and squared norm $\delta'$. Restricting the averaged test to the input subset increases squared norm by at most $1/\delta$. Take the supremum over input tests. For flags take full-row-rank $Y$ and then row spaces. Conditional on the larger space every smaller subspace occurs equally often. The input density is at least $\prod_{i=1}^k(1-2^{-i})\ge(1/2)(1-\sum_{i=2}^\infty 2^{-i})=1/4$. Taking functions of row spaces cannot increase maximal correlation.

## Limits

**CHECKED.** Uniformity of the output on its support is essential for the zero-extension argument as stated. A very small $\delta$ can erase all savings. Correlation controls the largest nonconstant singular value. It does not control the sum of their squares. For example, on unrestricted matrices every one-dimensional row space contributes the same squared singular value $(Q^{k'}-1)/(Q^k-1)$, with $(Q^N-1)/(Q-1)$ such spaces.

## Tried on

- **Yang–Mills (2026-12-22) · CHECKED diagnostic.** A proposed decomposition of a transfer step by symmetry types must control the sum of the squared singular values with their multiplicities. Even the rank-one frequency blocks here give a diverging sum as $N$ grows at fixed $k,k'$. Gauge orbits do not supply a uniform random injection, so the numerical bound itself does not transfer. Use this example to test any deduction from a per-type contraction.
- **High-dimensional expansion (2026-12-22) · ARGUED, untested.** On restricted flag complexes, test uniformity of the lower marginal and the ratio of retained densities first. If that ratio exceeds the inverse unrestricted contraction, the estimate gives no spectral improvement.
