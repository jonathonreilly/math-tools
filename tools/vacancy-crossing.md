---
name: Single crossing from a shifted logarithmic derivative
does: Certifies uniqueness of a delayed determinant crossing even when the equation contains an additive offset.
use_when: A positive sum of decaying modes enters a determinant and the curves differ by a time shift.
kind: rigidity
field: Open quantum dynamics
status: proved
checked: Codex rederived the shifted derivative inequality using trace order and checked the direction of each root
source: https://arxiv.org/pdf/2612.36939v1 Appendix C.6, pp. 11–12, argument for (12)
found: 2026-12-28
---

## Statement

PROVED in the paper's two-edge case. CHECKED generalization. Let \(0\le A\le I,\ A\ne0\) on \(\ell^2\), \(\lambda_j\ge\lambda_*>0\) with \(\sum e^{-\lambda_j t}<\infty\) for every \(t>0\). Set \(K(t)=A^{1/2}\mathrm{diag}(e^{-\lambda_jt})A^{1/2}\) and \(G(t)=\det(I-K(t))^a,\ a>0\). Suppose \(G(0+)=0\). Fix \(u>0\) and \(0<c<(1-e^{-\lambda_*u})G(u)\). Then \(G(t+u)-G(t)=c\) has precisely one positive solution. Also \(G(t)/G(t+u)\) increases strictly from zero to one.

## Why it works

CHECKED. The summability at \(t/2\) permits trace-norm differentiation. Set \(R=(I-K)^{-1}\). Both \(R\) and \(-K'\) decrease in positive order, with \(-K'(t+u)\le z(-K'(t))\), \(z=e^{-\lambda_*u}\). Thus \((\log G)'=a\,\mathrm{Tr}(R(-K'))>0\) and its shifted value is at most \(z\) times the original. Use monotonicity in each argument of the trace pairing, without assuming commutation. At any root \(G(t)/G(t+u)=1-c/G(t+u)>z\), so \(G'(t+u)<G'(t)\). The difference starts above \(c\) and ends below it. Every root is a downward crossing.

## Limits

The offset restriction is sufficient. The paper verifies it using its protocol parameters. I did not verify the limiting dynamics. The lower rate \(\lambda_*\) is input.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. Fails as a source of a gap. A uniform shift factor below one is precisely the decay information missing from a sum of arbitrarily slow modes.
