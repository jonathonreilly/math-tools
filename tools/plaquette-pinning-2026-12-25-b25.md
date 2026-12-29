---
name: Controlling a covariant Laplacian under determinant weighting
does: Bounds the lower spectral tail on every repeated cover even after reweighting the Wilson sample by a fixed power of its adjoint Gaussian integral.
use_when: A candidate low mode can follow the entire connection and a local change of law is singular at nearly parallel sections.
kind: decay-and-gaps
field: Lattice gauge theory and random operators
status: conditional
checked: CHECKED by Codex by hand under the stated hypotheses, with scalar certificates in work/Pinning.lean. The analytic proof and the connection to a physical transfer are not formalized.
source: https://arxiv.org/pdf/2612.41451 §6 (6.6)–(6.8), PDF pp. 22–23 for the moving-kernel warning only. Reader extension of LIBRARY/tools/plaquette-pinning.md and paired-gaussian.md, with LANE/library/gap-crux2-astra62.md (2)–(4).
found: 2026-12-26
---

## Statement

CHECKED by hand. This is a reader result. The paper's alternating matrix shows why testing fixed color directions separately can miss a field-dependent kernel. The earlier library bound treats an untilted Wilson sample. The new step below compares changes of finitely many links in the presence of an inverse determinant, including arbitrarily small eigenvalues.

Sample positive links of a periodic four-dimensional box of integer side \(D\ge3\) with product Haar on SU(2) times \(\exp(\beta\sum_p \operatorname{ReTr}(U_p)/2)\), normalized, one term per geometric plaquette, \(\beta\ge0\). Write \(P\) for this law and \(K=1+6\beta\). On every multiple \(L\) of \(D\) repeat **the same** data periodically and let
\[
 \langle u,A_Lu\rangle=\sum_x\sum_{i=1}^4
 \|u_x-\operatorname{Ad}(U_{x,i})u_{x+e_i}\|^2,\qquad
 \lambda_L=\min\operatorname{spec} A_L .
\]
Here \(x\) ranges over all sites, the four positive directions are indexed by \(i\), and \(u_x\in\mathbb R^3\). Let \(G_L=(2\pi)^{3L^4/2}(\det A_L)^{-1/2}\), the Gaussian integral with precision \(A_L\). Use \(dP_q=G_D^q dP/E_P G_D^q\), \(q\ge0\), including \(P_0=P\).

Fix an integer \(m>h=3q/2\), \(2m\le D\), and put \(C_m=64m+8(m-1)^2\). Then the normalization is finite. For \(0<s\le C_m^{-1}\) let \(B_s=\{\exists L\in D\mathbb N_{>0}:\lambda_L<s\}\). Then
\[
 P(B_s)\le D^4(4K C_m s)^m, \tag{1}
\]
\[
 P_q(B_s)\le D^4(4K C_m s\,17^{3q})^m
 \left(1+\frac{72m}{D^4s}\right)^h
 \left(1+\frac1{1-2^{h-m}}\right). \tag{2}
\]
This improves the earlier cubic dependence on \(K\) inside the power in (1). It also gives a paired determinant estimate. Put \(\Phi=16\log G_D-\log G_{2D}\). For fixed \(q\ge0,\ p,N>0\) and \(\beta=O(\log D)\),
\[
 E_{P_q}\big[\exp(p|\Phi|)-1\big]=O_{p,q,N}(D^{-N}) . \tag{3}
\]
The implied constant can depend on the coupling bound. The explicit earlier budget \(E_P|\Phi|<1/200\) for \(D\ge2^{27}K^2\) holds as well. A general group version for the untilted estimate is given below.

## Why it works

**1. Detect an axis chosen after sampling.** CHECKED. At any site take the two positive squares in planes 12 and 34. Write their unit quaternions as scalar plus imaginary parts \(x,y\), respectively. For a unit \(v\), the sum of squared displacements under adjoint transport is \(4(|x\times v|^2+|y\times v|^2)\). Denote its minimum by \(b\). A single square always leaves an axis. For the pair, \(b/4\) is the smaller eigenvalue of the \(2\times2\) Gram matrix of \(x,y\), including zeros. If \(|x|\ge|y|\) and \(x\ne0\), determinant divided by trace gives \(b\ge2|y\times\widehat x|^2\). Thus \(b<a\) forces one of two tests with the reference axis fixed by the other loop. The zero cases have probability zero.

Condition on all but one link in the moving loop. Six staples, left and right multiplication and inversion give density proportional to \(\exp(H\cdot g)\) on the unit three-sphere with \(\kappa=|H|\le6\beta\). The map \(g\mapsto\operatorname{Ad}(g)v\) sends Haar to uniform sphere area with uniform circular fibres. The unnormalized mean on any fibre is at most
\(I_0(\kappa)=\int e^{\kappa\cos t}\,dt/(2\pi)\)
over a period, by projecting \(H\) onto the circle plane and using monotonicity from the even power series. The normalizer is \(\int_0^1 2r I_0(\kappa r)\,dr\) by polar coordinates in two perpendicular planes. Its last interval of length \(1/(2(1+\kappa))\) contributes at least \(e^{-1/2} I_0(\kappa)/(2(1+\kappa))\). Thus the projected density is at most \(4K\). A spherical cap of squared chord radius \(4z\) has area fraction at most \(z\). Each test costs \(4Ka/2\), including with the other axis fixed. Sum the two choices to get \(4Ka\).

**2. Convert detection to a spectral bound.** CHECKED. For each origin choose the \(m\) centers \(x+2je_1\), \(0\le j<m\). All chosen squares have disjoint edge sets even across the seam. For each of the \(2^m\) choices of reference loops keep one private link of each moving loop free. Conditional on the exterior of those \(m\) links the cap estimates multiply by successive integration. Each remaining test is independent of the link being integrated as a function, even if the link laws interact.

Unless all centers are bad for some origin, assign every origin to a center with \(b\ge a\). Use this assignment on every cover. Write \(E=\langle u,A_Lu\rangle\). For either fixed square shape, telescoping four transported increments and summing over bases bounds the sum of squared displacements by \(16E\). Each fixed step translates the base bijectively. At most \(m\) origins choose the same center. The summed squared path error from origins to chosen centers is at most \(4(m-1)^2 E\) by Cauchy–Schwarz, extending each nonnegative step sum to the maximum length. Hence for \(a\le1\)
\[
 a\|u\|^2\le64m E+8a(m-1)^2 E\le C_m E .
\]
With \(a=C_m s\) the union over the \(D^4\) origins proves (1). It implies almost sure positivity and \(E_P\lambda_D^{-h}<\infty\) for \(h<m\).

**3. Price a local change by only three singular modes.** CHECKED, new step. Write \(A=A_D(U)>0,\ \lambda=\lambda_D\). The diagonal block of \(e^{-tA}\) has norm at most the scalar return kernel
\[
 p_t=\left(D^{-1}\sum_{j=0}^{D-1}e^{-4t\sin^2(\pi j/D)}\right)^4 .
\]
Expand the exponential in nearest-neighbor walks. Each transported product is orthogonal. The same argument gives trace domination by \(3D^4 p_t\). The bound \(\sin(\pi j/D)\ge2j/D\) up to \(D/2\) and Gaussian integral comparison give
\(p_t\le(D^{-1}+\sqrt{\pi}/(4\sqrt t))^4\).
At \(t=D^2\), summing a geometric majorant instead gives
\(D^4p_{D^2}\le(1+2/(e^{16}-1))^4<101/100\).
Thus the spectral projector \(P_<\) below \(1/(8D^2)\) has rank at most three, since each such eigenvalue contributes at least \(7/8\) to that heat trace.

Split \(A^{-1}=R_>+R_<\) at this threshold. The low diagonal blocks have norm at most \(3/(D^4\lambda)\), since \(P_<\preceq e^{1/8} e^{-D^2 A}\). The high diagonal blocks have norm below 8. In the heat integral up to time 1 use 1, from 1 to \(D^2\) use \((3/2)^4t^{-2}\), then use \(p_{D^2}\exp(-(t-D^2)/(8D^2))\). The sum is bounded by \(1+81/16+16/D^2<8\).

Change any \(k\) links to get \(U'\). Write \(J\) for the restriction to their \(2k\) endpoints including repetitions. Each new edge form is bounded by twice the sum of the two squared endpoint norms, so \(A'\preceq A+2J^*J\). Determinant monotonicity and the rectangular determinant identity give
\[
 \frac{\det A'}{\det A}\le\det(I+2JA^{-1}J^*)
 \le17^{6k}\left(1+\frac{36k}{D^4\lambda}\right)^3 . \tag{4}
\]
Indeed the high factor costs at most \(17^{6k}\) by Hadamard's inequality. After factoring \(I+2JR_>J^*\) by congruence, the low update is positive of rank at most three and trace at most \(2(6k)3/(D^4\lambda)\), since the inverse square root used in the congruence is a contraction. This also proves finiteness of \(E_P G_D^q\) by taking \(k=4D^4\) and fixing any positive reference configuration \(U'\) in (4). A bound using the full matrix size as the exponent on \(1/\lambda\) would lose this argument.

**4. Restore conditioning on the original law.** CHECKED. On a band \(\lambda_D\ge u>0\), (4) bounds \(G_D(U)^q/G_D(U')^q\) by
\(17^{3qk}(1+36k/(D^4u))^h\)
for every replacement. On the fibre of the \(k=m\) private links integrate the denominator-side weight over an independent bare conditional draw \(U'\). Integrating \(U\) over the band intersected with a specified cap event now costs this ratio times the *bare* conditional cap probability times the full conditional weight. Averaging over exteriors and dividing by the normalization leaves exactly the same bound. No independence under the tilted law is required.

On \(B_s\cap\{\lambda_D\ge s\}\) use the original cap threshold \(C_m s\). On \(2^{-j-1}s\le\lambda_D<2^{-j}s,\ j\ge0\), use \(B_{2^{-j}s}\), since the small box itself is allowed. The cap probability gains \(2^{-jm}\), while the last factor of the ratio costs at most \(2^{jh}(1+72m/(D^4s))^h\). Sum the geometric series to obtain (2).

**5. Paired determinant.** CHECKED. Write \(\lambda=\lambda_{2D}\le\lambda_D\) by periodic extension. Both operators have norm at most 16 by the edge inequality. For \(Q_L=I-A_L/16\), the log expansion of the Gaussian integral gives
\[
 \Phi=\tfrac12\sum_{n\ge1}\big(16\operatorname{Tr}Q_D^n-\operatorname{Tr}Q_{2D}^n\big)/n .
\]
Every path of fewer than \(D\) steps cancels. Hence on \(\lambda\ge s=D^{-1/2}\), the absolute tail is at most \(48D^4\cdot16 e^{-Ds/16}/(Ds)\).

For small \(\lambda\) we need only
\[
 |\Phi|\le C+51\log_+(1/(D^2\lambda)). \tag{5}
\]
Here are details to keep the constant term independent of volume. The scalar walk for \(Q\) stays with probability \(1/2\) and takes each signed unit step with probability \(1/16\). In the trace difference only paths returning modulo \(D\) but not modulo \(2D\) survive. For \(D\le n\le D^2\) one half of such a walk has displacement at least \(D/2\) in some coordinate. Its probability is \(O(n^3/D^6)\) by the sixth moment (expand independent centered increments, each index appearing at least twice). The other half must hit a specified residue, at cost \(O(n^{-2})\) by Fourier inversion, nonnegative scalar eigenvalues and \(Q^j\preceq e^{-j A/16}\) for the scalar operator. The trace cost after division by \(n\) is \(O(D^4 n^{-1} n^{-2} n^3/D^6)=O(D^{-2})\). From \(D^2\) to \(128D^2\) both traces are bounded by a constant by heat domination. Afterwards
\(\operatorname{Tr}Q_L^n\le e^{-n\lambda/32}\operatorname{Tr}e^{-n A_L/32}\le 3(101/100)e^{-n\lambda/32}\).
Summing against \(1/n\), splitting at \(32/\lambda\) if necessary, proves (5).

For (3), take fixed \(m>h+51p\) sufficiently large. For \(y\le1\), (2) gives \(P_q(\lambda<ys)\le C_{m,q}D^4(Ks)^m y^{m-h}\). On the exceptional set use (5) to dominate the exponential by \(C_p(s/\lambda)^{51p}\). Integration yields \(O(D^4(Ks)^m)\), smaller than \(D^{-N}\) for \(m>2N+10\) sufficiently large. No independent samples at the two periods enter.

CHECKED explicit untilted budget. Use \(s=1/D,m=32\). By (1), \(P(\lambda<ys)\le 8^{32}D^{-12}y^{32}\) for \(0<y\le1\). On this set use the crude spectral estimate \(|\Phi|\le48D^4\log(16/\lambda)\). Its integral for \(\lambda<s\) costs at most \(48D^4 8^{32}D^{-12}(\log(16D)+1/32)\le48\cdot16\cdot 2^{15}D^{-4}\). On the good set use the Chebyshev expansion from LIBRARY/tools/paired-gaussian.md. For \(B=((16+s)I-2A)/(16-s)\) and \(z=(4-\sqrt s)/(4+\sqrt s)\), the nonconstant terms of \(\log A\) are \(-2z^j T_j(B)/j\) by factoring \(1-2z\cos\theta+z^2\) at \(B=\cos\theta\). Degrees below \(D\) cancel, giving \(96D^4 z^D/[D(1-z)]\). Since \(D^{1/4}\ge64\), \(\sqrt D/2\ge8\log D\) and \(z^D\le e^{-\sqrt D/2}\le D^{-8}\). Also \(1/[D(1-z)]\le4\). Together the two bounds give less than \(1/200\).

**6. Earlier general-group scope.** CHECKED. The untilted version of (3) also works on a fixed compact connected group with action \(\beta\operatorname{ReTr}R(g_p)/r\) in the exponent for a unitary representation of dimension \(r\), and a fixed orthogonal transport of dimension \(b\) with no invariant vector. One-link density is bounded by \(H=e(1+2K)^{2r^2}\). Indeed the normalized matrix image lies on a unit sphere. Packing gives that many balls without the factor \(e\), of radius \(1/K\) centered on the image, covering it. Their preimages have equal Haar measure. The log density oscillates by at most one from a maximizer in its ball. For any unit vector the Haar orbit contains a point at distance at least one since its mean vanishes. Connectedness gives all intermediate distances. Disjoint orbit balls at distances spaced by \(3d\) bound the probability of displacement below \(d\) by \(3d\).

Use \(l>b\) square loops in plane 23 based along a stem in direction 1 at offsets \(0,\ldots,l-1\), returning along the same stem, \(D\ge l\). For a net of radius \(\sqrt a/2\) with at most \((5/\sqrt a)^b\) points, failure of total squared displacement at threshold \(a\le1\) implies some net point moves at most \(2\sqrt a\) under each loop. Each loop has a private link, costing \(6H\sqrt a\). Summing telescoped loop estimates over origins as above gives
\(P(B_s)\le D^4 5^b(6H)^l(l(2l+2)^2s)^{(l-b)/2}\)
for \(l(2l+2)^2s\le1\). Use this in step 5 with \(51\) replaced by \(17b\), and choose \(l\) sufficiently large.

## Limits

CHECKED by hand throughout, except for the indicated algebra. [Lean 4.37.1](../work/Pinning.lean) checks the Gram identity, pivot, summed energy cost, scalar rank and heat budgets, band and normalization arithmetic and finite numerical comparisons. [Kernel log](../work/kernel.log). It does not check the spectral theorem, heat estimates, disintegration or Wilson bridge.

The adjoint of U(1) acts trivially and has constant zero modes. A flat SU(2) connection also allows parallel sections. Almost sure statements use the sampling law. A positive adjoint Laplacian does not give a positive Wilson action Hessian. At one negative central link in an otherwise identity background a perturbation through angle \(t\) gives six terms \(\beta(1+\cos t)\), of total second derivative \(-6\beta\) at zero. The statement concerns one specific determinant weight, with \(q\) fixed.

## Tried on

- Yang–Mills (2026-12-26) — CHECKED for an auxiliary annealed comparison. For fixed \(r>0\), the ratio \(E_P[G_{2D}(U_{\rm repeated})^r]/E_P[G_D^{16r}]\) differs from one by \(O_N(D^{-N})\) for all \(N\), by (3) at \(q=16r,\ p=r\). This is a ratio of integrals. It leaves two separate problems, comparing an independent large torus to the repeated one and controlling the difference \(\log E G_D^{16r}-16\log E G_D^r\). The latter is nonnegative by Jensen. The [local score test](score-mismatch.md) gives a divergent lower bound of order \(D^4/(1+6\beta)^2\) when \(\beta\to\infty,\ \beta=O(\log D)\). The true Wilson integral has no supplied reduction to this Gaussian. Test a proposed precision first for local positive domination and a rank bound on its low spectrum. Any unconstrained singlet kernel or extensive mismatch of local terms kills this use.
- Random magnetic operators (2026-12-26) — ARGUED, open for backgrounds coupled to several massless Gaussian species. First test the walk domination and the rank of the subspace below the inverse squared diameter. A rank growing with volume defeats the fixed-power estimate in step 4.
- Yang-Mills mass gap (2026-12-29), row 2756, gpt-6.3-astra max, four sessions, author only, not checked. Worked out on the Wilson field, one trial. Controlled a moving covariant spectral projector under the squared actual response and allowed the color axis to depend on the sample. Outcome: PROVED (255)–(258). The low spectral tail has no volume prefactor. Estimating just the bottom eigenvalue would count too many distant bad boxes. Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-toolkit-chains.md).
