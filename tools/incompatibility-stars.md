---
name: Span moments from stars in the hard-core pressure
does: Turn log coefficients per translation class into high moments of geometric size using forced neighbors.
use_when: Positive hard objects have many incompatible translates when they span a large distance.
kind: multiscale
field: Polymer gases and planar geometry
status: proved
checked: Codex checked the graph sign, stabilizer count and moment powers by hand. Analytic pressure estimates and the local splice are not independently verified.
source: 237.01 transverse spans and projection loss https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Radial-transfer-estimates-and-polygon-length-laws-for-honeycomb-walks-September-26-2026/build/sections/pressures.tex#L394-L435 · 237.01 diameter conversion https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Radial-transfer-estimates-and-polygon-length-laws-for-honeycomb-walks-September-26-2026/build/sections/tails.tex#L8-L58 · 237.03 alternative strip placements https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cylinder-loop-weights-and-planar-nesting-September-26-2026/build/sections/05_pressure.tex#L936-L998 · 237.06 connected clusters and exponential tails https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cylinder-amplitudes-and-logarithmic-bridge-length-windows-on-the-honeycomb-lattice-September-26-2026/build/sections/05.tex#L216-L295
found: 2026-12-22
---

## Statement

**PROVED** (star estimate). For nonnegative activities \(w_\gamma\) on a hard-core family, incompatibility includes equality. Let \(M_\gamma=\sum_{\eta\not\sim\gamma}w_\eta\). For \(Z(s)\) the compatible-subset partition with factors \(s w\), in finite volume
\[
 \sum_\gamma w_\gamma M_\gamma^{m-1}\le m!\,|[s^m]\log Z|,\qquad m\ge1.
\]
The same holds per unit axial length with free translation classes if the connected sums per length exhaust the infinite ones and the limiting coefficient exists. On a cylinder of width \(N\), suppose these coefficients are \(O_m(N^{-1})\), the singleton density is \(\asymp N^{-1}\), and \(M_\gamma\ge c(H_\gamma-2)_+/N\) for axial span \(H\). Then \(\sum_{\gamma/\mathrm{axis}}w_\gamma(1+H_\gamma)^{m-1}=O_m(N^{m-2})\). If length is at most \(CN(1+H)\), the mass on \(H_\gamma>N^{1+\delta}\) with any fixed nonnegative length power is \(O_{\delta,p,K}(N^{-K})\) for every \(K\) and fixed \(\delta>0\).

**PROVED** The stronger input in 237.06 is a per-row pressure \(L_N\) with \(-L_N(-a)\) analytic along \([0,a_*]\) and bounded by \(C/N\) at fixed \(a_*>0\). If \(M_\gamma\ge J_N(H_\gamma-C_0)_+\), \(NJ_N\ge j_0>0\), then for \(0<\epsilon<a_*j_0\)
\[
 \sum_{\gamma/\mathrm{axis}}w_\gamma e^{\epsilon(H_\gamma-C_0)_+/N}
 \le \frac{C}{a_*N}\left(1-\frac{\epsilon}{a_*j_0}\right)^{-2}.
\]

## Why it works

**CHECKED** In the ordered connected expansion each tuple has alternating connected-subgraph sum of sign \((-1)^{m-1}\) and magnitude at least one if connected. Delete and contract an edge, merging parallel edges. After extracting the sign the two connected contributions add. Keep only tuples with center first and all other objects meeting it. Leaves can repeat. For \(p\) powers of length, using moment \(m-1\ge p\) costs at most \(O(N^{2p-1-\delta(m-1-p)})\) on the tail.

**PROVED** A winding test curve on the honeycomb cylinder intersects each translate class modulo the period and a spanning subpath's displacement. Periodizing both lifts gives independent linear directions plus bounded errors, hence an intersection by degree. For transverse displacement \(j\) there are \(N|j|\) cosets. A stabilizer of size \(k\) leaves at least \(N|j|/k\) neighbors against \(N/k\) axial classes. This gives the required linear gain. A face splice with a winding partner extends suppression to tall contractibles. A plane object either collides on projection or survives. Take \(N=\lfloor R^{1-\epsilon}\rfloor\) in three orientations so a survivor of diameter \(R\) is tall in at least one chosen projection unless it collides there.

**CHECKED** The alternating cluster signs make the Taylor coefficients at the negative argument nonnegative after reversing the overall sign. Analyticity along the interval forces the radius to reach its end by the positive-series singularity theorem. Thus order \(m+1\) costs at most \(C/(Na_*^{m+1})\). After division by \(m!\) the star inequality leaves \(m+1\), giving the displayed squared denominator. In 237.06 the geometric gain also follows by comparing two row shifts separated by the object's height and averaging their equal relative query points over horizontal translations. Disjointness at both shifts would place one query in opposite open sides.

## Limits

Fixed moment bounds do not imply an exponential tail. The sign argument needs a positive hard-core representation and counts connected tuples, not arbitrary signed correlations. In 237.03 positive placement weights give another route. If \(Q_N=\sum w(N-H)_+=aN+b+O(N^{-1})\), then \(a=\sum w\). Subtract \(aN-Q_N=\sum w\min(N,H)\) at widths \(N,N/2\) to bound mass above \(N\) by \(O(N^{-2})\).

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested for a positive surface representation. Seek a positive gas of winding sheets whose intersection pairing forces translated neighbors. First test whether two overlapping sheets are actually excluded and whether the connected coefficients alternate. Ordinary SU(2) labels admit fusion at a shared bond. A bare disjoint-sheet assumption would lose those terms, and in four dimensions the planar intersection argument for curves fails.
