---
name: Rank-two BV replacement matching both face averages
does: Localize a singular derivative without paying a large cutoff error on the thin ends.
use_when: A family of gradients is nearly aligned with one direction in a thin rectangle.
kind: local-to-global
field: Geometric measure theory
status: proved
checked: Codex checked the two moment constraints and all three error scales by hand
source: https://hexagonmath.org/2612.05699v1 §3, Lemma 3.1, Proposition 3.2 and (3.12), pp. 4–7
found: 2026-12-22
---

## Statement

PROVED. In \(\mathbb R^{n-1}\times\mathbb R\) let \(Q_s=(-sr,sr)^{n-1}\times(-s\rho r,s\rho r)\), \(0<r,\rho\le1,\ 1\le s\le2,\ 0<\theta<1/2\). Write \(Q=Q_s,\ H=Q\setminus Q_{s-\theta}\). Take smooth compactly supported product cutoff \(\chi=\zeta(y)\beta(t)\) in \(Q\), both factors between zero and one, equal to one on the inner rectangle, with derivative bounds \(C_n/(\theta r),C_n/(\theta\rho r)\) respectively and monotone end transitions. Put \(Z=\int\zeta\), and let \(M_\pm\) integrate against \(\zeta|\beta'|/Z\) on the upper and lower end strips respectively.

For \(u,v\in BV(Q)\) real or complex with \(d=\int_Q\chi\,dD_tv\ne0\), set \(b=(\int_Q\chi\,dD_tu)/d,\ Lu=M_-u+b(v-M_-v)\). Then
\[
 \int_Q\chi\,d|DLu|\le\frac{\int_Q\chi\,d|Dv|}{|d|}\int_Q\chi\,d|Du|.
\]
For \(w=u-Lu\), writing \(D'\) for horizontal derivatives,
\[
 \int_Q(\chi+|\nabla\chi|)|w|\le C_n\big(|D'w|(Q)/(\theta\rho)+\rho|D_tw|(Q)+|D_tw|(H)\big).
\]

## Why it works

CHECKED. Integration by parts gives \(Z(M_+-M_-)u=\int\chi\,dD_tu\), hence both residual averages vanish. The derivative of \(Lu\) is \(bDv\). Subtract the horizontal weighted mean \(W(t)\) from \(w\), using slice Poincaré at cost \(Cr\), multiplied by the largest derivative \(C/(\theta\rho r)\). The sup of \(W\) on each end and on the whole interval is bounded by its variation there, at most the corresponding vertical variation divided by \(Z\). Integrating the horizontal cutoff gradient costs \(O(Z/r)\) over thickness \(O(\rho r)\). Integrating \(|\beta'|\) on each end costs just one.

## Limits

Choose aspect and collar before sending tangential error to zero. The denominator may vanish if the chosen reference oscillates. CITED Alberti rank one supplies local alignment in the paper, with a separate argument for averaged inputs. I did not verify the full covering proof.

## Tried on

- ARGUED — Yang–Mills (2026-12-22), no direct use. A face average does not establish rank-one alignment of boundary data in a gauge theory.
