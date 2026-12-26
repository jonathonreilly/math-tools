---
name: All-frequency dual bounds from periodic linear splines
does: Use finitely many cosine moments of a nonnegative density to certify a lower bound at every degree.
use_when: A trigonometric extremal problem defeats dual measures supported at finitely many angles.
kind: bound
field: Harmonic analysis
status: conditional
checked: Codex derived the alias bound and dual inequality independently of the numerical code
source: https://hexagonmath.org/2612.07480v1 Question 15, right page, Landau problem and lower function
found: 2026-12-26
---

## Statement

**ARGUED** The booklet proposes a linear program. **CHECKED** The following is the exact sufficient test behind it. Let \(N\ge3\) and \(w_j\ge0\) for \(0\le j<N\). Define
\[
 m_k=\mathrm{sinc}^2(k/N)\sum_jw_j\cos(2\pi kj/N),\qquad
 \mathrm{sinc}(x)=\sin(\pi x)/(\pi x),\quad\mathrm{sinc}(0)=1.
\]
Assume \(m_0+m_1\le2,\ m_k\le1\) for \(2\le k<N\), and \(m_1\le1\). For any everywhere nonnegative cosine polynomial \(g(\theta)=\sum_{k=0}^n a_k\cos k\theta\) with \(0<a_0<a_1,\ a_k\ge0\) for \(k\ge2\),
\(g(0)/(a_1-a_0)\ge1-m_1\).

## Why it works

**CHECKED** At each grid point put mass \(w_j\) in a triangular tent of base width \(4\pi/N\). The centered unit tent is the convolution of two uniform laws on \([-\pi/N,\pi/N]\), so its moments are the squared sinc factors. Multiples of \(N\) other than zero have zero moment. For \(k=lN+r,\ 0<r<N,\ l\ge1\), \(m_k=(r/k)^2m_r\), so all remaining moments are at most one. Integrating \(g\) gives
\[
 0\le\sum a_km_k\le(2-m_1)a_0+m_1a_1+\sum_{k\ge2}a_k
 =g(0)-(1-m_1)(a_1-a_0).
\]
The added \(m_1\le1\) is automatic from \(m_1\le m_0\).

## Limits

An angle grid for primal positivity misses dips between nodes. The argument here certifies exactly feasible dual weights only. The paper reports a rounded computation. I did not reproduce that enclosure or verify the literature status of the twenty questions.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26). Try bounding high character coefficients of a class-function dual. First replace cosines by SU(2) characters with Haar weight. Adjacent frequencies enter with opposite signs, so the single alias ratio does not transfer directly.
- **ARGUED** Landau's extremal cosine problem, Question 15. An exact lower certificate needs rigorous enclosures for every retained moment. Open here.
