---
name: Sharp inverse-moment ambiguity with resolvent samples
does: Build positive atomic measures saturating the worst remaining inverse-moment error after exact moment and frequency matching.
use_when: A zero-frequency claim rests on finitely many imaginary-frequency queries and a bounded spectral window.
kind: counterexample
field: Green functions and rational approximation
status: proved
checked: CHECKED by Codex on residues, endpoint normalization and minimum node count. No many-body circuit verification.
source: https://hexagonmath.org/2612.07506v1 — Spectral budget section, sharp separation theorem and rational minimax appendix · [TeX 12](../work/12.txt) lines 368, 530
found: 2026-12-27
---

## Statement

PROVED. Let \(0<a<b,\ M\ge0\) integral, \(B\) a finite set of distinct positive reals. For two probabilities on \([a,b]\) matching moments through \(M\) and \(\int(i\beta-e)^{-1}d\mu(e)\) for \(\beta\in B\), the largest absolute difference of \(\int d\mu(e)/e\), optimizing also the shared data, is
\[
(1/a-1/b)q^M\prod_{\beta\in B}\left|\frac{r_0-r_\beta}{1-r_0r_\beta}\right|^2,\qquad
q=\frac{\sqrt b-\sqrt a}{\sqrt b+\sqrt a}.
\]
Here \(r_\beta\) is the inside-disk root of \(z(w)=(a+b)/2+(b-a)(w+w^{-1})/4=i\beta\), \(r_0=-q\). Exactly \(N=M+2|B|+2\) union nodes suffice and fewer cannot give a nonzero difference.

## Why it works

CITED rational Chebyshev method. Form the disk product \(A(w)=w^M\prod_r(w-r)/(1-\bar r w)\) over \(r_0\) and the conjugate pairs \(r_\beta,\bar r_\beta\). Then \(E(z(w))=A'(r_0)(A+A^{-1})/z'(r_0)\) has residue one at zero. Subtracting it from \(1/z\) leaves a matched rational function. The phase increases by \((N-1)\pi\) on the upper semicircle. Take the \(N\) images \(e_j\) of phase multiples of \(\pi\). Split the residues
\[
 d_j=(-1)^{N-1}\prod_{\beta\in B}(e_j^2+\beta^2)/\prod_{k\ne j}(e_j-e_k)
\]
by sign and normalize each side to unit mass.

CHECKED. The partial fraction sum has numerator proportional to \(\prod(z^2+\beta^2)\) and decays as \(z^{-M-2}\), giving both constraints. Fewer poles cannot meet both degree requirements. Alternation gives twice the uniform norm, \(4|A'(r_0)/z'(r_0)|\), reducing to the stated expression since \(4/((1-q^2)|z'(-q)|)=1/a-1/b\).

## Limits

The shared data are chosen adversarially. A fixed measurement can allow less. A positive lower endpoint is essential. Atomic ambiguity does not by itself give local Hamiltonians.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED, diagnostic only. Test a proposed reconstruction from finitely many scalar correlators against two spectral measures matching its actual kernels. For fixed \(M,B\) the ambiguity diverges as \(a\downarrow0\). Assuming \(a>0\) uniformly for excitation energies already assumes a gap. Wilson realizability is separate.
