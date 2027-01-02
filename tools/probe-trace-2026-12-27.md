---
name: Transfer purity from probes and a positive residual
does: Bound the doubled trace defect after subtracting the part of a positive transfer predicted by trial vectors.
use_when: A short-time trace bound is available and a trial space misses much of the leading vector.
kind: decay-and-gaps
field: Positive operators and lattice gauge theory
status: conditional
checked: Codex hand derivation, with the finite scalar implications and a separating example's constants checked by Lean 4.37.1 in work/Probe.lean and work/Reject.lean.
source: Library probe-trace.md (2026-12-22, observation idea from https://github.com/openai/math/blob/25d68c071b/preprints/Stable-Self-Similar-Blowup-for-a-Supercritical-Defocusing-Schrodinger-Equation-on-the-Torus-September-24-2026/paper.pdf §5.4), https://hexagonmath.org/2612.09439v2 §7 and https://hexagonmath.org/2612.09422v1 §13 for localization and projection ideas only. The positive fit and trace test are derived here.
found: 2026-12-29
---

## Statement

**CHECKED · Conditional extension.** Let F be a nonzero positive self-adjoint trace-class operator on a separable Hilbert space. Write \(\lambda_1\ge\lambda_2\ge\cdots\) for its eigenvalues with multiplicities, appending zeros. Choose a finite-rank orthogonal projection P, \(Q=I-P\), and assume \(A=PFP|_{P\mathcal H}>0\) on a nonempty range. Delete null directions first. Suppose
\[
 \frac{\mathrm{Tr} F}{\sqrt{\mathrm{Tr}F^2}}\le U,\qquad U\ge1 .
\]
This is a **shorter-time** input. The target involves \(F^2,F^4\).

Form the positive approximation and its residual
\[
 R=FP A^{-1} PF,\qquad H=F-R.
\]
Only the small matrix \(G=A^{-1/2}PF^2P A^{-1/2}\) is needed for the positive eigenvalues \(\mu_i\) of R, sorted in decreasing order. Put \(a=\mu_1\), \(y_i=\mu_i/a\), padding with zeros. Choose \(0\le q\le1\) with \(\|H\|\le qa\). For h≥0 suppose
\[
 v+q\big(U\sqrt{1+h}-1\big)\le h,\qquad
 v=\sum_{i\ge2} y_i(y_i+q).
\]
Then
\[
 r=\frac{\mathrm{Tr}F^2}{\lambda_1^2}-1\le h,\qquad
 \log\frac{(\mathrm{Tr}F^2)^2}{\mathrm{Tr}F^4}\le2\log(1+h)\le2h .
\]
With one probe v=0 even if the probe is far from the leading eigenvector.

**CHECKED · Original option retained.** Put \(b=\|PF^2P\|^{1/2}>0\), \(V=\mathrm{Tr}(PF^2P)/b^2-1\) and \(q_0=\|QFQ\|/b\). The test \(V+q_0 U\sqrt{1+h}\le h\) gives the same log conclusion, even \(\mathrm{Tr}F^2/b^2-1\le h\). It needs no inversion. Either test is sufficient. Multiple probes can increase the fitted tail v, so keep both options. For a redundant column list L, use \(L(L^*L)^{\dagger/2}\) restricted to the support of its Gram matrix as the isometry onto the probe space. Here the exponent means the positive square root of the pseudoinverse.

## Why it works

**CHECKED.** Factor \(R=WW^*\) for \(W=FP A^{-1/2}\), so \(G=W^*W\). Completing the square in the trial space gives
\[
 \langle z,H z\rangle=\inf_{p\in P\mathcal H}\langle z+p,F(z+p)\rangle .
\]
Thus \(H\ge0,\ HP=0,\ H\le QFQ\). Also \(RP=FP\), hence \(b\le a\le\lambda_1\). A local upper bound on H can use **any** linear choice of the correction p on that local space. There is no need to evaluate a global leading eigenvector.

By the min–max principle \(F\le R+qaI\) implies \(\lambda_i\le\mu_i+qa\). For \(x_i=\lambda_i/\lambda_1\) this gives \(x_i\le y_i+q\), hence
\[
 x_i^2\le qx_i+y_i(y_i+q).
\]
Sum over \(i\ge2\) using nonnegative limits and \(\sum_{i\ge2}x_i\le U\sqrt{1+r}-1\). Then \(r\le v+qU\sqrt{1+r}-q\). Put \(X=\sqrt{1+r},\,Y=\sqrt{1+h}\). The proposed test gives \(qU\le Y\) since \(q\le1,\ v\ge0\). If X>Y, subtracting the two bounds gives \(X+Y\le qU\), impossible. Finally \(\mathrm{Tr}F^4\ge\lambda_1^4\).

For the original test use \(\mathrm{Tr}F^2-\mathrm{Tr}(PF^2P)=\|QF\|_{\rm HS}^2\le\|QFQ\|\mathrm{Tr}F\) by factoring \(QF=(QF^{1/2})F^{1/2}\). Apply the same comparison with no subtraction and d equal to \(q_0 U\) in the Lean lemma absorb.

**CHECKED · A local way to bound H.** Split \(Q\mathcal H\) into orthogonal integer grades with projections \(E_n\), set \(U_\theta=\sum_n e^{in\theta}E_n\), and let \(H_\theta=U_\theta H U_\theta^*\) on that complement. Suppose
\[
 \|2H-H_\theta-H_{-\theta}\|\le 2K(1-\cos\theta)
\]
for all θ. If every compression to \(2m-1\) consecutive grades has norm ≤d for one integer m≥1, then
\[
 \|H\|\le d+\frac{3K}{2m^2+1}.
\]
This strengthens the accuracy of hard windows under an extra regularity assumption. For example one can take \(K=\sum_j j^2 B_j\) if \(\|E_{n+j}HE_n\|\le B_j\) and these weighted bounds are summable. A fixed diagonal is an orthogonal block shift. Use \(1-\cos(j\theta)\le j^2(1-\cos\theta)\).

To prove the estimate put \(w_l=(m-|l|)_+\), \(W_j=\sum_n w_{n-j}E_n\), \(D=\sum w_l^2=m(2m^2+1)/3\). Then \(\sum W_j^2=DI\). The quadratic form \(\sum W_j H W_j\) is the integral of \(H_\theta\) against \(|\sum_l w_l e^{il\theta}|^2 d\theta/(2\pi)\). Expand the Fourier sum first on finitely many grades, then use density. This even weight has mass D and its integral against \(1-\cos\theta\) is \(\frac12\sum_l(w_{l+1}-w_l)^2=m\). The local bound gives dD, the error costs Km, and division by D yields the claim.

**CHECKED · Getting a shorter-time bound from one box.** Assume that at fixed coupling the partition function for each rectangular torus is the trace of the corresponding power of a positive transfer, unchanged when just that time extent varies. Assume the relevant powers are trace class. Write \(Z_j\) for j sides \(2D\) and \(4-j\) sides D. For even \(D\ge6\), take \(F_j=T_j^{D/2}\) on the axis doubled next. Then \(Z_j=\mathrm{Tr}F_j^2,\ Z_{j+1}=\mathrm{Tr}F_j^4\). Set
\[
 \delta_j=2\log Z_j-\log Z_{j+1},\qquad
 \Phi(D)=16\log Z_0-\log Z_4=\sum_{j=0}^3 2^{3-j}\delta_j .
\]
If \(\Phi(D/2)\le S\), the j-th test can use \(U_j=\exp(3^j S/2)\).

Indeed let \(Z_*\) be the partition function of the half cube and \(d_j=2^{4+j}\log Z_*-\log Z_j\). Reach shape j from that cube by doublings, ending on the axis chosen next, from \(D/2\) to D. Every doubling has nonnegative defect because a sum of squares is bounded by the square of the sum for nonnegative eigenvalues. The last cost \(t_j=\log((\mathrm{Tr}F_j)^2/\mathrm{Tr}F_j^2)\) is at most the accumulated cost \(d_j\). Hölder gives \((\mathrm{Tr}F_j^2)^3\le(\mathrm{Tr}F_j)^2\mathrm{Tr}F_j^4\), hence \(\delta_j\le t_j\). Therefore \(d_{j+1}=2d_j+\delta_j\le3d_j\) and \(d_0\le S\). This exponential allowance can be very expensive. Direct bounds on the four \(t_j\) may be much better.

For either test a cutoff-independent list size suffices if along one common sequence the U's are bounded, the limsup over cutoffs of the residual ratio tends to zero as the list size grows, and the iterated upper limit of the corresponding visible term (v or V) is strictly below h. These conditions are sufficient only. Choose the list size to retain strict slack before choosing the late cutoffs.

## Limits

**CHECKED.** A uniform operator bound on H does not count multiplicities by itself. With \(F=\mathrm{diag}(1,N^{-1/2},\ldots,N^{-1/2})\) and N small entries, the first coordinate probe gives \(q=N^{-1/2}\) but \(r=1\) and U must grow. The short-time bound is essential. A near-singular A can make estimation of G unstable. A grade choice following the unknown spectral projections gives no new way to estimate the inputs.

**CHECKED · Same-probe separation.** For N≥1000 let \(t=1/1000\), \(z=e_1+e_2+N^{-1}\sum_{i=3}^{N+2} e_i\), and
\[
 F=zz^*+\mathrm{diag}(0,t,N^{-1}B_N),\quad
 B_N=(2I+S+S^*)/4 ,
\]
where S is the unilateral shift on N coordinates with the last image zero. Then \(0\le B_N\le I\) by Cauchy–Schwarz. Use only \(e_1\). The fit is \(zz^*\), \(a=2+1/N\), and \(\mathrm{Tr}F\le2.502,\ \mathrm{Tr}F^2\ge4\), so \(U=\sqrt2\) suffices. In coordinate order the residual has all three-grade compressions ≤t and \(K\le1/(2N)\). With m=2 this gives \(q=7/12000\) as an upper allowance. At \(h=1/3000\) the new test passes even using \(\sqrt2\le3/2\) and \(\sqrt{1+h}\le1.001\). The original one fails since \(\|QFQ\|\ge1,\ b=\sqrt a\le2\). This separates tests with the same data. It says nothing about a better choice of original probes.

**CHECKED · Independent check of the conclusion on this family.** Rayleigh's bound on z gives \(\lambda_1\ge a+z^*Hz/a\). Upon squaring, the mixed term cancels the same term in \(\mathrm{Tr}F^2=a^2+2z^*Hz+\mathrm{Tr}H^2\). Directly,
\[
 r\le \mathrm{Tr}H^2/a^2\le(t^2+1/N)/4<1/3000 .
\]
This check uses the explicit full residual trace, with no localization argument.

**CHECKED · A rejection test for the pressure itself.** On the first axis put \(x_i=(\lambda_i/\lambda_1)^2,\ r=\sum_{i\ge2}x_i,\ z=\sum_{i\ge2}x_i^2\). If \(r\ge1/1500\), then the desired \(\Phi(D)\le1/100\) is impossible at this D, regardless of the probe list.
\[
 \delta_0\ge 1-e^{-\delta_0}
 =\frac{2r+r^2-z}{(1+r)^2}>\frac1{800}.
\]
Indeed for \(r\le1\) use \(z\le r^2\) and \((1+r)^2\le1+3r\le1503r\). For \(r\ge1\) use \(z\le r\), giving at least \(r/(1+r)\). Nonnegative contributions on the other axes give \(\Phi(D)\ge8\delta_0\). A lower bound from even one excited direction suffices. For example, if \(\tau_1,\tau_2\) are the two leading eigenvalues of the one-step transfer with \(\tau_2>0\), one needs \(D\log(\tau_1/\tau_2)>\log 1500\). A min–max lower bound for \(\tau_2\) needs a compatible upper bound for \(\tau_1\) to test this.

As a comparison, a free dispersion branch with energy \(2\pi/D\) above the vacuum has ratio \(x_2\ge e^{-2\pi}>1/1500\). Use \(\pi<13/4\) from the alternating expansions of \(\arctan(1/2)+\arctan(1/3)=\pi/4\) through the fifth powers, \(e<11/4\) from its Taylor series and \(11^{13}<1500^2 4^{13}\). This is a specified comparison spectrum. No such level is asserted for an interacting lattice model. The rejection and the sufficient test leave an interval of undecided values.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED · Open, worth testing. On each of four successive axis doublings at one coupling and even D≥6, take \(F=T^{D/2}\) for the transfer with the other three sides held fixed. The budget \(h=1/3000\) gives \(2h(8+4+2+1)=1/100\). With only centre-neutral probes, a unit vector in an orthogonal conserved flux sector of Rayleigh quotient above qa rejects the residual bound immediately. Check also the neutral complement and all multiplicities. The short-time trace, local window estimates and regularity cost must be controlled together at fixed physical size. No Wilson or weak U(1) estimates have been established.
- Operator approximation (2026-12-29) — CHECKED · Worked on the positive matrix family above. The off-diagonal rank-one contribution disappears before any absolute-value estimate.
