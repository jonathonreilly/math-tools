---
name: Affine covariance from a dyadic transfer operator
does: Turn the growth rate of a positive two-branch average into an exact weighted law under every translation and dilation.
use_when: Dyadic iteration fills a grid and the two endpoint terms grow more slowly than its normalized mass.
kind: multiscale
field: Geometric function theory
status: proved
checked: CHECKED by Codex, grid telescoping, resolvent normalization and both period averages
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Brennans-conjecture-and-sharp-inverse-square-integral-means-September-24-2026/paper.pdf §§2–3 · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-strict-inverse-first-power-bound-for-univalent-functions-September-24-2026/paper.pdf §§2–3
found: 2026-12-26
---

## Statement

**PROVED** in the two inverse-derivative models. **CHECKED** the following operator formulation of the same argument. On nonempty compact metric \(K\) let \(A_{x,y}\), \(x\in\mathbb R,y>0\), be positive operators on \(C(K)\), strongly continuous in the parameters, with \(A_{0,1}=I\) and
\[
 A_{x,y}A_{s,t}=A_{x+ys,yt}.
\]
Set \(L=(A_{-1/2,1/2}+A_{1/2,1/2})/2\), \(\rho=\lim\|L^n\|^{1/n}>0\), \(b=\log_2\rho\). For \(v=2^{-n}\) assume
\[
 v\rho^{-n}(\|A_{1+v,v}\|+\|A_{-1+v,v}\|)\to0.
\]
There exists a Borel probability \(P\) with \(PA_{x,y}=y^{-b}P\). For \(A\) given by continuous weighted composition, the identity extends to nonnegative Borel tests by equality of finite measures.

## Why it works

**CHECKED** For \(t>\rho\) take \(R=\sum t^{-n}L^n\), \(M=\|R1\|\). From \(LR1=t(R1-1)\le t(1-1/M)R1\), iteration gives \(M\ge t/(t-\rho)\). At a maximizer \(u\), \(\delta_u R/M\) is a probability with eigenmeasure defect of norm \(t/M\) at \(t\). Pass to a weak limit \(\mu L=\rho\mu\).

Now \(L^n=v\sum_{j<2^n} A_{-1+(2j+1)v,v}\) with \(j\) starting at zero. Right multiplication by \(A_{2,1}\) shifts one cell. The endpoint hypothesis gives \(\mu A_{2,1}=\mu\). Average \(\mu A_{x,1}\) over \([0,2]\) to get \(\nu\). It is translation invariant on the right. In \(\mu L A_{x,1}\) the two half intervals combine to a period, so \(\nu A_{0,1/2}=\rho\nu\). Normalize \(\int_1^2 h^b\nu A_{0,h}\,dh/h\) to get \(P\). The integrand before \(dh/h\) is multiplicatively periodic and horizontal invariance survives since \(A_{0,h} A_{x,1}=A_{hx,1}A_{0,h}\). Positivity and invertibility give positive mass.

## Limits

**PROVED** For normalized injective holomorphic \(F\) on the upper half-plane, \(F(i)=0,F'(i)=1\), use compact-open topology, \(z=x+iy\), weight \(|F'(z)|^{-p}\) and rebase to \((F(x+yw)-F(z))/(yF'(z))\). CITED distortion gives the strip cost \(O(v^{-p})\). Thus \(b>p-1\) suffices. The \(p=2,b=1\) boundary is lost, whereas \(p=1,b=1/4\) is accessible. No spectral gap for \(L\) is needed. An approximate semigroup needs a new defect estimate.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) · An extremizing sequence of block laws would need compact normalized states and exact rebasings. Test two consecutive blockings against the direct one including the normalization of both tori. If the discarded boundary operators change that composition, the lemma cannot apply. Untested. Only dyadic data do not supply the continuous action.
- **ARGUED** Universal integral-means spectrum (2026-12-26) · For other negative powers the endpoint cost above is the first test before seeking a signed observable. Open here.
