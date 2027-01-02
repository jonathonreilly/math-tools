---
name: Moser iteration with moving vertex masses
does: Bound the parabolic maximum independently of the least vertex mass despite weak edges and time-dependent weights.
use_when: A mesh has an energy estimate and two strong edges per triangle, while the mass derivative is small only in space-time mean square.
kind: bound
field: Discrete parabolic equations
status: proved
checked: CHECKED by hand the detour, derivative term and exponent-independent absorption. Full Ricci flow theorem not reverified.
source: https://hexagonmath.org/2612.09447v2 Lemma 4.6 pp. 35–37 and Lemma 8.4 pp. 54–55
found: 2026-12-29
---

## Statement

PROVED on the paper's regular triangulations, using the following explicit mesh bounds. Take a finite closed triangular mesh with bounded degree, positive masses \(m_i\) comparable across edges, bounded total mass, comparable edge lengths per face, \(\sum_{j\sim i}\ell_{ij}^2\lesssim m_i\), and
\[
 \sum_i m_i Z_i^4\lesssim(\sum_i m_i Z_i^2)(\sum_i m_i Z_i^2+\sum_{ij\in E}(Z_i-Z_j)^2).
\]
On \(I=[0,s]\), \(0<s\le1\), let differentiable \(v_i,d_i\) solve
\[
 d_i\dot v_i+\sum_{j\sim i}a_{ij}(v_i-v_j)=R_i+f_i+\sum_jJ_{ij}.
\]
Require \(d_i\asymp m_i,\ |\dot d_i|\le m_i(C+g_i)\), \(g_i\ge0\), symmetric bounded nonnegative measurable \(a\) with at least two edges per face at least \(c>0\) at all times. Let \(|R_i|\le Cm_i\max_{j=i\ {\rm or}\ j\sim i}|v_j|,\ |f_i|\le bm_i,\ J_{ij}=-J_{ji},\ |J_{ij}|\le b\ell_{ij}\), \(b\ge0\). For sufficiently small \(\|g\|_{L^2(dt\,m)}\) depending only on the uniform bounds,
\[
 \sup_I\|v\|_\infty\lesssim \|v(0)\|_\infty+\|v\|_{L^2(dt\,m)}+b .
\]
For \(s=1\) the initial term can be dropped on the left-hand time range \([1/2,1]\), retaining the full right-hand integral.

## Why it works

CHECKED. Replace each weak-edge flux by the same flux along the other two sides of one incident triangle. Divergence is unchanged and congestion bounded. With \(Y=\sqrt{b^2+v^2}, Z=Y^{p/2}\) test by \(p vY^{p-2}\), \(p\ge2\). The time term is \((\sum d_iY_i^p)'-\sum\dot d_i Z_i^2\), so the troublesome coefficient has no factor \(p\). Strong-edge differences control the missing ones by two-step paths. Young's inequality costs \(O(p^2)\int\sum m_i Z_i^2\) in the source terms. With time cutoff \(\chi\), the remaining cost is at most \(\|g\|_2\|\sqrt{\chi}Z\|_4^2\), absorbed by the displayed interpolation inequality at every exponent. Double \(p\) and multiply factors \((Cp^2)^{1/p}\), using nested time cutoffs for the interior version.

## Limits

Requires scalar dissipation and the stated two-dimensional interpolation. The smallness threshold is qualitative. For weak forcing take positive b first, then pass to zero. The subsequent stability and modulation arguments are distinct.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, no direct use. A four-dimensional continuum estimate would need different critical integrability, and no uniformly coercive parabolic equation for the defect has been supplied.
