---
name: Local spectral counting by a finite-time sign filter
does: Bound the dimension of a concentrated band by a comparison spectrum on a larger region.
use_when: Wave evolution is local up to a time horizon but truncating a state destroys its spectral support.
kind: counting
field: Spectral theory and optics
status: proved
checked: Codex checked the filter sign, restriction and rank comparison by hand. Also checked the extremality and mean-delay steps. Maxwell domain and certified constants not audited.
source: https://doi.org/10.5281/zenodo.25654039 (Thm. 1(a), pp. 3–4, steps 1–4 and Supplement S2.3, S2.9, S5.2)
found: 2026-12-26
---

## Statement

PROVED mechanism. Let \(G,G'\) be self-adjoint, with a common closed subspace \(V\) identified isometrically. Write \(Q\) for projection onto \(V\), \(P=1_{[r,1]}(G)\), \(0<r\le1\). Suppose the forms of \(e^{-itG},e^{-itG'}\) on \(V\) agree for \(|t|\le d\). If \(X\subset\operatorname{ran}P\) is linear with \(\|Qu\|^2\ge p\|u\|^2\) throughout, \(0<p<1\), choose \(0<y\le r\),
\(d=2\operatorname{artanh}\sqrt{1-p}/\sqrt y\).
Then for every \(b>1+y\)
\[
 \dim X\le\operatorname{rank}1_{(0,b)}(G').
\]

## Why it works

CHECKED. Take \(\Phi(w)=\sinh^2((d/2)\sqrt{w(b-w)})\), defined by its even series. Off \((0,b)\) it lies in \([-1,0]\). On the signal band its minimum \(m>(1-p)/p\), since the endpoint products exceed \(y\). The function \(1+2\Phi(w)-\cos(d(w-b/2))\) has exponential type \(d\) and decays as \(O(1/|w|)\) on the real tails by expanding the square root. CITED Paley–Wiener therefore gives a Fourier measure for \(\Phi\) supported in \([-d,d]\), adding back the elementary atoms.

For unit \(u\in X,\ v=Qu,\ q=\|v\|^2\), one has \(\|Pv\|\ge|\langle u,v\rangle|=q\). The filtered form is at least \(q((1+m)q-1)>0\). It transfers to \(G'\), where projection onto \((0,b)\) must therefore be injective on \(QX\). In a unit-speed wave equation the two evolutions by opposite half times realize this form using a collar of thickness \(d/2\). The paper then lowers the Maxwell curl form by replacing the index with its maximum and averages the plane-wave count over boundary phases.

PROVED trace use in [the supplement](https://zenodo.org/records/25654039/files/paper-e-supplement.pdf?download=1), Corollary S2.3 and Theorem S5.2(a). If the bound \(N_p\) is available at every share \(0<p<1\), apply it to the spectral range of \(PQP\) above \(p\). Then \(\operatorname{Tr}PQP\le\int_0^1 N_p\,dp\) by integrating the spectral counts. For a contraction \(I\) from \(N\) incoming channels on an angular frequency interval of length \(2\pi\Delta f\) into the band, \(II^*\le P\). When the last integral is finite, \(QI\) has a square-integrable kernel \(c(\omega)\). Parseval under time shifts gives the dwell matrix \(2\pi c(\omega)^*c(\omega)\). Averaging its trace per channel and frequency gives \(N\Delta f\, T_{\rm mean}=\|QI\|_{HS}^2\le\operatorname{Tr}PQP\). This converts subspace counts into a mean-delay bound.

## Limits

CHECKED extension. A uniform form error \(\epsilon\|v\|^2\) in the filtered comparison is affordable only by this argument when \(\epsilon<(1+m)p-1\). Concentration of individual basis vectors need not hold on their span. A zero mode is excluded by \(\Phi(0)=0\).

PROVED optimality for this filter class, supplement Theorem S2.9, pp. 11–12. If \(\Psi\) is the Fourier transform of a finite measure supported on \([-d,d]\), real on the real axis, at least \(-1\) everywhere there and nonpositive outside \((0,b)\), then \(\Psi\le\Phi\) inside. CHECKED. Let \(c=b/2,\ T=1+2\Phi\). If \(\Psi\) wins at one point, \(G=T-\lambda(1+2\Psi)\) vanishes there for some \(0<\lambda<1\). It is positive at both endpoints, forcing at least two interior zeros with multiplicity. At \(c\pm\sqrt{c^2+(j\pi/d)^2}\), \(j\ge0\), it alternates strictly. Hence the zero count in the disk about \(c\) of radius \(r>c\) is at least
\[
 2+2\lfloor (d/\pi)\sqrt{r^2-c^2}\rfloor .
\]
Integrating in \(dr/r\) to radius \(R\) gives at least \(2dR/\pi+\log R-O(1)\). Indeed with \(v=(d/\pi)\sqrt{r^2-c^2}\) the weight becomes \(v\,dv/(v^2+(dc/\pi)^2)\), and the centered fractional part has bounded primitive. The entire-function bound \(|G(x+iy)|\le C e^{d|y|}\) and Jensen's formula give at most \(2dR/\pi+O(1)\), including multiplicity at the center. Thus a better boundary exponent requires changing the comparison, as in [the boundary commutator argument](sylvester-layer.md).

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Try bounding a low-energy multiplicity by a comparison Hamiltonian with gauge projection, after rescaling the band. First test whether a physical collar gives the stated error uniformly for the real-time generator of the lattice transfer. Euclidean positivity alone does not do so. A bound growing like the number of links also fails. Open as a counting step only.
