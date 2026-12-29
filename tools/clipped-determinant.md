---
name: Localizing a determinant after changing the background law
does: Replace fixed real powers of a random Gaussian determinant by a common short polynomial inside two separate partition integrals.
use_when: A covariant Laplacian has a block lower-tail estimate stable under bounded one-link reweightings.
kind: multiscale
field: Random operators and lattice gauge theory
status: conditional
checked: Codex derived the transfer by hand. Lean 4.37.1 checked scalar inequalities for the derivative, low-mode count and normalization steps only.
source: https://hexagonmath.org/2612.07532v1 §2 Theorem 2.1 and https://hexagonmath.org/2612.07530v1 §§3 and 5 motivate the block input in plaquette-pinning.md. The determinant transfer is a reader extension, absent from both papers.
found: 2026-12-27
---

## Statement

**CHECKED · Reader extension.** Use normalized Haar SU(2) Wilson probability μ on a periodic four-dimensional cube of side D with weight exp((β/2)Σ_p Tr U_p), one term per square, 0≤β≤c₀ log D. For L=D or 2D repeat this field with period D. Let A_L be the real adjoint Laplacian with energy Σ_edges ‖u_x−Ad(U_{xy})u_y‖², n_L=3L⁴, and
\[
 F_L=\log G_L=\tfrac12(n_L\log(2\pi)-\operatorname{tr}\log A_L).
\]
For any fixed real α,η weight μ by exp(αF_D+ηF_{2D}). For sufficiently large D the normalization is finite and positive. Denote this probability by ν. For any fixed q,N>0,
\[
 E_\nu(\exp(q|16F_D-F_{2D}|)-1)=O(D^{-N}). \tag{1}
\]
Thus even the ratio of the two **same-background** integrals \(E_\mu G_{2D}^q / E_\mu G_D^{16q}\) differs from one by \(O(D^{-N})\).

**CHECKED · Separate background integrations.** Now on each side L sample U from that box's own Wilson probability μ_L at the common β. Given a fixed real a and N>0 there is one explicit polynomial p, of degree \(O_{a,N,c_0}((\log D)^{3/2})\), such that for **each** L=D,2D
\[
 \left|\log E_{\mu_L} e^{aF_L}
 -\log E_{\mu_L} e^{a(n_L\log(2\pi)-\operatorname{tr}p(A_L))/2}\right|
 =O(D^{-N}). \tag{2}
\]
Here A_L uses the actual L-box field. The two normalized measures also differ by \(O(D^{-N})\) in total variation. Multiplying by the original Wilson normalizer preserves the log error. The coefficients may depend on D. The new interaction is a sum of closed walks of length at most deg p, identical locally in both boxes.

## Why it works

**CHECKED · Input.** Write λ for the infimum of the spectral floors on all repeats of the base. By [block pinning](plaquette-pinning.md), for \(1\le\ell\le D/2,\ t\ge1\),
\[
 \Pr\{\lambda<1/(B_\ell t)\}\le D^4 2^{-\ell^4/2}t^{-\ell^4/4},
 \qquad B_\ell=1024K'+9\ell^2.
\]
The proof uses only a bound K′ for the projected single-link density on a sphere relative to uniform, conditional on all other links. If changing one link changes the extra log weight by at most H uniformly, the conditional density increases by at most exp H, so take K′=exp(H)(1+6β). In the separate case replace the base D in the probability and box sizes by L.

**CHECKED · Uniform change of one link.** Put Q=I−A_L/16. Its spectrum is in [0,1]. A diagonal block of Qⁿ is bounded in norm by the return probability of the half-lazy scalar walk by expansion in paths. For n≥1 that probability is at most \(C(n^{-2}+L^{-4})\), C=80. The multiplier at centred frequency k is \((1/2+\sum_i\cos(2\pi k_i/L)/8)^n\le e^{-n|k|^2/L^2}\). The sum divided by L⁴ is at most \((1/L+\sqrt{\pi/n})^4\) by integral comparison.

Expand the resolvent geometrically in Q. Each diagonal block of \((A_L+hI)^{-1}\) is bounded in norm by the scalar diagonal. For \(hL^4\ge1\) and L≥2 that is at most
\[
 \frac1{hL^4}+\frac1{16L^2}\sum_{j=1}^{\lfloor L/2\rfloor}\frac{80j^3}{j^2}
 \le 9/4 .
\]
Indeed the scalar Laplacian eigenvalue is \(4\sum_i\sin^2(\pi k_i/L)\ge16|k|^2/L^2\), and \(\|k\|_\infty=j\) counts at most \((2j+1)^4-(2j-1)^4=64j^3+16j\) frequencies.

Let f be nondecreasing, absolutely continuous on [0,16], with \(0\le f'(x)\le4/(x+h)\) almost everywhere, \(hL^4\ge1\). Extend it constantly beyond 16. Changing one base link gives \(A'\preceq A+2P\), where P sums the endpoint projections over its at most 16 copies. Indeed each new edge energy is at most twice the sum of the two endpoint masses. Compare the ordered eigenvalues first and then integrate the scalar derivative bound. In either direction, with A the starting matrix,
\[
 \operatorname{tr} f(A')-\operatorname{tr} f(A)
 \le4\log\frac{\det(A+2P+hI)}{\det(A+hI)}
 \le8\operatorname{tr}P(A+hI)^{-1}=O(1).
\]
The last inequality follows by conjugating by \((A+hI)^{-1/2}\) and applying log(1+x)≤x. No operator monotonicity of f is needed. Each copy uses six scalar endpoint coordinates. Including the factor 1/2, the change in the modified F is at most 54 per copy. Take \(H=54(|\alpha|+16|\eta|)\) for the paired tilt or \(54|a|\) for (2).

**CHECKED · Remove a low spectral cutoff.** First replace log x in the tilted law by \(f_\delta(x)=\log\max(x,\delta)\), \(\delta=1/(4D^2)\). This satisfies the derivative test with h=δ. Call the law ν₀. On either box at most 52C eigenvalues are below δ, since tr Q^{D²}≤51C while each such mode contributes at least 63/64 by Bernoulli's inequality. The original weight divided by the clipped one equals one for λ≥δ. Else it and its inverse are bounded by \(T^w\), \(T=\max(1,\delta/\lambda)\), with w a fixed constant depending only on α,η and C.

Take ℓ=floor(D/2) in the block estimate. Eventually \(1024K'\le D^2\) so \(B_\ell\le4D^2\). Under ν₀,
\[
 \Pr(T>t)\le p_D t^{-\ell^4/4},\quad t\ge1,\qquad
 p_D=D^4 2^{-\ell^4/2}.
\]
Thus \(E_{\nu_0}[T^v\,1_{T>1}]\le p_D(1+v/(\ell^4/4-v))\) for each fixed v>0 and large D. This proves integrability and an O(p_D) total variation error on restoring the tilt. For an independent L-box use ℓ=floor(D/2) again and replace the prefactor D⁴ by L⁴. In particular no uniform conditional bound on the **unclipped** determinant is assumed.

For (1), the logarithmic paired bound in [block pinning](plaquette-pinning.md) gives \(|16F_D-F_{2D}|\le C_1(1+\log T)\) since \(1/(\lambda D^2)\le4T\). The event T>1 is controlled by the last integral with v=w+qC₁. On T=1 use the same block estimate with ℓ=ceil(((2N+20) log₂D)^{1/4}). Failure at t=1 costs \(O(D^{-N-6})\). Otherwise \(\lambda\ge1/B_\ell\) with \(B_\ell=O(\log D)\), and cancellation of short Chebyshev traces gives a bound \(384D^3\sqrt{B_\ell}\exp(-D/(2\sqrt{B_\ell}))\). These prove (1). Take α=16q, η=0 for the ratio.

**CHECKED · Short polynomial.** Use the same logarithmic ℓ. Take \(C_*=1024e^{54|a|}(1+6c_0)+36\sqrt{4N+40}\), \(s=1/(C_*\log D)\). Then \(0<s\le1\) and \(s\le1/B_\ell\) for both clipped and polynomial weights when log D≥1, using \(\lceil x\rceil\le2x\) for x≥1. The one-link bound above is independent of the degree and s once the derivative test holds. Define
\[
 r=\frac{4-\sqrt s}{4+\sqrt s},\quad z(x)=\frac{16+s-2x}{16-s},\quad
 m=\left\lceil 2(N+12)s^{-1/2}\log D\right\rceil,\quad
 p(x)=2\log((4+\sqrt s)/2)-2\sum_{j=1}^m r^j T_j(z(x))/j ,
\]
where T_j is the Chebyshev polynomial of the first kind. Factoring x as \(((4+\sqrt s)/2)^2(1-2rz+r^2)\) gives the infinite series for log x. On [s,16], \(r^m\le D^{-N-12}\). Value error is at most \(2\sum_{j>m}r^j/j\) and derivative error at most \(4\sum_{j>m} j r^j/(16-s)\) by \(|T'_j|\le j^2\). Both are \(O(D^{-N-10})\), hence eventually \(0\le p'\le2/x\) there.

For 0<x<s write z=cosh u with \(0<u<\log(1/r)\). Each derivative term is nonnegative and the series still differentiates locally, so \(p'\le1/x\). Also \(T'_j(\cosh u)=j\sinh(ju)/\sinh u\le j^2 e^{(j-1)u}\), giving \(p'\le4\sum_{j\le m}j/(16-s)\le m^2\), including x=0 by continuity. On [s,16] one has \(m^{-2}\le s\). Together these imply the derivative test with \(h=m^{-2}\) and \(hL^4\ge1\) for large D.

Under either normalized law in (2) the common good set λ≥s has mass at least \(1-O(D^{-N-6})\) by block pinning, with unclipping as above. There the log weights differ by at most \(O(L^4 D^{-N-10})\). Integrate the pointwise comparison on this set and divide by its mass in each law to get (2). The same comparison of normalized densities there, plus both exceptional masses, gives the total variation assertion.

## Limits

**CHECKED** [Lean](../work/Tilt.lean) and [axioms](../work/tilt.log) cover the scalar implications for a derivative bound, number of low modes, restricted masses and reweighting. The spectral, conditional probability and asymptotic steps are hand proofs. I have no kernel proof of (1) or (2). The powers and fibre dimension stay fixed. The argument needs diagonal summability before the diffusive time and a tail valid for all t≥1. A high-probability bound at t=1 alone cannot control a singular weight. The asymptotic constants give no practical crossover scale.

## Tried on

- Yang–Mills (2026-12-27) — CHECKED, the tilt test succeeds for these adjoint Gaussian powers, including separate integrations in (2). ARGUED, in an actual reduction first test whether ghosts and constraints preserve the positive covariant form and the uniform one-link comparison. A genuine common zero mode or an indefinite Hessian breaks the proof. The remaining short-loop action can have its own extensive free energy and long correlations. Locality alone gives no bound of 1/100 for its box defect. This leaves the Wilson estimate open.
