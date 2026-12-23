---
name: Two-state polar majorant for oscillatory rectangles
does: Turn a bilinear phase bound into two positive self-interactions without losing the local spectral contraction.
use_when: Tensor factors have two states and one can control same-side weighted pair counts.
kind: bound
field: Harmonic analysis and coding theory
status: proved
checked: Codex verified the weighted two-by-two norm identity by determinant and trace, including the degenerate phase.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000201-delsarte-lp-limit/delsarte-lp-limit.pdf (§13.1, pp. 30–31, steps 1–4)
found: 2026-12-22
---

## Statement

**PROVED** in §13 for a binary phase. Give a bit law \(\mu(1)=r\in(0,1)\). Let \(M\) act on \(L^2(\mu)\) by the kernel \(e^{i\theta xy}\), integrating against \(\mu\). Let \(G\) have kernel equal to the entrywise absolute value of the kernel of \((M^*M)^{1/2}\). For complex \(f,g\) on \(N\) bits with product measure,
\[
 2|\langle f,M^{\otimes N}g\rangle|
 \le \langle |f|,G^{\otimes N}|f|\rangle+
      \langle |g|,G^{\otimes N}|g|\rangle,\qquad
 \mathbb E_{\mu^2}G\le\|G\|=\|M\|=\sigma.
\]
Here the norm is the operator norm and \(\sigma<1\) unless \(\theta\in2\pi\mathbb Z\). Thus a family of rectangles with both sums on the right bounded in aggregate by \(e^{o(N)}(\mathbb E G)^N\) has exponentially small aggregate absolute bias for fixed nontrivial phase. The weights inside each rectangle may vary separately.

## Why it works

**CHECKED.** In counting-measure coordinates conjugate kernels by square roots of the atom weights on both sides. The resulting symmetric matrix has squared Hilbert–Schmidt norm 1 and squared determinant modulus \(4r^2(1-r)^2\sin^2(\theta/2)\). Hence
\(\sigma^2=(1+\sqrt{1-16r^2(1-r)^2\sin^2(\theta/2)})/2\).
The left and right polar factors are conjugate. Each positive two-by-two factor has one off-diagonal phase removable by diagonal unitary conjugation. Taking entrywise moduli therefore preserves its norm. In singular coordinates use \(2|ab|\le|a|^2+|b|^2\) with the singular values as weights, then take entrywise moduli. Both operations commute with tensor formation.

**PROVED.** The source introduces a common random center, then fixes the two weights of the shifted words to expose rectangles. The real generating function controls the self-interactions for small fixed phase. I did not check all uniform large-deviation estimates.

## Limits

Taking moduli before polar decomposition gives norm one. With three states a triangle of incompatible phases may prevent diagonal removal. Near \(r=0,1\) or phase zero there is no uniform gain. Even a strict norm bound need not pay for dense weights.

## Tried on

- **Yang–Mills (2026-12-22), CHECKED for a mixed sign observable, failed as a pressure criterion.** At \(\theta=\pi\) the norm is \(1/\sqrt2\) for a fair sign and tends to one as the sign freezes. On \(N\) links sharing no plaquettes, two conditional Wilson draws sharing the unoriented axes and exterior, with separate bounded endpoint weights of modulus at most one, give mixed parity expectation bounded in modulus by \(\exp(-Ne^{-6\beta}/12)\). Bits mark the less likely sign. Average the norm over axes before demanding uniformity. At fixed axes near the identity the uniform version fails. A positive spin system with independent fair spectator signs obeys the stronger \(2^{-N/2}\) bound while its box defect grows. No Wilson pressure representation of this parity was established. For a genuinely noncommuting kernel see [staple-commutator](staple-commutator.md).
