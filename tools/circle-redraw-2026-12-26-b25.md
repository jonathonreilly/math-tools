---
name: Great-circle redraw under a linear tilt on the three-sphere
does: Bounds full variance by 18 times random-circle conditional variance uniformly in the field, and identifies when one fixed axis suffices.
use_when: A compact group centering argument must survive a concentrated Wilson conditional law.
kind: comparison
field: Probability on compact groups
status: claimed
checked: Codex derived the analysis by hand and kernel-checked eleven algebraic steps in work/CircleChecks.lean. No formal proof of disintegration, integration, special-function estimates or gauge covariance.
source: https://doi.org/10.5281/zenodo.25648357 §4 pp. 10–11 motivated the centering test. This is a separate deduction extending LIBRARY circle-redraw.md (2026-12-22). The paper makes no Wilson claim.
found: 2026-12-26
---

## Statement

**ARGUED · independent extension of the library comparison.** Let \(\sigma\) be Haar probability on unit quaternions \(S^3=\mathrm{SU}(2)\), \(a(q)=\operatorname{Re}q\), \(d\mu=e^{ta}d\sigma/Z(t)\), \(0\le t<\infty\). For a unit imaginary \(v\), \(P_v\) averages on \(q\exp(\theta v)\) with density proportional to \(e^{t a(q\exp(\theta v))}\) against uniform angle. With \(v\) independently uniform on \(S^2\), \(K=\mathbb E_v P_v\), for all real \(f\in L^2(\mu)\),
\[
 E:=\langle f,(I-K)f\rangle=\mathbb E_v\|(I-P_v)f\|_2^2
 \ \le\ \operatorname{Var}_\mu f\ \le\ 18 E .
\]
Left multiplication has the same assertion by inversion. This replaces the previous upper factor 13116 by a hand-derived 18. No optimality is claimed. In contrast, for \(t>5\) two orthogonal fixed axes admit a nonconstant centered test with **sum** of the two losses at most \(2\operatorname{Var}_\mu f/(t-5)\).

**ARGUED · gauge-invariant corollary.** In finite periodic SU(2) Wilson theory of side \(D\ge3\), let \(H_l\) integrate link \(l\) conditionally on the other links, and \(P_{l,v}\) conditionally redraw that link along a right circle with **deterministic** axis \(v\) in its original coordinates. For gauge-invariant \(F\in L^2\) the full Wilson norms satisfy, for each link separately,
\[
 \|(I-P_{l,v})F\|^2\le\|(I-H_l)F\|^2\le18\|(I-P_{l,v})F\|^2 .
\]
The exterior is integrated in this formula.

## Why it works

**CHECKED by hand · transition density.** By disintegration each \(P_v\) is an orthogonal projection, giving the energy identity and easy direction. For \(y\ne\pm q\), let \(\theta\in(0,\pi)\) be the spherical distance and \(R\) the maximum real part on the great circle through \(q,y\). Write
\[
 I_0(x)=\pi^{-1}\int_0^\pi e^{x\cos s}\,ds,\qquad r(x)=I_0'(x)/I_0(x).
\]
The tangent \(qv\) is uniform. Folding the angular coordinate gives density \(1/\pi\) before weighting, against Haar's \(2\sin^2\theta/\pi\). The circle normalizer is \(I_0(tR)\) because the real part is a shifted cosine of amplitude \(R\). Hence
\[
 \frac{K(q,dy)}{\mu(dy)}=\frac{Z(t)}{2I_0(tR)\sin^2\theta}
 \ge\frac{r(t)}{t\sin^2\theta}.
\]
Indeed \(I_0\) increases on the positive axis and \(Z(t)=2I_0'(t)/t\) by integrating \((\sin s\,e^{t\cos s})'\). Interpret \(r(t)/t=1/2\) at zero.

**CHECKED by hand · two bounds on the circular mean.** For \(x>0\),
\[
 r(x)\ge\frac{\sqrt{1+x^2}-1}{x}\ge\frac{x}{x+2},
 \qquad x(1-r(x))\le2/3.
\]
The same angular integration gives \(r'=1-r^2-r/x\). Expand the exponential and integrate the even powers of cosine, obtaining \(I_0=\sum_{k\ge0}(x^2/4)^k/(k!)^2\). Thus \(r/x\) is the mean of \(1/(2k+2)\) with probabilities proportional to those terms. It decreases because differentiation in \(\log(x^2/4)\) gives covariance with \(k\), nonpositive by pairing two independent copies. Hence \(r'\le r/x\), giving the first root bound. For \(x\le4/3\), \(\sqrt{1+x^2}\ge x+1/3\) gives the second. For \(x>4/3\) compare with \(g=1-2/(3x)\). The residual \(1-g^2-g/x-g'=(3x-4)/(9x^2)>0\). Subtract the equations and use the integrating factor for \((r-g)'+(r+g+1/x)(r-g)\ge0\).

**CHECKED by hand · use one weight for both inequalities.** If \(0\le t\le16\) the density bound is at least \(1/(t+2)\ge1/18\). Integrate half the squared pair difference. For \(t>16\) put \(h(q)=t(1-a(q)),\ W=h+2\). The density of \(z=1-a\) is proportional to \(\sqrt{z(2-z)}e^{-tz}\) on \([0,2]\). Integrating the derivative of \(z^{3/2}(2-z)^{1/2}e^{-tz}\) gives \(\mu h=3/2-\mu[z/(2-z)]/2\le3/2\), so \(\mu(1/W)\ge2/7\).

Write \(X=\sqrt{h(q)},Y=\sqrt{h(y)}\). The triangle inequality through the pole gives
\[
 t\sin^2\theta\le t|q-y|^2\le2(X+Y)^2\le W(q)W(y)
\]
since the last difference is \((XY-2)^2\). As \(r(t)\ge1-1/t\ge15/16\), the kernel dominates \(15\,d\mu(y)/(16W(q)W(y))\). Subtract the mean relative to \(d\mu/W\), calling the result \(f_0\). Now \(B=\int f_0^2/W\,d\mu\) satisfies
\[
 E\ge (15/16)\mu(1/W) B\ge(15/56)B .
\]

On a random circle through \(q\), \(R^2=a^2+(1-a^2)u^2\) with \(u\) uniform on \([-1,1]\) (at the poles take any such \(u\)). Squaring gives \(R\ge |a|+(1-|a|)u^2\). The mean real part on this circle is \(Rr(tR)\ge R-2/(3t)\). Averaging \(u^2\) yields \(Kh\le2h/3+2/3\), hence \(3(W-KW)\ge W-4\). By reversibility,
\[
 \int f_0^2\frac{W-KW}{W}\,d\mu\le E.
\]
To see it, symmetrize in \(q,y\). After multiplying the pair difference by \(W(q)W(y)\), the remainder is \((W(y)f_0(q)-W(q)f_0(y))^2\). Thus \(\operatorname{Var}_\mu f\le\mu f_0^2\le3E+4B\le(3+224/15)E<18E\) for \(E>0\), with the weak bound also valid at zero.

**CHECKED by hand · frozen axes.** Write \(q=a+bi+cj+dk\). For \(f=ad\), centered by reflection in \(d\), the functions \(ad+bc,\ ad-bc\) are invariant under right multiplication by circles \(i,j\) respectively. The two squared losses sum to at most \(2L\), \(L=\mu(b^2c^2)\), by best approximation. Infinitesimal rotation \((a,b)\mapsto(-b,a)\) as a vector field applied to \(bc^2 e^{ta}\) gives \(tL=\mu(ac^2)\le\mu(c^2)\). Rotational invariance of the three imaginary coordinates gives \(\mu(c^4)=3L\) by rotating \(b,c\) by \(45^\circ\). Thus \(\mu(c^2)=\mu(a^2d^2)+5L\) by the unit sphere equation, proving the claim. The two circles generate the group, so jointly fixed functions are constants, as the tilted and Haar measures are equivalent for fixed \(t\).

**CHECKED in Lean** the two rotation identities, amplitude and comparison polynomials, the product inequality, the reversible square and the linear cost implications in [CircleChecks.lean](../work/CircleChecks.lean). See [axioms](../work/lean-2.log). These checks do not formalize the analysis.

## Limits

The comparison concerns conditional redraws. Haar projections of square roots obey a different estimate. A single linear field is used throughout. An exterior-dependent choice of axis need not obey the fixed-axis corollary. No lower bound for the spectral gap of the full link dynamics or of the physical transfer matrix follows. The constant is at least three in the uniform-in-tilt problem by the transverse test in the library's tilted-angle.md.

## Tried on

- **CHECKED by hand · SU(2) Wilson variance (2026-12-26), worked locally.** With plaquette weights \(\exp(\beta\operatorname{Re}\operatorname{tr}U_p/2)\), \(\beta\ge0\), sum the six oriented three-link return products \(B_l\) for the link \(U_l\). Freeze the other links. Its law is proportional to \(\exp(\beta\operatorname{Re}(U_l B_l))\) in quaternion notation. For nonzero \(B_l\) align \(q=U_lB_l/|B_l|\), giving \(t=\beta|B_l|\). Zero gives Haar. Right axes are conjugated by the alignment, preserving the uniform mixture. Integrating the conditional inequality gives the averaged comparison for arbitrary \(F\). A gauge rotation at the terminal vertex permutes the original right axes transitively by conjugation. It preserves the Wilson measure, carries the conditional projections to one another and fixes invariant \(F\). Thus the integrated loss is constant in the deterministic axis. This proves the corollary, also summable over links. With **frozen** aligned exterior \(t=6\beta\), the two-axis test instead tends to zero. Nearby exteriors have positive probability for each finite \(\beta\). The test is not a gauge-invariant scalar on the full lattice.
- **ARGUED · Yang–Mills mass gap (2026-12-26), open.** First test any proposed next inequality on long-wavelength gauge-invariant modes and under time rescaling. Slowing an auxiliary chain leaves the conditional laws unchanged. A comparison to physical propagation with cutoff-uniform constants and suppression of all unwanted channels is still needed. The local inequality alone does not discriminate against weak abelian dynamics.
