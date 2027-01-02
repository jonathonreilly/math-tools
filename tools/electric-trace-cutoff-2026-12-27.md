---
name: An extensive degree cutoff with exponential Wilson trace control
does: Compress every time step at total degree proportional to spatial volume times square-root coupling, retaining an explicit relative trace error.
use_when: A transfer proof must keep multiplicities while limiting the total degree of its observations.
kind: comparison
field: Lattice gauge theory and harmonic analysis
status: claimed
checked: CHECKED by Codex · derived simultaneous rotations and the spatial half-weight bound by hand, with an independent gradient check below
source: https://hexagonmath.org/2612.09611v1 · Motivation only, Worldline Cycles, spectral counting by short observations. Extends the library’s electric-trace-cutoff of 2026-12-26, originally motivated by https://hexagonmath.org/2612.08251v1 §7. No Wilson result is attributed to either source
found: 2026-12-29
---

## Statement

CHECKED here by hand. Use the SU(2) Wilson action with normalized Haar, weight \(\exp[-\beta(1-\mathrm{Re\,tr}(g)/2)]\), \(\beta\ge0\), three periodic spatial sides at least three, \(W\) spatial sites, \(E=3W\) links and \(n\ge3\) periodic time steps. Let \(M\) be multiplication by the square root of the spatial weight. Let \(K\) be the product of temporal single-link convolutions followed by gauge projection. Take either \(T=MKM\) or \(T=K^{1/2}M^2 K^{1/2}\) on spatial Haar space. Both are positive trace class and give the same \(Z_n=\operatorname{Tr}T^n\). See [the transfer integral](activation-curvature.md).

Label each link by its Peter–Weyl integer \(\ell\ge0\) (twice spin). Let \(P_m\) retain \(\sum_e\ell_e\le m\), \(m\) a nonnegative integer. This is the space of total polynomial degree at most \(m\) in quaternion coordinates. Intersect with gauge invariants if working there. For every \(s>0\),
\[
 0\le1-\frac{\operatorname{Tr}[(P_m T P_m)^n]}{Z_n}
 \le n\exp\!\left\{E\,[\log4+\beta b_T(s)]-\tfrac12 s(m+1)\right\},
\]
where \(b_T(s)=\cosh s-1+(\cosh(4s)-1)/2\) for \(MKM\), and \(b_T(s)=\cosh s-1\) for the other split. In particular for \(\beta\ge1\), \(m=\lceil48 W\sqrt\beta\rceil\) the relative loss is at most \(n e^{-2W}\). The rank is at most \(\sum_{\sum\ell_e\le m}\prod_e(\ell_e+1)^2\).

CHECKED, earlier library bound retained. With the second split and the rectangular cutoff \(\ell_e<N\) on every link, \(N\ge1\), the relative loss is at most
\(E n (N+1)e^{\beta(\cosh s-1)-sN}\) and rank at most \((\sum_{j=1}^{N}j^2)^E\).

## Why it works

**Read the entire label sum through one angle.** CITED standard SU(2) character orthogonality and tensor product rule. Products of at most \(m\) fundamental coordinates contain only labels of total degree at most \(m\), and every allowed matrix coefficient occurs by symmetric powers. The central average of left rotation by conjugates of \(\operatorname{diag}(e^{it},e^{-it})\) is scalar on each link label. Rotate all links at the same \(t\), with conjugators averaged independently. This \(R_t\) commutes with \(K\) and the gauge projection. For real \(t\),
\[
 \frac{\operatorname{Tr}(R_t T^n)}{Z_n}
 =\sum_{\boldsymbol\ell}p_{\boldsymbol\ell}
 \prod_e\frac{\sum_{j=0}^{\ell_e} e^{it(\ell_e-2j)}}{\ell_e+1},
 \qquad p_{\boldsymbol\ell}=\frac{\operatorname{Tr}(P_{\boldsymbol\ell}T^n)}{Z_n}.
\]
Here \(P_{\boldsymbol\ell}\) projects onto a joint label and the \(p\)'s are probabilities. At \(t=is\) each factor is at least \(e^{s\ell_e/2}/4\) by symmetry and the terms \(0\le j\le\lfloor\ell_e/4\rfloor\). The cyclic integral is entire periodic in \(t\) by compactness and analytic matrix exponentials. Shift its Fourier contours beyond any fixed strip to get absolute convergence there. On the real axis the coefficients are nonnegative mixtures, so regrouping them at \(is\) is justified by nonnegativity. No bounded complex translation operator on Haar space is assumed.

**Price the rotated faces.** In the second split commute the rotation past \(K^{1/2}\) and cycle the trace. Only one temporal layer changes. In \(MKM\), rotate one endpoint in the first transfer kernel. This changes \(E\) temporal faces and **one half** of the \(E\) spatial faces at that endpoint. For a changed half-trace \(f(t)\) with \(r\) rotation factors, the Taylor derivatives at zero are real and satisfy \(|f^{(j)}(0)|\le r^j\). Each derivative hits one of \(r\) unitary exponentials with generator norm one, and normalized traces are bounded by operator norm. Thus \(\mathrm{Re}(f(is)-f(0))\le\cosh(rs)-1\). Use \(r=1,4\) respectively. Bounding the modulus in the original positive integral gives at most \(\exp[E\beta b_T(s)]\) for the normalized trace. Comparing to the label multiplier bounds the probability of total degree above \(m\) by the stated exponential without \(n\).

For the older rectangular test rotate only one link in the second split. The single multiplier is \(\sinh((\ell+1)s)/((\ell+1)\sinh s)\), increasing with \(\ell\), at least \(e^{sN}/(N+1)\) at \(N\). Sum the tail over links.

**Truncate all steps.** For either projection \(P\) put \(B=T^{1/2}PT^{1/2}\le T\). Its nonzero spectrum agrees with \(PTP\), so min–max gives the upper trace bound. For eigenpairs \(Tu_i=\lambda_i u_i\), write \(q_i=\|Pu_i\|^2\). Jensen in the spectral measure of \(B\) gives
\[
 \operatorname{Tr}B^n\ge\sum_i\lambda_i^n q_i^n
 \ge Z_n-n\operatorname{Tr}((I-P)T^n).
\]
No commuting projection hypothesis is used in this step.

For the numerical bound use \(s=1/(2\sqrt\beta)\), \(\log4<3/2\), and \(\cosh x-1\le3x^2/4\) for \(0\le x\le2\). The last inequality follows by the positive series and \(\cosh2<4\) (from degree four on the ratio is at most \(2/15\)). Thus \(\beta b_T(s)\le27/16\), and \(3(3/2+27/16)-12=-39/16<-2\).

**Independent order check for \(MKM\).** Use the product round metric on the spatial links. For \(T^n\) integrate the mixed endpoint gradient of its kernel on the diagonal. This equals \(\sum_i\lambda_i^n\|\nabla u_i\|^2\) for positive eigenvalues, by factoring \(T T^{n-2}T\), differentiating the smooth outside kernels and applying Parseval. In the path integral the endpoint derivatives hit disjoint terms of the action before gluing. At identification let their vectors be \(a,b\), so \(a+b\) is the gradient of the full unscaled action \(S\) at one slice. The mixed factor is \(\beta^2 a\cdot b\le\beta^2|a+b|^2/4\). Integration by parts bounds the sum divided by \(Z_n\) by \((\beta/4)E_\beta\Delta_{\rm slice}S\le54\beta W/4\), since each of \(3W\) links hits six terms with Laplacian at most three. Here the Laplacian has nonpositive spectrum. The label-\(\ell\) spherical Laplacian eigenvalue in absolute value is \(\ell(\ell+2)\), by the polar Laplacian on homogeneous harmonic polynomials in four variables. Equivalently the Euclidean Laplacian lowers degree by two, so the same eigenvalue holds on the orthogonal degree increment. Outside \(P_m\) the sum is at least \((m+1)^2/(3W)\). This proves the weaker, single-projection bound
\[
 \operatorname{Tr}((I-P_m)T^n)/Z_n\le81\beta W^2/(2(m+1)^2).
\]
It gives the same degree order for the vacuum by \(n\to\infty\), independently of complex rotation.

## Limits

For \(MKM\), the [lower bound](wilson-probe-degree.md) shows that degree \(o(W\sqrt\beta)\) loses the vacuum and retains a vanishing fraction of the periodic trace when \(\beta\to\infty\) with \((\log\beta)/n\) bounded. The numerical constants are far apart. The size of the compressed matrix can still be exponential in the number of links, and individual matrix elements require integration. The estimate gives neither efficient simulation nor any decay of the retained excited trace. The earlier library entry used the rectangular projection alone. [Lean](../work/Cutoff.lean) checks the character count, rational power loss, constants, time factor and cleared purity implication. No formalization of the analytic estimates or claim of priority.

## Tried on

- Yang–Mills (2026-12-29) · CHECKED · For each rectangular step with \(n=D\ge3,\ W\ge D^3,\ \beta\ge1\), put \(S=P_m T P_m\) at the displayed degree. Require \(\operatorname{Tr}S^{2D}/(\operatorname{Tr}S^D)^2\ge1-1/2000\). Since \(D e^{-2W}\le1/20000\) (use \(W\ge27,\ D\le W,\ e>2\)), the true log ratio \(2\log Z_D-\log Z_{2D}\) on that same spatial box is at most \(1/1999+2/19999<1/1500\) by \(-\log(1-u)\le u/(1-u)\). All four shapes then suffice for the box target. Equivalently for the arithmetic check, the true ratio before taking logs is at most \(2000\cdot20000^2/(1999\cdot19999^2)\). Use \(\log x\le x-1\). A normalized excited trace of the compressed power at most \(1/4000\) suffices for the purity by retaining only the largest eigenvalue in the numerator. ARGUED · First try to violate the compressed purity with two trial modes and a top bound. Its uniform validity remains open. Complex rotations also control Abelian tails, so this cutoff alone cannot explain a mass gap.
- Yang–Mills, earlier calibration (2026-12-26) · CHECKED · At \(s=1,\ N=\lceil\beta+6\log D\rceil\), the rectangular loss on a cubic \(D^4\) torus is at most \(3(N+1)/D^2\) and on \((2D)^4\) at most 16 times that for the same cutoff. Both vanish for \(\beta=O(\log D)\). For respective relative bounds \(a,b<1\), the true defect minus the truncated defect lies between \(\log(1-b)\) and \(-16\log(1-a)\).
