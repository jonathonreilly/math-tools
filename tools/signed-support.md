---
name: Signed closure and support slack for polygon width
does: Prunes edge signs and certifies a global optimum within each surviving code using a single tangent multiplier.
use_when: A near-extremizer has distinct unoriented edges and a difference polygon close to a disk.
kind: bound
field: Convex geometry
status: proved
checked: Codex checked the support columns, Taylor remainder and multiplier inequality by hand. Root enclosures, orbit counts and numerical rankings were not replayed.
source: https://doi.org/10.5281/zenodo.25649104 §§1–4, pp. 1–4 and https://doi.org/10.5281/zenodo.25648811 §§2–4, pp. 2–4
found: 2026-12-26
---

## Statement

**PROVED** in the two papers for \(n=16,8\). **CHECKED** general certificate. Normalize minimum width to one. Take a convex \(n\)-gon with distinct unoriented edge directions. In one half of its centrally symmetric difference polygon write consecutive angular gaps \(d_j=t+v_j\) with \(t=\pi/n,\ \sum v_j=0\), and support distances \(1+y_j,\ y_j\ge0\). Assume \(\ell\le d_j\le h<\pi/2,\ \ell>0\). Put \(a(x)=\tan(x/2)\), \(M\) the mean-zero inverse of \(z_{j+1}-z_j=v_j\) with cyclic indices, \(b=\|M\|=1/(2\sin t)\), and choose signs \(c_j=\pm1\). Define
\[
 u_j=c_j e^{i(jt+(Mv)_j)},\quad F=\sum_j u_j[a(d_{j-1})+a(d_j)],\quad L_0=2\sum_j a(d_j).
\]
If \(F(v_*)=0\) and \(H=L_0+\lambda\cdot F\) is stationary there on the mean-zero plane, with \(v_*\) in the gap region, set \(A=a(\ell)\),
\[
 k=A(1+A^2)-|\lambda|(2a''(h)+4ba'(h)+2b^2a(h)),\quad
 s=2A-2|\lambda|/A .
\]
Every closed competitor in this code satisfies \(L\ge L_0(v_*)+k\|v-v_*\|^2/2+s\sum y_j\) for perimeter \(L\), provided \(k\ge0\). Strict positivity of both constants gives rigidity if the root is realizable.

## Why it works

**CHECKED.** Intersect adjacent support lines. Each edge length is the sum over its two neighbors of \((1+y_{\rm neighbor}-(1+y_j)\cos d)/\sin d\). Hence \(L=\sum (2+y_j+y_{j+1})a(d_j)\). Each support variable affects only three closure terms with total absolute coefficient at most \(2/A\) by \(\csc x+\cot x=1/a(x)\). Add the multiplier times actual closure. At zero slack this gives \(H\), and each slack costs at least \(s\). Two derivatives of \(F\) hit length twice, direction and length, or direction twice, giving the three terms in \(k\) by Cauchy–Schwarz. Integrate on the segment to the root.

**PROVED** pruning. If \(L\le 2na(t)+E\), convexity of \(2a(x)-x^3/12\) gives \(\|v\|\le r=\sqrt{6E/t}\), and \(\sum y_j\le E/(2A)\). For \(F(0)\ne0\) project its derivative at zero onto its residual direction and restrict to mean-zero inputs, obtaining row norm \(q\). A necessary test is
\[
 |F(0)|\le qr+[a(t)b^2+2a'(t)b+a''(h)]r^2+E/A^2 .
\]
Expand the phases using \(|e^{ix}-1-ix|\le x^2/2\) and the lengths to first order. This avoids paying for the orthogonal component of the derivative.

## Limits

The half-list signs shift with an extra sign on wraparound. Rule out fewer directions separately by \(L\ge 2j a(\pi/j)\) for \(j\) directions. Check every surviving root and convex reconstruction, including inward determinant signs. A local stationary point alone gives no competition bound.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), no direct use.** There is no established convex angular neighborhood for Wilson configurations with a positive support cost.
- **ARGUED · Fixed-perimeter width for larger powers of two (2026-12-26), untested.** Try \(n=32\). Stop this certificate if the preliminary gap interval reaches zero or either multiplier margin is nonpositive.
