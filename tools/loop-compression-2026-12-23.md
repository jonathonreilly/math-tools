---
name: Relative compression on prescribed winding holonomies
does: Preserve thermal Schatten norms under rare holonomy restrictions and bound trace-norm errors for split transfers.
use_when: A boundary event can be averaged over private links even when its compressed operator has no sign.
kind: comparison
field: Positive kernels and lattice gauge theory
status: conditional
checked: Codex checked the earlier comparison and added the trace-norm, private-link, odd-period and distributed twist arguments by hand. No continuum claim.
source: https://arxiv.org/pdf/2612.36602v1 Appendix A p. 5 for projection motivation only. Extends LIBRARY loop-compression.md of 2026-12-22, originally inspired by https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Positive-scalar-curvature-and-uniform-codimension-two-width-September-23-2026/build/appendices/shield-global.tex#L235-L329 . Wilson arguments derived here.
found: 2026-12-28
---

## Statement

CHECKED by hand. Let \(H\) be positive semidefinite Hilbert–Schmidt with nonnegative real kernel on a probability space. Write \(P=1_E\) as a multiplication projection. For \(p>0,\epsilon\ge0\) assume the pointwise bridge bound
\[
 |H(P-pI)H|(x,y)\le p\epsilon\,H^2(x,y)
\]
where the bars mean absolute value of kernel entries. For \(m\ge1,\ A=H^{2m},\ 0\le S\le A\), and \(r\ge1\) such that \(mr\) is an even integer, or \(r=\infty\),
\[
 \|S^{1/2}(P-pI)S^{1/2}\|_r\le p\epsilon\|A\|_r,\qquad
 \left|\|PSP\|_r/p-\|S\|_r\right|\le\epsilon\|A\|_r .
\]
The earlier even-moment estimate at \(m=1\) allows self-adjoint \(H\) by using \(A=H^2\) and the polar decomposition. The extension includes **trace norm** at \(m=2\). All statements below concern finite lattices.

**Wilson version.** Use the positive four-dimensional SU(2) time transfer \(T\) with normalized link Haar measure, gauge projection, half spatial actions at its ends, and plaquette action \(\beta(1-\mathrm{Re}\,\mathrm{tr}(U_p)/2)\), \(\beta\ge0\), spatial periods at least three. At an interior slice take \(M\) fixed holonomy words. For each word choose \(n\ge2\) distinct links traversed once, in either orientation, absent from every other word. No two selected links **of that word** may share a plaquette. Unselected portions can overlap. For any event of independent product-Haar mass \(p>0\) in these words put
\[
 K=4+6\beta,\quad B_0=(3\pi e/4)K^{3/2},\quad
 \delta=(B_0-1)(1-3/(2K))^{n-2},\quad
 \epsilon=(1+\delta)^M-1 .
\]
The bridge bound holds with \(H=T^k\) for every integer \(k\ge1\), also with unequal positive integer times on the two sides and the corresponding total time on the right. Work on the full slice space with \(T\) zero off the gauge-invariant space. For **every integer \(D\ge4\)**, \(A=T^D,\ 0\le S\le A\),
\[
 \|A^{1/4}(P-pI)A^{1/4}\|_2\le p\epsilon\sqrt{\operatorname{Tr}A},\qquad
 \|S^{1/2}(P-pI)S^{1/2}\|_1\le p\epsilon\operatorname{Tr}A .
\]
Straight disjoint windings qualify. From \(L\) private singly used links in an arbitrary word one can select at least \(\lceil L/19\rceil\) by greedily deleting each link and at most \(6\cdot3\) neighbours. The result holds also for a test depending on unselected links provided its product-Haar mass in the words is \(p\) for each fixed exterior and it uses none of the selected links separately.

## Why it works

**Trace ideals.** For \(B=H(P-pI)H\), integrate \(\operatorname{Tr} B^{mr}\) as a cycle, bounding each kernel entry separately. Evenness gives \(\|B\|_{mr}\le p\epsilon\|H^2\|_{mr}\). At infinity use \(|Bf|\le p\epsilon H^2|f|\). Surround \(B\) by \(H^{m-1}\) on both sides and apply Schatten Hölder with outer exponents \(2mr/(m-1)\), omitting these factors at \(m=1\). This costs exactly \(\|H^{2m}\|_r\) after multiplying the three norms. The map \(A^{1/2}f\mapsto S^{1/2}f\) extends by zero to a contraction. Sandwich by it and its adjoint. The nonzero spectra of \(PSP\) and \(S^{1/2}PS^{1/2}\) agree.

**Including odd periods.** Write \(X=P-pI\), \(a=\lfloor D/2\rfloor,\ b=D-a\). In a transfer eigenbasis with eigenvalues \(t_j\), AM–GM on the pair of powers gives
\[
 \|T^{D/4} X T^{D/4}\|_2^2
 =\sum_{jk}|X_{jk}|^2(t_j t_k)^{D/2}
 \le\sum_{jk}|X_{jk}|^2 t_j^a t_k^b
 =\operatorname{Tr}(X T^a X T^b).
\]
Indeed \(|X_{jk}|=|X_{kj}|\). In the last trace split \(a,b\) into two positive integer parts each. Group the cycle into two disjoint bridges, each with one insertion. Bound both kernel entries in modulus and integrate to get \((p\epsilon)^2\operatorname{Tr}T^D\). Multiply by \(T^{D/4}\) on both sides using Schatten exponents \(4,2,4\) and then the contraction. No fractional-time kernel inequality, dimension loss or inverse-probability factor occurs.

**Bridge estimate.** Fix endpoints and condition on all but one selected set. Each free link has a translated Haar density proportional to \(e^{\kappa x}\) with \(x\) the quaternion scalar part and \(0\le\kappa\le6\beta\), by adding the incident staples as vectors. The links are independent conditionally. Translations between factors and inversion preserve the required norm bounds. For \(t=1-x\), Haar has density \(2\sqrt{t(2-t)}/\pi\), so restricting to \(0\le t\le1/K\) gives supremum at most \(B_0\). Integrate the derivative of \(x(1-x^2)^{3/2}e^{\kappa x}\) over \([-1,1]\) to obtain \((4+\kappa)\mathbb E(1-x^2)\ge3\).

CITED Schur orthogonality and the SU(2) character formula. For dimension \(d\ge2\) group consecutive character phases into pairs and at most one triple. The normalized absolute sums are \(|x|\) and \(|4x^2-1|/3\), both at most \(1-(1-x^2)/2\). Thus each nontrivial Fourier block has norm at most \(1-3/(2K)\). For two factors use Plancherel instead. Each is scalar times unitary with \(\sum_{d\ge2}d^2|b_d|^2\le B_0-1\) for its multipliers. Cauchy and Fourier inversion give density error \(\delta\) relative to Haar. Integrate one word at a time against the resulting uniform bounds. Subsequent tests no longer use its selected links. For \(\delta<1\) this gives lower factor \((1-\delta)^M\) and upper \((1+\delta)^M\). Otherwise the lower estimate is trivial. This reasoning also bounds centred signed insertions by their Haar \(L^1\) norm times \(\epsilon\).

**Independent, all-period check by a distributed rotation.** For one edge-simple word \(V=g_1\cdots g_L\) on a spatial slice and \(D\ge3\), let \(\rho=T^D/\operatorname{Tr}T^D\) on the full slice space, extended by zero off the physical space. Write \(h_j=g_1\cdots g_j\). For a fixed unit imaginary quaternion \(n\), the change \(F_t:h_j\mapsto e^{ntj/L}h_j\) preserves product Haar by triangularity. Leave other links alone. It changes \(V\) to \(e^{nt}V\) and each link to \(h_{j-1}^{-1}e^{nt/L}h_j\). Let \(U_t\) be pullback. Then
\[
 \operatorname{Tr}(U_t\rho)\ge e^{-6\beta t^2/L},\qquad
 \|(U_t-I)\sqrt\rho\|_2\le |t|\sqrt{12\beta/L}.
\]
Indeed this trace integrates the kernel \(T^D(F_tx,x)\) divided by the untwisted trace, by splitting into Hilbert–Schmidt factors. In the open cylinder only the first boundary is changed. A plaquette with \(j\) moved links has absolute second action derivative bounded by its weight times \(\beta j^2/L^2\), by the product rule and unit norms. Sum using \(j\le4\) and total weighted incidences \(3L\) (four half spatial plaquettes and one temporal per moved edge). The mean first derivative vanishes since the trace is even by symmetry and the inverse change of variables. Taylor's bound and Jensen give the claim. No equivariance of \(F_t\) is needed on the full slice space.

For any bounded \(f=f(V,\text{off-path links})\), let \(\bar f\) average the first argument against Haar. Compare \(\sqrt\rho\,U_t M_f U_t^*\sqrt\rho\) with \(\sqrt\rho M_f\sqrt\rho\) by changing one factor at a time using Hilbert–Schmidt Cauchy. Average over \(e^{nt}\) Haar, \(|t|\le\pi\), to get
\[
 \|\sqrt\rho M_{f-\bar f}\sqrt\rho\|_1\le 2\pi\|f\|_\infty\sqrt{12\beta/L}.
\]
This last estimate is additive and also works for odd \(D\).

## Limits

The result says how much spectrum is **retained**. For \(S=A,\epsilon<1\), the density matrix \(A^{1/2}PA^{1/2}/\operatorname{Tr}(PA)\) differs from \(A/\operatorname{Tr}A\) in trace norm by at most \(2\epsilon/(1-\epsilon)\). Its nonzero eigenvalues are exactly those of the normalized compression. Thus a label may have a very small Haar mass and still leave the unknown low modes intact. No pointwise-to-trace-norm domination for an arbitrary one-step kernel was used.

The earlier rank-one residual test survives. For \(S=A-R,\ 0\le R\le A,\ \operatorname{rank}R\le1,\ \|A\|=1\), set \(u=\|PSP\|_r/p,\ v=\|S\|_r\). Then \(|u-v|\le\epsilon(1+v)\). At \(r=8\), \(u\le7/20,\epsilon\le1/1000\) yield \(v\le9/25,\ v^8\le1/3000\). The earlier block estimate \(u^8\le1/5000+(2/128)(28/4^6+70/(4^4 16^2)+28/(4^2 16^4))<(11/30)^8\) with \(\epsilon\le1/2000\) gives \(v\le147/400\) and the same eighth-power conclusion. For \(H=T^k\), a bounded product-Haar-centred function \(f\) of the words also gives \(\|H M_f H\|_{\rm op}\le\epsilon\|f\|_{L^1(\mathrm{Haar})}\|H\|^2\). Continuous kernel integrals allow fixing individual holonomies by shrinking neighbourhoods since one selected link per word can be replaced by its product with Haar Jacobian one.

## Tried on

- Yang–Mills (2026-12-28) — CHECKED for compression, open for the gap. For two based windings \(U,V\), independent Haar gives \(1-\operatorname{Re}(UVU^{-1}V^{-1})=2\sin^2 a\,z\) with \(a\) the angle of \(U\) and \(z\) the squared transverse part of \(V\), uniform on \([0,1]\) by the two-plane split of the unit three-sphere. The event of value at least one has probability \((2/\pi)\int_{\pi/4}^{3\pi/4}(\sin^2 a-1/2)\,da=1/\pi\) and is impossible for U(1). At \(n\asymp D,\beta=O(\log D)\) with polynomially many words the error is smaller than any inverse power of \(D\). ARGUED the first test is a second large eigenvalue inside the event. Merely restricting to noncommuting links cannot erase it.
- Overlapping projections (2026-12-28) — CHECKED the coordinate parts of [the pair test](wedge-cover.md) keep the normalized spectrum up to vanishing error on long paths. A useful argument must estimate the dynamics within a patch. The library antecedent and the papers supply no such bound.
