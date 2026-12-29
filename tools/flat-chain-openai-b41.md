---
name: Summing long chains by excluding the constant mode
does: Bound a weighted first derivative on a target slab using only energy on a fixed enlargement, independently of the source length.
use_when: Small-energy pieces admit a common local description with no persistent mode, and every other piece costs a fixed amount.
kind: decay-and-gaps
field: Holomorphic curves on cyclic covers
status: proved
checked: CHECKED by Codex for the Fourier contraction, endpoint cost, overlap factor and the constant-mode test.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Global-Spherical-Shells-on-Minimal-Surfaces-of-Class-VII-September-24-2026/build/sections/cylinder.tex#L33-L185 (§6, small energy) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Global-Spherical-Shells-on-Minimal-Surfaces-of-Class-VII-September-24-2026/build/sections/cylinder.tex#L192-L354 (§6, chains and target slabs)
found: 2026-12-26
---

## Statement

**PROVED.** In the paper, \(Y\) is an infinite cyclic cover of a compact Hermitian complex surface, with lifted metric and smooth height \(h\) increasing by one under a deck generator. Let \(f:\Omega\to Y\) be nonconstant, proper and holomorphic on a domain of the flat cylinder \(v=t+i\theta,\ \theta\bmod 2\pi\). Write \(S_j=[j,j+1]\times S^1\), \(u=|df(\partial_t)|\), \(w\ge0\) measurable and \(M=\sup_j\|w\|_{L^2(S_j\cap\Omega)}<\infty\). For any unit interval \(I\) there are constants \(C,R\) depending only on the fixed geometry such that, with flat source area and finite right side,
\[
 \int_{(h f)^{-1}(I)}uw\le CM\left(1+\int_{(h f)^{-1}(I+[-R,R])}u^2\right).
\]
It also holds on a full half-cylinder cut from a proper normalization, including a fixed initial block in the estimate.

## Why it works

**PROVED.** Choose uniform holomorphic charts with norm distortion at most \(K\), and \(P\ge2\) integral with \(q=2K^2/(e^P-1)\le1/2\). A flat strip has its closed thickening by \(2P+2\) in the source and mapped into a single small chart. Cauchy gives \(m_j=\sup_{S_j}u\le D_0\). In that chart the derivative of the single-valued periodic coordinate map has zero angular average. Estimate positive Fourier coefficients on \(t=j+1+P\) and negative ones on \(t=j-P\).

**CHECKED.** The two geometric tails give \(m_j\le q\max_{|k-j|\le P}m_k\) when the window lies in the chain. Iterate to depth \(\lfloor d(j)/P\rfloor\) with \(d(j)\) distance to the nearer finite endpoint. Each depth occurs at most \(2P\) times. Thus
\[
 \sum_{\text{chain}} m_j\le L=2PD_0/(1-q).
\]
A doubly infinite chain forces zero derivative. The numbers being compared are intrinsic, so no further chart transition factors accumulate.

**PROVED.** Each chain meeting \(I\) reaches a neighbouring nonflat strip within \(\Lambda=\|dh\|_\infty L\) in height. Nonflat strips there cost \(\varepsilon_0>0\) energy in a source thickening by \(Q=3P+4\) and target enlargement by another fixed \(\delta\). Otherwise translated closed graphs of bounded area with vanishing vertical area converge to a horizontal slice. Projection inside an isolating ball is proper, open and closed, filling the missing source discs and forcing flatness. **CITED.** This uses Bishop compactness. With \(R=\Lambda+\delta\) and enlarged energy \(E\), at most \((2Q+3)E/\varepsilon_0\) strips are charged. Each receives at most two chains costing \(\sqrt{2\pi}ML\) each. Cauchy–Schwarz handles nonflat strips. A cut end adds the constant.

## Limits

**CHECKED.** A constant nonzero derivative on a cylinder would have cost proportional to length. The primitive would have a period. Small energy by itself does not exclude it. I did not reprove analytic-cycle compactness. The source gives no uniform contraction for a field-theory transfer kernel.

## Tried on

- **CHECKED · Random local contractions (2026-12-26).** [adjoint-chain](adjoint-chain.md) uses disjoint bands to sum the response when the contraction factor is random and can approach one. The application to a specific adjoint average survives the cutoff. The physical neighbour estimate remains open.

- **ARGUED · Yang–Mills (2026-12-26).** Try a two-sided estimate for a centered transfer response on consecutive blocks of fixed physical length. A single adjoint holonomy fixes an axis, so subtraction of just the scalar vacuum does not justify the local estimate on adjoint variables. Test a pair of based holonomies on the same block and bound runs of near-alignment under the conditional law. One commuting pair defeats a worst-case test. Open for the averaged version.
- **ARGUED · Compactness of holomorphic curves on long necks (2026-12-26).** Check the derivative period in a single-valued chart before summing. Worked for the target slab estimate above.
