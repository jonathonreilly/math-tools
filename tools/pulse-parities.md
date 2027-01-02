---
name: Parity sums for finite-width pulse errors
does: Recognize isotropic transverse error from doubled-angle cancellation and erase it with orthogonal signs.
use_when: A simultaneous pulse rotates both factors of a pair coupling through the same moving axis.
kind: algebraic
field: Quantum control
status: proved
checked: Codex recomputed the two geometric sums including arbitrary linear phase and the four-pulse exception. No tomography replay.
source: https://arxiv.org/pdf/2612.37503v1 §§4–5, Appendix D, (D.6)–(D.17), PDF pp. 8–10 and 31–33
found: 2026-12-29
---

## Statement

PROVED · For even \(N\ge6\), \(\gcd(m,N/2)=1\), \(\Delta=4\pi m/N\), let
\(\phi_k=\binom{k-1}{2}\Delta+(k-1)b\), \(1\le k\le N\), \(b\) real. Put \(S_k=\sum_{j<k}(-1)^{j-1}\phi_j\), \(\theta_k=2S_k+(-1)^{k-1}(\phi_k-\pi/2)\), \(M_k=\cos\theta_k X+\sin\theta_k Y\) for Pauli matrices \(X,Y\). Then
\[
\sum_k M_k\otimes M_k=\tfrac N2(X\otimes X+Y\otimes Y).
\]
For repeated identical equal-duration blocks with leading generator a sum of \(X_iX_j,Y_iY_j,Z_iZ_j\), conjugate block \(a\) by \(Z\) on those sites with \(s_{ia}=-1\). If distinct interacting sites have orthogonal rows of signs \(s_{ia}\in\{\pm1\}\), the average retains \(Z_iZ_j\) and cancels both transverse terms.

## Why it works

CHECKED · Each preceding in-plane half turn reflects angles. The anisotropy is the complex sum of \(e^{2i\theta_k}=-e^{2i(S_k+S_{k+1})}\). For \(k=2p+1,2p+2\) the two successive sums \(S_k+S_{k+1}\) are \(p\Delta,-p\Delta-b\) respectively. Both progressions sum to zero because \(e^{2i\Delta}\ne1\) and its \(N/2\)-th power is one. The second step uses \(ZXZ=-X,\ ZYZ=-Y\), hence the pair multiplier is the row inner product divided by block count.

## Limits

At \(N=4,b=\Delta=\pi\) the sum is \(4Y\otimes Y\). The sign average still cancels fixed transverse pair coefficients. CITED · Hadamard decoupling precedes this work. The finite-pulse application assumes a leading coupling expansion at fixed duty ratio. Unequal blocks, higher commutators and the longitudinal timing shift require separate treatment.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) — No direct use seen. Averaging action terms before exponentiating changes a Gibbs weight. A two-valued sign already leaves a positive cosh correction after averaging exponentials.
