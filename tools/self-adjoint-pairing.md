---
name: Self-adjoint pairing of localized comparison errors
does: Converts one-sided commutator estimates into discrepancy with a linear exceptional-set cost.
use_when: Two laws agree on low-degree products and a comparison is poor on a small set.
kind: comparison
field: Gaussian analysis
status: proved
checked: Codex rederived the cancellation and two-block estimate
source: https://hexagonmath.org/2612.05853v1 §§2.1, 9.1, equations (104)–(108), pp. 48–49
found: 2026-12-22
---

## Statement

PROVED · Use probability spaces with \(H=L^2(\gamma)\), contractions \(K_\rho:L^2(\rho)\to H\), \(\rho=\mu,\gamma\), with \(K_\rho^*1=1\) and \(K_\mu K_\mu^*=K_\gamma K_\gamma^*\). For bounded real input observables \(s_\rho\) and common bounded real output \(s\), set \(D_\rho=K_\rho M_{s_\rho}-M_sK_\rho\) using multiplication operators. On a finite partition \(E_i\) of the output let \(m_i=\gamma(E_i)\) and \(b_i=\max_\rho\|1_{E_i}D_\rho\|_{\rm op}\). Then
\[
 |\mu(s_\mu)-\gamma(s_\gamma)|
 \le 2\sum_{i,j}\min(b_i,b_j)\sqrt{m_i m_j}
 \le 2\left(\sum_i\sqrt{b_i m_i}\right)^2 .
\]
In the paper a Hermite cutoff in degrees at most \(M\) has the same adjoint polynomial under both laws. Matching moments through \(2M\) gives the Gram equality.

## Why it works

CHECKED · Subtract \(K_\rho M_{s_\rho}K_\rho^*\) between the laws. The result \(S\) is self-adjoint, its constant matrix element is the discrepancy, and \(S=D_\mu K_\mu^*-D_\gamma K_\gamma^*\). Bound the \(ij\) element on indicators by \(2b_i\sqrt{m_im_j}\), then reverse. A bad block of mass \(\eta\) with norm at most 1 and one good block with norm at most \(\eta\) cost at most \(4\eta+4\eta^{3/2}\). No square root of the bad mass alone remains.

## Limits

A small output set by itself gives no input commutator control. With a Gram error \(R\) the omitted term is \(M_sR\). Many tiny sets may inflate the sum. I did not audit the paper's Gaussian wave, complex intersection or transport estimates.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Open. For each rectangular doubling identify input spaces by folding and compare both through a common coarse boundary law. First test equality of the two Gram kernels on gauge-invariant loops, or bound the error on the constant vector. A bulk-sized error defeats the gain. Test the bad-block cost before taking a union over plaquettes. The abelian theory also admits self-adjoint pairing, so only the localized estimates could discriminate.
