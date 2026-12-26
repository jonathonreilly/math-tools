---
name: Thinning transverse coordinates by a polynomial automorphism
does: Repackages the outer end of an enlarged polydisc as one planar variable with bounded logarithmic parameters.
use_when: Planar approximation tolerates passive parameters only if the transverse image on the join is small.
kind: construction
field: Several complex variables
status: proved
checked: Reader checked the escape argument, the ratio induction and the single-valued inverse parameter. The full approximation and period transfer were not rederived.
source: §3, change of coordinates https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Every-complex-K3-surface-is-Oka-September-23-2026/paper.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Every-complex-K3-surface-is-Oka-September-23-2026/build/sections/gluing.tex#L135-L329) | §3, near-identity normalization https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Every-complex-K3-surface-is-Oka-September-23-2026/paper.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Every-complex-K3-surface-is-Oka-September-23-2026/build/sections/gluing.tex#L338-L395)
found: 2026-12-26
---

## Statement

PROVED · Fix \(m\ge2,\ 0<a<1,\ r_m>1,\ r_j<a r_{j-1}\) for \(2\le j\le m\). Let \(P_j(z)=(z/r_j)^d\) and
\[
H(x)=(a x_m,P_2(x_2)-a x_1,\ldots,P_m(x_m)-a x_{m-1}),\quad L=DH(0).
\]
For every sufficiently large integer \(d\) and every \(N\ge1\) on \(E=H^{-N}(\overline\Delta_1^m)\) one has \(\max_{j\ge2}|P_j(x_j)|\le C\max(1,|x_1|)\). On the part with \(|x_1|>r_1\), no coordinate vanishes and \(|H(x)_j/(a x_{j-1})|\le q<1\) for \(j\ge2\), with \(C,q\) independent of \(N,d\). Thus the principal logarithms \(\xi_j=\log(P_j(x_j)/(a x_{j-1}))\) satisfy \(|\xi_j|\le-\log(1-q)\). Put \(\rho_1=1,\ \rho_j=r_j(a\rho_{j-1})^{1/d}\). There is a single-valued holomorphic parameter \(s\) on the open end with
\[
x_j=\rho_j s^{d^{m-j}}\exp\left(\sum_{k=2}^j d^{-(j-k+1)}\xi_k\right).
\]

## Why it works

PROVED · A transverse maximum exceeding both a sufficiently large constant and \(|x_1|\) triples under iteration. Such an orbit cannot return to the unit polydisc. An excessively large \(P_j\) puts the next iterate in this escape region. Apply the first bound also to \(y=H(x)\) and iterate \(P_j(x_j)=y_j+a x_{j-1}\) in logarithms. With \(t=(|x_1|/r_1)^{1/d^{m-1}}\) this gives \(\log^+|x_m|\le C'+2\log t\), hence \(|y_j|\le(r_j+\epsilon)t^{2/d}\) for large \(d\).

CHECKED · Choose \(\epsilon\) with \((r_j+\epsilon)/(a(r_{j-1}-\epsilon))\le q<1\). Induct from \(j=1\) using \(|x_j|\ge(r_j-\epsilon)t^{d^{m-j}}\). The ratio is bounded by \(q t^{2/d-d^{m-j+1}}\le q\), and the next lower bound follows by taking absolute \(d\)-th roots. Define \(s\) by solving the displayed **last** equation, then recover all earlier equations backwards. No complex root choice occurs.

## Limits

CHECKED · For fixed enlarged radius \(R\), fix \(N\) with \(a^NR<1\) first. Then \(H^{-N}L^N\) maps the enlarged polydisc into \(E\) and differs from identity near the unit polydisc by at most \(\theta^d\sum_{i=1}^N a^{-i}\) for a fixed \(\theta<1\). This last estimate is not uniform in \(N\). Thinness is relative to fixed \(s\) in a bounded joining region.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. The large powers and dimension-dependent inverse estimates do not preserve a real compact-group integration contour or its density.
