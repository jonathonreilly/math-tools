---
name: Crossed averaging for concentrated orbit weights
does: Bounds near-diagonal mass of a transported determinant without any delocalization of its two solutions.
use_when: Small denominators occur on two rotating phase grids and simultaneous shifts preserve separation.
kind: multiscale
field: Spectral theory
status: proved
checked: Codex rederived the crossed sum and geometric crossover
source: https://hexagonmath.org/2612.05867v1 §§8.4–8.6, equations (Q4)–(Q8), pp. 39–41
found: 2026-12-22
---

## Statement

PROVED · Take cyclic indices \(i,j\) of period \(q\), nonnegative unit \(\ell^2\) vectors \(u,v\), \(m_{ij}=u_iv_j\), and distances \(d_{ij}\) invariant under simultaneous shift. Suppose
\[
 0\le D_{ij}\le m_{ij},\qquad D_{ij}\le D_{i+1,j+1}+c(d_{ij}+\Delta)m_{ij}
\]
with \(c,\Delta\ge0\). For \(a\ge\Delta\), let \(V_Q(a)\) bound the number of \(0\le l<Q\) for which \(d_{i,j-l}\le a\), and likewise \(d_{i-l,j}\le a\), for every fixed pair. Then
\[
 H(a)=\sum_{d_{ij}\le a}m_{ij}D_{ij}\le V_Q(a)(1/Q+2ca).
\]
For unit-circle phases rotated by \(e^{2\pi i r}\), chord distance, and a reduced \(p/Q\) with \(|Qr-p|\le1/Q\), use \(V_Q(a)\le4+2aQ\).

## Why it works

CHECKED · Iterate and average the inequality over the first \(Q\) shifts. In the resulting sum use
\(2m_{ij}m_{i+l,j+l}\le u_i^2 v_{j+l}^2+u_{i+l}^2 v_j^2\).
Fixing the two indices in either square leaves at most \(V_Q(a)\) shifts. Directly squaring \(m_{ij}\) would leave all \(Q\). The rotation count follows by multiplying the phase difference in turns by \(Q\). The candidate integers \(lp\bmod Q\) are distinct and fall in a lifted interval of length at most \(2+2aQ\).

For consecutive usable lengths \(Q<Q'\) on \(1/Q'\le a\le1/Q\), take the smaller bound on \(H(a)/a\), giving \(O_c(1+\min\{1/(aQ),aQ'\})\). The variable part sums over dyadic radii to at most \(4\sqrt{Q'/Q}\) by splitting at \(1/\sqrt{QQ'}\).

## Limits

In the paper \(D\) is an absolute mixed determinant. The near-diagonal inequality does not replace the complex cancellation producing it. I did not verify the entire chart construction or replay the reported Lean proof.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Open. For replicated transfer amplitudes try shifting both endpoints by a common spatial translation and crossing the squared factors. Test how often a separately translated partner stays exceptional. A translation-invariant winding label gives \(V_Q=Q\), killing the gain. A useful test needs localized relative data and a small transport error.
- Critical almost Mathieu spectrum · ARGUED · Test quantitative dimension bounds for specified continued fractions. The argument supplies no value of the almost-sure dimension.
