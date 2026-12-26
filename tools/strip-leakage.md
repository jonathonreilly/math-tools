---
name: Weighted mass leakage through nested strips
does: Control a nonlocal comparison through many thin transition bands without paying the full derivative loss at every step.
use_when: An on-strip energy estimate is available but the truncated convolution norm grows with the outer radius.
kind: multiscale
field: Active scalar equations
status: proved
checked: CHECKED by Codex by integrating the kernel horizontally and balancing the three recurrence weights
source: https://mathpreprints.org/RXWQX.NTFLM/ v1 Lemma 2.1(3) and §4 Lemma 4.3 case 2 pp. 19–20
found: 2026-12-26
---

## Statement

**PROVED** in a strip cascade. **CHECKED** sufficient recurrence. Let \(0<\beta\le1/2,\ n\ge1,\ 0\le\epsilon\le e\le1/n\) with \(e>0\). Suppose the nonnegative triples \(E_i,m_i,q_i\), \(1\le i\le n\), on \([0,T]\) are each bounded componentwise by \(\delta\ge0\) plus \(C\) times the integral from zero to \(t\) of the following expressions in the preceding triple:
\[
 E+\epsilon^2m+q,\qquad m+n\sqrt{Em}+nq,\qquad n^\beta q+n\sqrt{Eq}.
\]
For \(A_i=E_i+e^2m_i+n^{-2/3}q_i,\ L=8Cn^{2/3}\),
\[
 A_n(t)\le \|A_0\|_\infty(Lt)^n/n!+3\delta\exp(Lt).
\]

## Why it works

**CHECKED.** A kernel bounded by \(C_\beta |z|^{-1-\beta}\) integrates along a horizontal line to at most \(C'_\beta |y-y'|^{-\beta}\). Integrate next over any vertical band of measure \(1/n\). A source outside the strip with mass \(q\) costs at most \(C''_\beta n^{\beta-1}q\) in band \(L^1\), so a cutoff derivative of size \(n\) leaves only \(n^\beta q\). Inside a fixed-width strip both Schur integrals are bounded independently of horizontal extent. Weight the outside mass by \(w\). Its direct and mixed losses are \(w^{-1}\) and \(n\sqrt w\), balanced at \(w=n^{-2/3}\). Use \(2\sqrt{xy}\le x+y\) and \(ne\le1\), then integrate the scalar recurrence over ordered times.

## Limits

Requires \(CT\ll n^{1/3}\) and very small forcing to yield small output. Bounds deteriorate at the Euler endpoint. The source uses another argument above \(1/2\). I did not verify the neutral crossing solver or infinite cascade.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, untested.** In a scale-ordered collar expansion track escaping defect mass separately. Kill if no ordered integration supplies the factorial or the mixed loss remains linear in the number of layers. No Wilson inequality of this form identified.
- Euler singularity questions (2026-12-26) — **ARGUED, failed directly.** At \(\beta=0\) the horizontal absolute integral has a logarithmic tail.
