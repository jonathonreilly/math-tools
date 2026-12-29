---
name: Absorbing frequency permutations into the convolution
does: Eliminate two explicit reorderings when Gaussian resampling gives a permuted Fourier transform.
use_when: A global sort is expensive and the consumer needs convolution or accepts a predictable frequency order.
kind: construction
field: Fast Fourier transforms
status: proved
checked: CHECKED by Codex — checked both permutation signs, the normalization on a pair of point masses and the adjoint condition.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Integer-multiplication-below-n-log-n-September-23-2026/paper.pdf §8.1–8.3, resampling and chirp lemmas, §9.4–9.6 for assembly
found: 2026-12-26
---

## Statement

**PROVED.** Let \(s_i,t_i\ge2\) be integers with \(\gcd(s_i,t_i)=1\) and \(t_i\) even for \(1\le i\le d\). On each product of cyclic groups use ordinary cyclic convolution \(*\), pointwise product \(\cdot\), and Fourier transforms \(F^-,F^+\) with exponents \(\mp2\pi i\sum j_i k_i/q_i\), **both** divided by the group order. Write \(S=\prod s_i,\ T=\prod t_i\), \(Ru(j)=u((t_i j_i)_i)\) on the source, \(Qv(j)=v((-s_i j_i)_i)\) on the larger grid and
\(a(j)=\exp(-\pi i\sum_i s_i j_i^2/t_i)\).
Then
\[
 QF_t^-v=\bar a\cdot[a*(\bar a\cdot v)]/T,\qquad
 RF_s^+[(RF_s^-u)\cdot(RF_s^-w)]=(u*w)/S^2.
\]
Use the same routine for all three source transforms, conjugating both ends for the positive sign.

**PROVED application with CITED input.** Take integers \(p>100,\ 2\le\alpha<\sqrt p,\ 2\le s_i<t_i<2^p,\ t_i/s_i-1>p/\alpha^4\). The paper uses Gaussian resampling to give sup-norm contractions \(A,B\) with \(RF_s^-=2^{2d\alpha^2}B QF_t^- A\). Thus neither \(R\) nor \(Q\) needs its own sorting pass.

## Why it works

**CHECKED.** Even \(t_i\) makes the phase periodic. Expanding three squares gives the cross term \(+2\pi i\sum s_i j_i k_i/t_i\), the required negative-sign transform read at the negative multiple. In the source transform substitute \(h_i=t_i k_i\) to get \(F_s^+R=R^{-1}F_s^+\). Pointwise multiplication preserves the common order. For two delta inputs the product has height \(1/S^2\) and the last transform averages identical phases at their summed address, cancelling elsewhere.

**CITED and PROVED assembly.** For a single pair \(s,t\), use periodic inputs and
\[
 (Gu)_k=\alpha^{-1}\sum_{j\in\mathbb Z}e^{-\pi(j-sk/t)^2/\alpha^2}u_j,\qquad
 (Lu)_k=\sum_{j\in\mathbb Z}e^{-\pi\alpha^2(tj/s-k)^2}u_j .
\]
Read the nearest positions \(q_j=\lfloor tj/s+1/2\rfloor\) by \(C\), put \(D_{jj}=e^{\pi\alpha^2(tj/s-q_j)^2}\), \(N=CLD\). Harvey and van der Hoeven's Gaussian identity and estimates, cited in §8.1, give \(LRF_s^-=QF_t^-G\), \(\|N-I\|_\infty<1/2\) and the needed norm bounds. Since \(DN^{-1}CL=I\), take \(A=G/2,\ B=2^{1-2\alpha^2}DN^{-1}C\), then tensor. For a last cyclic length \(r\), coefficient multiplication by \(e^{\pi i k/r}\) before negacyclic convolution and its inverse afterwards cancel the sign of a wrap.

## Limits

**CHECKED.** For a general automorphism \(M\) of a finite product group with its specified perfect symmetric pairing, the positive Fourier transform sends the reindexing to the inverse adjoint. The identical-order cancellation needs \(M=M^*\). A shear on two equal axes generally fails. The Gaussian scale factor magnifies errors, so the exact identities alone do not justify integer rounding. I did not replay the full error budget or the cited Gaussian estimates.

## Tried on

- **ARGUED — SU(2) Wilson theory (2026-12-26), no direct use.** Nonabelian Fourier multiplication within each representation is matrix multiplication. Test the pointwise-product identity on noncommuting fundamental matrices before attempting a transfer.
- **ARGUED — Linear-time integer multiplication (2026-12-26), open.** Track the bit cost of the precision increase \(2d\alpha^2\) and the new array volume \(T\) before crediting the removed permutations.
