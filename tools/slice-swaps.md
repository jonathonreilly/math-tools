---
name: Loss of coherence between separated parts of a thermal slice
does: Bound the spectral effect of mixing sectors by the thermal probability of the set through which every swap must pass.
use_when: A change of variables exchanges equally weighted sectors but forces a local observable away from its usual value.
kind: comparison
field: Operator theory and lattice gauge theory
status: conditional
checked: Codex derived the estimates by hand. Lean verified the scaled triangle obstruction, the quadratic error identity and the action cost only.
source: https://arxiv.org/pdf/2612.36602v1 Appendix A p. 5 motivates the mixing question. The theorem and Wilson application below are independent derivations in this survey.
found: 2026-12-28
---

## Statement

CHECKED by hand. Let \(A\ne0\) be positive trace class on a complex Hilbert space, \(S=\operatorname{Tr}A,\ B=A^{1/m}\), \(1\le m<\infty\). Suppose \(W\) is a contraction, \(E\) an orthogonal projection, and
\[
 (I-E)W(I-E)=0,\qquad \operatorname{Tr}(EA)/S\le\eta.
\]
Then
\[
 \|B^{1/2} W B^{1/2}\|_m\le 2\eta^{1/(2m)}S^{1/m}.
\]
If \(W=W^*=W^{-1}\), both \(P=(I\pm W)/2\) are projections. For \(m=1,2\), set \(X=B^{1/2}PB^{1/2}\), \(\gamma=\eta^{1/(2m)}\), \(e_m=(1/2+\gamma)^m-2^{-m}\). Then
\[
 \|X^m-2^{-m}A\|_1\le e_m S.
\]
The same conclusion holds for any projection with \(\|X-B/2\|_m\le\gamma S^{1/m}\). If \(X\ne0\), the purity \(\operatorname{Tr}(Y^2)/(\operatorname{Tr}Y)^2\) at \(Y=(PBP)^m\) differs from the purity at \(A\) by at most \(4\cdot 2^m e_m\). This controls a normalized spectral statistic in arbitrary dimension.

## Why it works

Write \(W=EW+(I-E)WE\). In each term apply Schatten Hölder with exponents \(2m,2m\). Scalar Jensen on eigenvectors of \(EBE\) gives \(\|B^{1/2}E\|_{2m}^{2m}=\operatorname{Tr}((EBE)^m)\le\operatorname{Tr}(EA)\). The unrestricted factor costs \(S^{1/(2m)}\). For \(m=2\) expand \(X^2-(B/2)^2=(X-B/2)X+(B/2)(X-B/2)\) and apply Hilbert–Schmidt Cauchy. Normalizing the two positive operators costs at most \(2e_m/2^{-m}\) in trace norm by adding and subtracting \(X^m/(2^{-m}S)\). Taking the trace of the difference of squares costs at most twice this. The nonzero spectra of \(PBP\) and \(X\) agree.

**A chart for SU(2).** Use the Wilson convention of [loop compression](loop-compression.md) on a periodic box with timespan \(D\ge4\), take \(A=T^D\), and use two edge-disjoint spatial loops \(U,V\) based at a common site. Each edge is traversed once. Write \(u,v\) for the unit directions of the imaginary quaternion parts. Under slice product Haar, keep all links except one on \(V\) fixed. Then \(V\) is Haar. At fixed scalar part and fixed transverse direction \(w\) of \(v\) relative to \(u\), the coordinate \(s=u\cdot v\) is uniform on \([-1,1]\). Singular sets are null. Split this interval into four consecutive bins of length \(1/2\). Translate between bins preserving the offset, reconstruct \(v'=s'u+\sqrt{1-s'^2}\,w\), and solve the ordered product for the one omitted link. This preserves Haar, commutes with the vertex gauge action and identifies the invariant slice space with \(\mathbb C^4\otimes K\) for a common space \(K\). The four tilted projections of [wedge cover](wedge-cover.md) are \((I+W)/2\) with \(W\) a signed swap of disjoint bin pairs. The same reasoning allows any phase factors of modulus one consistent with self-adjointness.

**A small exceptional set.** For \(0<t\le1,\ \beta\ge1\), let \(E\) indicate \(|\mathrm{Im}\,V|\le t\) or \(|U_p-1|\ge t/4\) for one spatial plaquette containing the varied edge, using Euclidean quaternion chord. A swap moves \(V\) by at least \(|\mathrm{Im}\,V|/2\) by projection onto \(u\). This is also the distance moved by the edge and by \(U_p\), by isometry. Two points outside \(E\) cannot be paired. Thus the operator condition holds.

Let \(n=\lceil |V|_{\rm length}/19\rceil\ge2\) and use the one-word density error \(\delta\) in [loop compression](loop-compression.md) with this \(n\). A uniform valid choice is
\[
 h_\beta=2(48+4\log 8+6\log\beta)/\beta,\qquad
 \eta=\min\{1,(1+\delta)\pi^2t^3/6+16h_\beta/t^2\}.
\]
Indeed the first event has Haar probability \((4/\pi)\int_0^{\arcsin t}\sin^2 a\,da\le\pi^2 t^3/6\). Apply the bridge bound after cutting the time circle away from the slice. For the second event let \(N\) be the number of sites and \(F\) the total action divided by \(\beta\). Each Haar link has chance at least \(r^3/8\) of chord at most \(r=\beta^{-1/2}\) from identity, by integrating the scalar density over \(1-x\le r^2/2\). On that product set all plaquette chords are at most \(4r\). Counting \(4N\) links and \(6N\) plaquettes yields \(-\log Z\le N(48+4\log8+6\log\beta)\). Convexity of \(\log Z\), with \(Z(0)=1\), gives \(\beta\mathbb E_\beta F\le-\log Z\). Translation invariance within one orientation and nonnegativity imply \(\mathbb E|U_p-1|^2\le h_\beta\), also on rectangles. Apply Markov. These constants are intentionally loose.

## Limits

CHECKED the conclusion concerns normalized spectra. Small coherence between bins does not imply small excited weight within a bin. A change spread across many links need not displace any one plaquette enough. At bounded \(\beta\) the quoted probability estimate can be vacuous.

A direct pointwise comparison of the full Gibbs weights fails already for long straight windings in distinct directions. Take pure imaginary holonomies with \(s\) inside a bin, spread their roots evenly along the two paths and set all other links to identity. For sufficiently long paths an open neighbourhood has \(|\mathrm{Im}\,V|\ge3/4\) and every plaquette incident to the changed link within \(1/16\) of identity. Each of the six moves by at least \(3/8\), so each ends at least \(5/16\) away. The new weight divided by the old is at most \(\exp(-9\beta/32)\) since the action per plaquette is half the squared chord times \(\beta\).

## Tried on

- Yang–Mills (2026-12-28) — CHECKED obstruction for this chart. Take \(|V|_{\rm length}\asymp D,\ \beta\to\infty,\ \beta=O(\log D)\), and \(t=\min(1,h_\beta^{1/5})\). Then \(\eta\to0\). For a coordinate plane the same comparison with \(\gamma=\delta/2\) follows directly from [loop compression](loop-compression.md), since conditional Haar mass given \(U\) is \(1/2\). Thus for \(m=1,2\) all eight purities converge **in difference** to the full purity. This holds without assuming the full purity has a limit. The inverse \(1/(1+R_{\rm loc})\) is a weighted mean of these purities, with weights proportional to squared traces. ARGUED a gain would have to come from estimating dynamics inside a restriction or using a different chart. Kinematic separation alone fails.
