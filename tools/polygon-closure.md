---
name: Filtering signed polygon closures and certifying surviving shapes
does: Turn a perimeter excess into a finite sign search and a uniform stability inequality per word.
use_when: A difference polygon nearly circumscribes a disk but the chosen half of its edges must close.
kind: computation-to-proof
field: Convex geometry
status: proved
checked: CHECKED by Codex by differentiating closure and recovering the support cost, finite searches not replayed
source: https://doi.org/10.5281/zenodo.25649742 §§2–4 and https://doi.org/10.5281/zenodo.25649372 §§2–3
found: 2026-12-26
---

## Statement

PROVED. Suppose a convex n-gon P of minimum width one has n distinct edge directions modulo \(\pi\). Set \(t=\pi/n,\ a(x)=\tan(x/2),\ b=1/(2\sin t)\). Suppose perimeter \(L\le2na(t)+E,\ E>0,\ r_0=\sqrt{6E/t}<t,\ r=\sqrt{2E/a(t-r_0)}\), and \(0<l=t-r\le h=t+r<\pi/2\). On a half-boundary of \(P-P\) write angular gaps \(d_j=t+v_j\) and supports \(1+y_j\) about zero. Then \(\|v\|_2\le r,\ \sum y_j\le E/(2a(l))\). The signs c selecting original edges satisfy
\[
 2a(t)|\sum_{j=0}^{n-1}c_je^{ijt}|
 \le 2\sqrt n(a'(h)+a(t)b)r+E/a(l)^2 .
\]
Let z be the mean-zero cyclic primitive \(z_{j+1}-z_j=v_j\), \(F=\sum c_j e^{i(jt+z_j)}(a(d_{j-1})+a(d_j)),\ L_0=2\sum a(d_j)\).
If \(F(v_*)=0\) and \(L_0+\lambda\cdot F\) is stationary on the zero-sum space there, let \([l',h']\subset(0,\pi/2)\) enclose both sets of gaps. Put \(A=a(l'), B=a(h'), K=2a''(h')+4ba'(h')+2Bb^2\). For this word,
\[
 L-L_0(v_*)\ge [A(1+A^2)-|\lambda|K]\|v-v_*\|_2^2/2
 +(2A-2|\lambda|/A)\sum y_j .
\]

## Why it works

CHECKED. Intersect adjacent supports. The jth length is the sum over adjacent gaps d of \((1+y_{\rm neighbor}-(1+y_j)\cos d)/\sin d\). Thus \(L=\sum(2+y_j+y_{j+1})a(d_j)\), \(y_j\ge0\). Convexity of \(2a(x)-x^3/12\) gives \(r_0\), then minimum curvature gives r. A unit support change affects three lengths with absolute coefficients summing to at most \(2/a(l)\). Compare closure to F and then to regular gaps using \(\|z\|\le b\|v\|\) by discrete Fourier modes. For even n rotate by \(t/2\). Each reflected pair contributes either a signed doubled cosine to the real part or a signed doubled sine to the imaginary part. Join ternary sums on complementary supports.

Along a unit displacement the second length derivative, mixed terms and second phase derivative cost the three terms of K by Cauchy–Schwarz. Integrate the Lagrangian Hessian along the straight segment, which can leave the closure locus. Add the affine support cost and use actual closure to remove the multiplier.

## Limits

Both coefficients need positivity for rigidity. Reconstruction, exclusion of fewer directions and interval verification of candidates are separate. Orbit counts are CITED.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen. Both a finite alphabet and a uniformly coercive remainder would be needed.
- Extremal polygons (2026-12-26) — ARGUED, untested for higher power-of-two side counts. Check the number of surviving complementary supports first.
