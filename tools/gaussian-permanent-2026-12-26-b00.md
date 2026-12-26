---
name: Two conditional moments of the Gaussian permanent variance
does: Compute the random variance left by deleting a Gaussian row and its relative second moment at fixed singular values.
use_when: An independent last row leaves correlated permanental minors and simple averaging gives only their mean.
kind: algebraic
field: Random matrices
status: proved
checked: Codex matched the one-hole normalization and verified the two-row telescope and the equal-versus-distinct hole weights
source: https://hexagonmath.org/2612.08382v1 Part V.1, p. 23, (5)–(9) and Part I.1, p. 4. Earlier mean formula at https://hexagonmath.org/2612.04775v1 §2.1
found: 2026-12-26
---

## Statement

CITED earlier mean formula, CHECKED reduction. Let $G$ be $n\times n$ with independent standard proper complex Gaussian entries ($\mathbb E|G_{ij}|^2=1$), $n=r+1\ge3$, $X$ its first $r$ rows. Given $X$, $|\operatorname{per}G|^2/n!$ has law $V$ times an independent mean-one exponential with $V=\sum_i|\operatorname{per}X_{\widehat i}|^2/n!$ (omit column $i$). Let $\lambda$ be the eigenvalues of $XX^*/n$, $h_d=[z^d]\prod(1-\lambda_i z)^{-1}$, and $D_{m,d}=\binom{m+d-1}{d}$. Then $S=\mathbb E(V\mid\lambda)=n^r h_r/(r! D_{n,r}D_{r,r})=h_r/\mathbb E h_r$.

PROVED, improvement. Set $H_j=h_{r+j}h_{r-j}/h_r^2$ for $0\le j\le r$, $H_{r+1}=0$,
\[
 d_{m,j}=D_{m,r+j}D_{m,r-j}\frac{(2j+1)(m-1)}{(r+j+1)(m+r-j-1)},\qquad
 w_j=\frac{(2j+1)r!}{(r-j)!!(r+j+1)!!}
\]
on $r-j$ even ($0!!=1$). Then
\[
 \frac{\mathbb E(V^2\mid\lambda)}{S^2}
 =\frac{1+1/n}{2}\sum_{j\equiv r\ (2),\,0\le j\le r}
 \frac{w_j^2D_{n,r}^2D_{r,r}^2}{d_{n,j}d_{r,j}}(H_j-H_{j+1}).
\]

## Why it works

CHECKED. Expand the permanent in the independent last row. In $\operatorname{Sym}^r X^*$, the input uses every coordinate once and each output lacks one coordinate. Averaging the output projectors over holes contributes $1/n$, hence division by $r!$ gives exactly $V$. Haar averaging on both sides gives the first formula. In two copies the two-row diagrams $(r+j,r-j)$ have dimensions $d_{m,j}$. Their normalized Schur weights are the consecutive differences above by the two-by-two Jacobi–Trudi determinant.

PROVED. Rotate the two copies as colors. Legendre coefficients of $x^r$ are $w_j$ on the indicated parity, zero otherwise. CHECKED. Coincident holes occur with probability $1/n$ and give $x^r$. Distinct holes give $x^{r-1}(1+x)/2$ so only half contributes on the input parity. Haar averaging divides each paired weight by both dimensions.

## Limits

Requires independent Haar singular bases conditional on the spectrum. No independence of the minors is assumed. The formula gives a concentration test by subtracting one, without guaranteeing a small result. I did not rederive the full representation decomposition or the asymptotic estimates. The first-moment formula also holds for $n=2$.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, failed as a direct model. Wilson transfer amplitudes lack a fresh independent Gaussian last row and independent Haar singular bases.
- Gaussian permanent anti-concentration (2026-12-26) — ARGUED, test the lower tail of $S$ together with the displayed relative variance on typical spectra. Small variance under a size-biased law alone would not control the original lower tail.
