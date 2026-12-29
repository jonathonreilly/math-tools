---
name: Singularity from many weak Fourier signals on disjoint windows
does: Separate a measure from Lebesgue measure even when each individual Fourier coefficient tends to zero.
use_when: Integer traces make distant random digits almost invisible to a sparse family of phases.
kind: comparison
field: Harmonic analysis
status: proved
checked: CHECKED by Codex — the two second moments and the loss-versus-growth recurrence by hand
source: https://github.com/openai/math/blob/25d68c071b/preprints/Arithmetic-classification-and-non-Pisot-singularity-for-Bernoulli-convolutions-October-3-2026/paper.pdf §5, Degree-four Salem parameters, especially Independent blocks of Fourier phases
found: 2026-12-27
---

## Statement

PROVED in the Salem application. CHECKED portable form. Let $Y$ have law $\nu$ supported on a bounded interval $I$. Along a sequence, take $M\to\infty$ frequencies with consecutive spacing at least a fixed $\delta>0$. Suppose $|\mathbb E e^{i\xi_jY}|\ge a>0$ and each phase admits an approximation of modulus at most one within $L^2$ error $\epsilon$ on this probability space, with the approximants jointly independent. If
$$\epsilon=o(a),\qquad (1+\log M)/M=o(a^2),$$
then $\nu$ is singular. The paper constructs such tests for every degree-four Salem $\beta\in(1,2)$ and $Y=\sum_{i\ge0}\epsilon_i\beta^{-i}$ with independent fair signs.

## Why it works

CHECKED. Rotate each phase to make its mean positive and average to form $F$. Its centered norm under the digit law is at most $M^{-1/2}+2\epsilon$. Integrating $|F|^2$ on $I$ costs at most $|I|/M+4(1+\log M)/(\delta M)$ by summing rank differences. Thus $\Re F\ge a/2$ carries asymptotically all the mass on vanishing length. A subsequence with summable lengths and summable missed masses proves singularity.

PROVED. For the unit-circle conjugate $z$ use $A=\prod_h(\beta^{k_h}-\beta^{-k_h})$, $b=\sum k_h$, $e^{-L}=\prod_h|z^{k_h}-z^{-k_h}|$. Integral traces approximate $A\beta^j$ by an integer up to $\beta^{b-j}+2e^{-L}$. In $e^{i\pi A\beta^nY}$ replace old signs by deterministic trace parity and drop the remote future. Windows of radius $\lceil b+10L/\log\beta\rceil$ can be disjoint for $M\ge e^{.7L}$ choices $n\le e^{1.5L}$. Independence makes the squared error $O(e^{-L/2})$.

To grow $L$, find a return $q\le N=\lfloor e^{1.9L}\rfloor$ of angle $\arg(z)/\pi$ within $1/N$ of an integer multiple after multiplication by $q$. Round $q$ up by a multiple if below $K=\lceil2b+10L/\log\beta\rceil$. Once $\log K\le.75L$, this gives $L_{\rm next}\ge2.1L$ eventually. The shift identity $u'_j=u_{j+k}-u_{j-k}$ for $u_j=A\beta^j$ and trace reflection preserve a positive cosine floor by summable losses. Taylor expansion and reflection cost at most $1.01(2.01)$ times the previous sum of negative-index log losses (including zero) plus $O(1+ke^{-2L})$. This grows more slowly than $L$, yielding $a=e^{-L/20}$ eventually.

## Limits

The abstract test needs no entropy bound. The library's salem-return instead treats nonstationary digits by an entropy argument. I did not check every initial return threshold. Two unit-circle angles lose the strict exponent margin with this choice of simultaneous approximation.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED · No direct use. Independent windows in a gauge history would require decorrelation estimates of the kind sought.
- Higher-degree Salem convolutions (2026-12-27) · ARGUED · Test whether simultaneous angle errors beat the doubling of the cosine loss before optimizing window size.
