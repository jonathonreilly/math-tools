---
name: Spatial representation cutoff in thermal traces
does: Bounds the cost of compressing a positive Wilson transfer at every step by a one-slice Fourier tail.
use_when: One needs absolute log-trace errors for a pair of thermal periods.
kind: computation-to-proof
field: Lattice gauge theory
status: proved
checked: Codex checked complex translation, axis averaging and the thermal proof and derived the compression inequality.
source: https://doi.org/10.5281/zenodo.25552438 Proposition 1 and Theorem 3, https://doi.org/10.5281/zenodo.25551650 Theorems 1 and 3, coverage/su2-lattice-2026-12-notes.md §13
found: 2027-01-01
---

## Statement

PROVED thermal input. Let $d\ge2$ spatial, periodic even cube of side $M\ge4$, $N=M^d$, SU(2) Wilson at $\beta>0$, physical transfer $T$ with half the spatial weight on each side. Put
\[
 P_D(a)=\inf_{\theta>0}\frac{D\sinh(2\theta)}{\sinh(2D\theta)}
 e^{2a(\cosh\theta-1)} .
\]
For links $B$ no two on a spatial face, let $\Pi$ test that the representation dimensions on all these links are $\ge D_e$, respectively, $D_e\ge1$. Then for even $t\ge2$,
\[
 \operatorname{Tr}(\Pi T^t)/\operatorname{Tr}T^t\le\prod_{e\in B}P_{D_e}(d\beta).
\]
For a unit vector supported in energies up to $E$ relative to the top, its squared projected norm obeys this bound times $e^{2E}$.

PROVED by 25551650 also for the thermal part at all integer times $t\ge2$ and all periodic spatial cube sides $M\ge3$. Its Theorem 3 gives the linear trace loss. CHECKED strengthening. For $P$ retaining dimensions $<D$ on **every** spatial link, $\epsilon=dNP_D(d\beta)<1$,
\[
 (1-\epsilon)^t\le \operatorname{Tr}[(PTP)^t]/\operatorname{Tr}T^t\le1.
\]

## Why it works

For each selected variable in $T$ the exponent is linear with quaternion coefficient of length at most $d\beta$, from one temporal term and $2(d-1)$ half terms. Right translation by $\exp(i\theta X)$ for a unit imaginary quaternion $X$ enlarges the positive majorant by at most $\exp(d\beta(\cosh\theta-1))$. Averaging squared norms over axes multiplies each dimension $n$ by $\sinh(2n\theta)/(n\sinh(2\theta))$ by the character formula. This multiplier increases in $n$. Use the kernel of $T^{t/2}$, which is its own positive majorant. For a low vector write it as $Tg$, majorize by $T|g|$ and pay the inverse spectral cutoff once.

For odd $t=m+m'$ with $m,m'\ge1$, pair the two shifted kernels of $T^m$ and $T^{m'}$ by the Hilbert–Schmidt inner product. Each is bounded by the unshifted kernel times the same exponential. Axis averaging returns the same product moment because both shifts act on the same end.

The single-link bounds give $\operatorname{Tr}((1-P)T^t)\le\epsilon\operatorname{Tr}T^t$. The compressed nonzero spectrum is that of $K=T^{1/2}PT^{1/2}\le T$. For a $T$ eigenbasis $u_i$ with eigenvalues $\lambda_i$, Jensen twice gives
\[
 \operatorname{Tr}K^t\ge\sum_i \lambda_i^t\langle u_i,Pu_i\rangle^t
 \ge\operatorname{Tr}T^t(1-\epsilon)^t.
\]

## Limits

The product estimate requires spread links. The union bound for the cutoff does not. A cutoff on the spatial wave function differs from an electric cutoff inside the convolution. Compression still leaves exponentially many degrees of freedom. The circle analogue uses Fourier modes.

## Tried on

- 4D Wilson box (2027-01-01), CHECKED. With $M=2s$ and $s$ even the errors in twice the short log trace and the long log trace each lie in $[2s\log(1-\epsilon),0]$. Subtraction costs at most $-2s\log(1-\epsilon)$. No contraction of the resulting finite network was attempted.
