---
name: Clutching opposite vortices on separate purity plateaus
does: Realize a prescribed Chern line while returning one scalar occupation exactly.
use_when: Two disjoint patches allow different columns of a frame to leave the target.
kind: construction
field: Topological bands
status: proved
checked: CHECKED by Codex on the two local matrices and on the essential-supremum obstruction. No Hamiltonian implementation checked.
source: https://hexagonmath.org/2612.07495v1 — Section on the exact scalar resource and construction appendix, first two subsections · [TeX 01](../work/01.txt) lines 869, 337, 378
found: 2026-12-27
---

## Statement

PROVED. On the oriented two-torus take measurable \(0\le f\le1\), \(P_0=\mathrm{diag}(1,0)\). A continuous \(U\in U(3)\) with \(U(P_0\oplus f)U^*=P\oplus f\) a.e., for continuous rank-one \(P\) of nonzero Chern number, requires two nonempty open patches where respectively \(f=1,0\) a.e. These suffice for every analytic such \(P\), with \(U\in SU(3)\) Gevrey of any fixed order \(s>1\).

## Why it works

The first two columns must each leave the target somewhere or they frame a nontrivial line. Intertwining forces purity there. Put vortices of degrees \(q,-q\) in the filled and empty disks. Their product phase \(\phi\) admits a log around both, so cut that log to zero outside. In each disk with radial flat bump \(\eta\) positive inside, set
\(b=r^{|q|}\phi/(r^{2|q|}+\eta^2)^{1/2}\), \(t=\eta/(r^{2|q|}+\eta^2)^{1/2}\).
Use radial bumps smooth in \(r^2\) of order \(s\).
\[
 U_+=\begin{pmatrix}|b|^2&-t&-t\bar b\\tb&b&-t^2\\t&0&\bar b\end{pmatrix},
\qquad U_-=1\oplus\begin{pmatrix}b&t\\-t&\bar b\end{pmatrix}.
\]
CHECKED. With \(|b|^2+t^2=1\), the third filled column is the conjugate cross product of the first two. The second is the empty line \((-t,b,0)\). Both matrices glue to \(\mathrm{diag}(1,\phi,\bar\phi)\). Only the filled disk changes the target, with complementary winding \(q\). Choose the sign for the desired class. CITED line-bundle classification gives a smooth target rotation. Approximate by a polynomial unitary after polar correction and align the resulting \(P'\) exactly by the polar part of \(PP'+(1-P)(1-P')\) when \(\|P'-P\|<1\). Compensate its total determinant on the scalar.

## Limits

CHECKED. If \(a\le f\le b_0\) a.e., joint operator-norm error in essential supremum is at least \(\max(a,1-b_0)\). Projected column sections have zeros. Approach each through good points and test on that column, using the complement for column two. The construction needs nonanalytic cutoffs and preserves no specified purification.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED. No direct use. Opposite clutching is available even for abelian line bundles and gives no suppression of winding weights.
