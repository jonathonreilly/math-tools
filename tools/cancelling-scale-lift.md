---
name: Lifting scale differences to kernels with vanishing marginals
does: Realizes a one-dimensional dilation difference exactly as the spatial integral of a localized kernel cancelling along four prescribed directions.
use_when: Transference needs a local multilinear kernel but the given difference cancels only after averaging over space.
kind: construction
field: Multilinear harmonic analysis
status: proved
checked: Codex by hand, moment correction, derivative normalization and integer reconstruction without a unimodular pair
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Triple-ergodic-averages-with-distinct-integer-slopes-October-4-2026/triple-ergodic-distinct-slopes.pdf §§2–3, coefficient identities, scale difference and integer test and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Pointwise-convergence-of-triple-ergodic-averages-for-mixing-transformations-October-4-2026/pointwise-triple-ergodic-averages-mixing-transformations.pdf §§2–3, profile approximation and scale difference
found: 2026-12-22
---

## Statement

**PROVED.** Let \(b_0=0,b_1,b_2,b_3\) be distinct integers with \(\gcd(|b_1|,|b_2|,|b_3|)=1\). For real \(\varphi\in C_c^\infty(\mathbb R)\) of mass one with moments 1, 2, 3 zero and \(\|\varphi^{(n)}\|_\infty\le[G(n+2)]^{G(n+2)}\) for all \(n\ge0\) and some \(G\ge1\), set \(\varphi_a(t)=a^{-1}\varphi(t/a)\). There are a dyadic integer \(D\), a constant \(C\) and a real smooth compactly supported \(W\) depending only on the slopes and profile such that for \(a=2^k,\ r=Da\), midpoint \(m\) of an interval \(I\) of length \(r\), and \(w(x,t)=W((x-m)/r,t/r)\),
\[
 \int w(v-b_jt,t)\,dt=0\quad(\forall j,v),\qquad
 r^{-2}\int w(x,t)\,dx=\varphi_{2a}(t)-\varphi_a(t).
\]
All \(x+b_jt\) on the support stay in \(I\) at least \(r/8\) from the ends. Order \(n\) partial derivatives of \(w\) are bounded by \(r^{-n}[C(n+2)]^{C(n+2)}\). For \(1\le c\le2\) the profiles can approximate \(\mathbf1_{(0,c]}/c\) arbitrarily well in \(L^1\).

## Why it works

**PROVED.** Smooth the target at small scale with a mass-one Gevrey bump \(\rho\) on \([-1,1]\), for instance a normalized \(\exp[-1/(1-t^2)]\) inside. For smoothed moments \(m_j\) add a combination of \(R^{-1}\rho(t/R-z_i)\) at four distinct \(z_i\). Solve the linear system with entries \(\int(z_i+u)^j\rho(u)\,du\) for right side \((0,-m_1/R,-m_2/R^2,-m_3/R^3)\). This is a monic change of Vandermonde basis, hence the additional \(L^1\) cost is \(O(1/R)\).

**CHECKED.** If \(\psi=\varphi_2-\varphi\) has support in \([-B,B]\), then \(g(t)=\int_{-\infty}^t(t-v)^3\psi(v)\,dv/6\) vanishes on both exterior rays by the four moments. Take \(D>4B\max|b_j|\) dyadic and
\[
 W=\prod_{j=0}^3(\partial_\sigma-b_j\partial_z)
 [8\rho(8z)D^{-3}g(D\sigma)] .
\]
On each required line one factor is a total derivative. Only the four \(\sigma\) derivatives survive spatial integration, yielding \(D\psi(D\sigma)\). Also \(|z+b_j\sigma|<3/8\). The construction works for every \(a>0\).

**PROVED.** For discrete transfer choose integers \(e_j\) with \(\sum e_j=0,\sum e_j b_j=1\). Plant bounded sequence values on intervals of radius \(h<1/4\) about integers, where \(h(2+\max|b_j|\sum |e_j|)<1\). If \(x+b_jt\) hit centres \(p_j\), the step is \(n=\sum e_jp_j\), since each integer \(p_j-p_0-b_j n\) has absolute value below one. **CHECKED.** The common cell for errors \((\xi,\eta)\) has \(|\xi+b_j\eta|<h\). The extreme slopes imply the others by convexity, giving area \(4h^2/(\max b-\min b)\). Replacing the smooth difference on the cell by its centre value costs \(O(2^{-2k})\) per step after area normalization, summable over \(O(2^k)\) steps per scale for \(k\ge0\).

## Limits

**CHECKED.** The approximation is signed and spreads out. Uniform derivative constants as the error shrinks are not asserted. The continuous construction does not need primitivity. Without primitivity the integer step can be fractional. For \((0,6,10,15)\) use \((-1,1,1,-1)\). No pair has unit determinant. This construction supplies admissible kernels only. I did not verify the full multilinear estimate.

## Tried on

- **ARGUED • Yang–Mills (2026-12-22, no direct use).** A signed dilation difference could remove bulk terms in a smoothed observable. The required positive trace comparison is lost if the signed tails cannot be controlled uniformly. Test on one excited exponential before using any positivity argument.
- **ARGUED • Multilinear Hilbert transform estimates at longer lengths (2026-12-22, open).** One derivative per direction and one additional moment per extra direction give a supply of test kernels. The uniform tree bound remains separate.
