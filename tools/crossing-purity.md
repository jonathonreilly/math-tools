---
name: Purity loss across a cut by gauge averaging on forests
does: Bounds every Schmidt weight across a link cut by a product of one-face affinities.
use_when: A replica or compression argument cuts a gauge-invariant state through concentrated loop variables.
kind: bound
field: Lattice gauge theory and quantum information
status: claimed
checked: Codex hand derivation, including a separate proof of convolution order. Lean verifies the finite weighted inequality. The analytic argument has no Lean verification or peer review.
source: https://github.com/jrusakie/erdos-168/blob/85662f47c387be0606e493379952fd5772392279/density.pdf §2, mixed difference and https://github.com/jrusakie/erdos-675/blob/5894d927f5795fdaa49517155d4dd8c79fbf459b/675-squarefree.pdf §4, Lemma 5. Both motivate the tests only. Local derivation below uses LIBRARY tools/plaquette-moments.md and work/2026-12-25/b08/wilson-packets.md §2
found: 2026-12-26
---

## Statement

**CHECKED by hand, local extension.** Use a periodic SU(2) Wilson rectangle in four dimensions, integer lengths at least three, inverse coupling \(\beta>0\), independent Haar probability on positive links, reverse by inversion, one weight \(e^{-\beta u(U_p)}\) per geometric face with \(u(g)=1-\operatorname{Re}\operatorname{tr}(g)/2\). Write \(a(b)=\int e^{-b u(g)}\,dg\). Take one three-dimensional spatial slice. Use the full tensor product of its link \(L^2\) spaces. Let \(R\) be **any** positive trace-one operator whose configuration law on this slice is the Wilson marginal. In particular take \(R=T^D/Z\) with \(T\) the symmetric transfer in the remaining direction of length \(D\).

Partition the slice links into \(A,B\). Select \(k\) vertex-disjoint spatial plaquettes each meeting both parts, all containing a common axis. For \(R_A=\operatorname{Tr}_B R\),
\[
 \operatorname{Tr}R_A^2\le\|R_A\|_{\rm op}
 \le q_\beta^{\,k},\qquad
 q_\beta={a(\beta/2)^2\over a(\beta)}
 \le 8\sqrt{2/\pi}\,\beta^{-3/2},\qquad 0<q_\beta<1 .
\]
Every eigenvalue of \(R_A\) is at most \(q_\beta^k\). These eigenvalues are the squared Schmidt coefficients of a purification split between \(A\) and everything else. A rank-\(r\) projection on \(A\) captures at most \(r q_\beta^k\) of the mass. Exchange the sides for the same bound on \(B\).

**CHECKED** If \(m\) spatial plaquettes cross the cut one can take \(k\ge\lceil m/27\rceil\). Some orientation has at least \(m/3\) of them. Greedily selecting one removes at most nine parallel plaquettes including itself. Every proper nonempty partition crosses at least one plaquette. Incident perpendicular links share a plaquette, and a perpendicular link connects any two incident collinear links.

## Why it works

**CHECKED · The forest argument.** Write a purification as \(\Psi(x,y,j)\) with coordinates on \(A,B\) and a countable auxiliary label. Thus \(\sum_j|\Psi|^2\,dx\,dy=d\mu\) is the slice law. Choose a bounded strictly positive gauge-invariant weight \(w(x,y)\) depending only on the selected plaquettes, with bounded reciprocal. Weighted Cauchy–Schwarz in the \(x\) integral for any unit vector \(f\) gives
\[
 \langle f,R_A f\rangle
 =\int dy\sum_j\left|\int \bar f(x)\Psi(x,y,j)\,dx\right|^2
 \le\int |f(x)|^2 dx\int {w(x',y)\over w(x,y)}\,d\mu(x',y).
\]
Each plaquette's \(B\)-edges are a proper subgraph of a simple cycle. Their union is a forest. Under \(w\mu\) their marginal is product Haar times \(E_\mu w\). Indeed, average over independent vertex gauge transformations. A leaf vertex integrates its one edge against Haar whatever the other variables are. Remove leaves in turn. At fixed \(x\) each holonomy in the denominator is therefore Haar, independently across selected faces. No gauge condition on \(f\) is needed. Taking \(w=\exp(\frac\beta2\sum_{p}u(U_p))\) on the selected faces bounds the norm by
\(a(\beta/2)^k E_\mu w\).

More generally, for a compact group, a gauge-invariant slice law and disjoint crossing cycles with continuous strictly positive joint holonomy density \(h\) against product Haar, the best bound from these weights is \((\int\sqrt h)^2\). Use the separately conjugation-invariant version of \(h\), since the base vertices are distinct. Minimize \((\int wh)(\int 1/w)\) by \(w=h^{-1/2}\). This does not assume independent Wilson plaquettes.

**CITED and CHECKED · Joint tilt.** The common-axis comparison in the library source gives \(E_\mu w\le[a(\beta/2)/a(\beta)]^k\). Here is a derivation for rectangles with a different spectral proof. Identify SU(2) with the unit three-sphere. Let \(F_b\) have kernel \(e^{b X\cdot Y}\) and let \(z(b)=F_b1=e^b a(b)\) be its constant eigenvalue. For a fixed vector \(v\) put \(h_v=\langle v,F_bv\rangle\). Then
\[
 (b^3(h_v' z-h_v z'))'= b z\langle v,(-\Delta)F_b v\rangle\ge0 .
\]
Indeed \(\Delta_X e^{bt}=(b^2(1-t^2)-3bt)e^{bt}\), \(t=X\cdot Y\), so \(F_b''+3F_b'/b-F_b=(-\Delta)F_b/b^2\) and the scalar equation for \(z\) has zero right side. Each Taylor kernel \(t^j\) is a positive finite-rank Gram kernel of tensor powers and commutes with the spherical Laplacian by the same radial formula and integration by parts. On its finite-dimensional range use simultaneous diagonalization with \(-\Delta\ge0\). The series and its spatial derivatives converge uniformly for fixed \(b\). The bracket multiplied by \(b^3\) vanishes at zero. Hence \(h_v/z\) increases weakly. For \(C_b=e^{-b}F_b\) this proves \(0\le C_c\le [a(c)/a(b)] C_b\) when \(0<c\le b\).

For **any** axis used as time, let \(M\) multiply by the square root of the spatial weight and \(P\) average vertex gauge transformations. The one-step operator is
\(T=M(\bigotimes_e C_\beta)P M\).
The new slice link \(Y_{ij}\) enters as \(g_iY_{ij}g_j^{-1}\) with independent temporal links \(g\), exactly the gauge average. The convolution factors commute jointly with \(P\) by left and right invariance. Thus \(T\ge0\) and its cyclic integral \(\operatorname{Tr}T^D=Z\) includes the final time links. Inserting a bounded slice multiplier in this trace proves the marginal assertion. Kernels are bounded on probability spaces, so two factors suffice for trace class.

Now choose the common **spatial** axis of the marked faces as time, of length \(N\). The weight \(w\) changes just the corresponding temporal convolutions from \(\beta\) to \(\beta/2\). With \(k_i\) changes at step \(i\), tensor order, gauge compression and multiplication on both sides give \(0\le T_i\le [a(\beta/2)/a(\beta)]^{k_i} T\) in this new direction. By CITED Schatten Hölder and eigenvalue min–max,
\[
 Z E_\mu w=\operatorname{Tr}\prod_i T_i
 \le\prod_i(\operatorname{Tr}T_i^N)^{1/N}
 \le [a(\beta/2)/a(\beta)]^k Z .
\]
There is no multiplication of noncommuting order inequalities. Finally the Haar density of \(X\cdot Y\) for fixed \(X\) is \(2\sqrt{1-t^2}/\pi\) by slicing the sphere. Thus
\(b^{3/2}a(b)=(2/\pi)\int_0^{2b} e^{-s}\sqrt{s(2-s/b)}\,ds\)
increases to \(\sqrt{2/\pi}\). Bound one factor \(a(\beta/2)\) and the ratio separately. Strict \(q_\beta<1\) follows by strict Cauchy–Schwarz.

## Limits

**CHECKED** [Forest.lean](../work/2026-12-23/b02/Forest.lean) proves the finite real-amplitude inequality after clearing denominators. For integer arrays with positive \(w,v\), \(w_{yi}v_{yi}=K\), and \(\sum_y v_{yi}\sum_j w_{yj}p_{yj}^2\le M\) for every \(i\), it gives \(K\sum_y(\sum_i p_{yi}f_i)^2\le M\sum_i f_i^2\). Its proof pairs the cross terms before summing. The result for complex amplitudes, continuous gauge integrations and trace comparisons above is by hand.

The full swap has **no** crossing face. This bounds the opposite quantity from the purity lower bound needed for doubling. A change to dressed variables need not preserve the tensor partition. The gauge-invariant subspace need not split as a tensor product. Partial traces here use its embedding into the raw link spaces. The forest step works also for U(1), and even a single sharply concentrated angle will suppress a proper swap. No mass-gap conclusion follows.

## Tried on

- Yang–Mills (2026-12-26) — CHECKED. A proper raw link swap in two replicas has mean \(\operatorname{Tr}R_A^2\), by contracting two copies in a product basis. Every such mean tends to zero uniformly in box size. This rules out reconstructing a near-one full swap by multiplying the true one-block means. See [the parity and seam tests](../coverage/2026-12-23.md).
- Gauge state compression (2026-12-26) — ARGUED. A tensor representation with at most \(r\) Schmidt terms across this cut fails at squared overlap \(1-\varepsilon\) if \(r q_\beta^k<1-\varepsilon\). Test this before optimizing the tensors. This says nothing about a representation which absorbs the crossing entanglement into its coordinates.
