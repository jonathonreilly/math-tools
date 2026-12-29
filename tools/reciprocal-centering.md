---
name: Centering a matrix against its inverse transpose
does: Use an orthogonality identity to force the sign of a flux above a contrast threshold.
use_when: One pairing involves a matrix and a second pairing involves the inverse transpose in the same singular frames.
kind: bound
field: Maxwell waveguides
status: proved
checked: CHECKED by Codex by scalar equioscillation and substitution in the energy identity
source: https://doi.org/10.5281/zenodo.25649591 main pp. 2–4 Theorem 1, supplement pp. 3–4 Theorem S2.1 and pp. 6–7 Lemma S3.1
found: 2026-12-26
---

## Statement

PROVED. Let X be a measurable real square matrix field with singular values in \([M,N]\), \(M>0\), and u,v complex square-integrable vectors. Write \(W=\|u\|^2+\|v\|^2>0,\ P=\Re\langle v,X^{-T}u\rangle\). If \(n\ge0\) and
\(nW=\Re\langle v,Xu\rangle+n^2P\), then with \(b=(N-M)/2\),
\[
 |nW-(n^2+MN)P|\le bW .
\]
In particular \(P>0\) for \(n>b\). If \(U=W-nP>0\), then \(P/U\ge(n-b)/(MN+nb)\).

For the transverse Maxwell fields of a lossless uniform guide, take block-diagonal real positive permittivity and permeability, uniformly bounded and bounded away from zero. Set \(X=\widehat\mu^{1/2}\epsilon_t^{1/2}, v=\widehat\mu^{1/2}h,u=\epsilon_t^{1/2}e\), where the hat rotates the transverse permeability by a right angle, \(e=E_t,\ h=H_t\times\hat z,\ n=\beta/\omega\). Use square-integrable open modes, common Bloch phase on a periodic cell, or a perfect conductor wall.

## Why it works

CHECKED. Both matrix terms have the same left and right frames. Choosing \(a=MN\) balances the endpoint values of \(x-a/x\) with opposite signs, minimizing the worst error. Hence \(\|X-aX^{-T}\|\le N-M\). Pair and use \(2\|u\|\|v\|\le W\). Substitute \(W=U+nP\) for the speed inequality. The Maxwell identity follows because the transverse gradients of the longitudinal fields enter with a relative quarter-turn and are orthogonal after integration. For a continuous nondispersive branch the paper identifies \(P/U\) with its slope. Positive slope for every branch at the tested level converts crossings into a single negative-index count.

## Limits

The sign fails to follow below threshold. Off-block couplings or loss can break the identity. The analytic branch arguments and the source's numerical examples of backward modes were not replayed.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct bound. Linearized electric and magnetic pairings would need a nonabelian term with controlled sign. The scalar coefficient version also holds in the free model.
