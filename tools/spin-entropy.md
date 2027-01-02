---
name: Entropy cost of restoring Wilson factors in character coordinates
does: Lower bound character entropy production by low-spin mass, including a uniform per-face bound for one restored time step.
use_when: A tensor-product walk has nonconstant row sums and a trial distribution is meant to give a negligible entropy cost per boundary atom.
kind: bound
field: Harmonic analysis and lattice gauge theory
status: claimed
checked: Codex derived the spectral, transfer and abelian arguments by hand. Lean checks nine algebraic lemmas only. New claim for review.
source: https://arxiv.org/pdf/2612.37471v1 Appendix F.1, (F1)–(F4), pp. 19–20, boundary-atom test only. Local synthesis using LIBRARY plaquette-moments for the transfer viewpoint
found: 2026-12-29
---

## Statement

ARGUED · Local synthesis. **Single coordinate.** Index the irreducible characters of \(\mathrm{SU}(2)\) by their dimensions \(n\ge1\), with \(\chi_n(\theta)=\sin(n\theta)/\sin\theta\) and \(\tau=\cos\theta\). For a probability vector \(p\) of finite second moment define \(q\) by
\[
 \sum_n q_n\chi_n/n=w_\beta\sum_n p_n\chi_n/n,\qquad
 w_\beta=\exp[-\beta(1-\tau)],\quad\beta>0 .
\]
Use nats, \(H_\mu(p)=-\sum p_n\log(p_n/n^2)\). For each positive integer \(L\),
\[
 H_\mu(q)-H_\mu(p)\ \ge\
 \frac{\sum_{n\le L}p_n}{1+L(L+1)/(2\beta)}.                     \tag{1}
\]
In particular the cost is at least \(\beta p_1/(\beta+1)\). Thus a sequence with cost \(o(p_1)\) at fixed positive \(\beta\) cannot be obtained with the [logarithmic taper](logarithmic-source.md) or with any other positive trial having \(p_1>0\).

**Wilson application.** ARGUED · Use a four-dimensional periodic rectangular \(\mathrm{SU}(2)\) lattice with all lengths at least three, Haar probability per positive link, one factor \(w_\beta(U_p)\) per geometric face, \(\beta\ge1\). Delete the factors on any nonempty set of \(m\) distinct temporal faces in one time step. Keep their \(m\) oriented holonomies as variables. Integrate all else with the remaining weights, giving an unnormalized density \(F\) against product Haar. Average each argument independently by conjugation. Normalize this averaged function by its value \(F(\mathbf e)\) at the tuple of identities. Expand in products of normalized characters \(\prod_j\chi_{n_j}/n_j\). The coefficients form a joint probability \(p\). Restoring the factors gives another such probability \(q\), with the **same** normalizing value at \(\mathbf e\). Write \(\mu(\mathbf n)=\prod_j n_j^2\). Then
\[
 \boxed{\quad H_\mu(q)-H_\mu(p)\ge \frac5{198}m > m/40.\quad}   \tag{2}
\]
The normalization concerns the **function value** at the identity. With \(Z_0,Z\) the deleted and restored partition integrals, the exact pressure input is \(Z/Z_0=q_{\mathbf1}/p_{\mathbf1}\), the ratio of the two all-trivial coefficients.

## Why it works

**1. Change the reference weight.** CHECKED · Multiplication by \(\tau\) on normalized characters sends \(n\) to \(n\pm1\) with probabilities \((n\pm1)/(2n)\), the minus branch absent at one. Incoming sums are \(1/4\) at one and \(n^2/(n^2-1)\) for \(n>1\). The paper's constant-row assumption fails. Detailed balance holds for \(n^2\). Multiplication by \(w_\beta\) is the Poisson mixture with mean \(\beta\) of these steps, giving a reversible Markov kernel \(P\) acting on functions, \(q=pP\). A step adds 3 to the conditional second moment of the index, so the entropies are finite.

Put \(f_n=p_n/n^2,\ v_n=\sqrt{f_n}\). Reversibility gives \(q_n/n^2=(Pf)_n\). At each row, subtract the tangent to \(t\log t\) at the row mean \(b=(Pf)_n\). For \(a\ge0,b>0\),
\[
 a\log(a/b)-a+b\ge(\sqrt a-\sqrt b)^2 ,
\]
by \(x\log x-x+1\ge0\) at \(x=\sqrt{a/b}\). Zero mean rows contribute zero. A squared error about \(\sqrt b\) dominates the variance about the actual mean of the square roots. Consequently
\[
 \Delta H_\mu\ge\sum_n n^2[Pv^2-(Pv)^2]_n
 =1-\|Pv\|_{\ell^2(\mu)}^2
 =\int (1-w_\beta^2)|u|^2\,dg,\quad u=\sum_n\sqrt{p_n}\chi_n .
\]
The last isometry is character orthogonality. Multiplying \(\chi_n\) by \(\tau\) gives half of each adjacent character, so \(v\mapsto\sum n v_n\chi_n\) intertwines \(P\) with multiplication by \(w_\beta\). The sum for \(u\) can be taken in \(L^2\).

**2. Test the low modes against the reciprocal weight.** CHECKED · For any unit coefficient vector \(c\) on \(1,\ldots,L\), put \(g_c=\sum c_n\chi_n\). Cauchy–Schwarz bounds \(|\langle u,g_c\rangle|^2\) by the last integral times \(\int |g_c|^2/(1-w_\beta^2)\). Now \(1/(1-e^{-t})\le1+1/t\) and
\[
 \int\frac{\chi_j\chi_k}{1-\tau}\,dg
 =\frac2\pi\int_0^\pi\frac{\sin(j\theta)\sin(k\theta)}{1-\cos\theta}\,d\theta
 =2\min(j,k).
\]
Indeed \(\sin(j\theta)/\sin(\theta/2)\) is twice the sum of \(\cos((l-1/2)\theta)\) for \(1\le l\le j\). The matrix \((\min(j,k))\) is a Gram matrix of interval indicators with trace \(L(L+1)/2\). Its norm is at most its trace. Maximizing over \(c\) gives (1).

**3. Positivity on the full lattice.** ARGUED · For each marked face replace its lower spatial edge by its holonomy as integration variable. Each edge occurs in just its own marked word and left and right multiplication and inversion preserve Haar. \(F\) is smooth and strictly positive. The coefficient against a product of ordinary characters is the original integral with those characters in place of the deleted weights. This integral is nonnegative.

To check the sign, take the common face direction as time. A single electric factor \(k(AB^{-1})\) is a positive convolution if \(k=\chi_n\) by the matrix coefficient expansion. The same is true for \(w_\beta\) by its Poisson expansion in normalized characters. Tensor over the spatial links for that step, average the time links by the gauge projection, and sandwich by the square root of the spatial weights. Central convolution commutes with the vertex action. Both the modified step \(T'\) and ordinary step \(T\) are positive operators. With period \(D\) the integral is \(\operatorname{Tr}(T'T^{D-1})\ge0\) by a positive sandwich, including all multiplicities. These are Hilbert–Schmidt kernels. Smoothness gives absolute convergence at the identity by repeated Laplacians in the finite product. Changing to normalized characters multiplies by positive dimensions, and evaluation at \(\mathbf e\) gives total mass one. Integrating instead selects the all-trivial coefficient. Independent multiplication on each argument commutes with the central averaging and implements \(P^{\otimes m}\).

**4. The one-coordinate moment is uniform in the other faces.** CHECKED · Fix all other marked holonomies at identity. On the round unit three-sphere, \(-\Delta\chi_n=(n^2-1)\chi_n\). Hence the \(j\)-th marginal satisfies
\[
 \mathbb E_p(n_j^2-1)=-\Delta_j F(\mathbf e)/F(\mathbf e)\le15\beta.
\]
Conjugation averaging commutes with this evaluation. Varying one marked holonomy changes only its own lower spatial edge. There are five remaining incident faces, each normalized trace a real linear coordinate of a rotated or reflected unit quaternion with Laplacian minus three times itself. If \(A\) is the log of the residual integrand, then \(-\Delta e^A/e^A=-\Delta A-|\nabla A|^2\le15\beta\) pointwise. This bound survives integration.

Take \(L=\lfloor6\sqrt\beta\rfloor\). The upper tail has mass at most \(16/36\), and the denominator of (1) is at most 22. Each marginal thus gains at least \(5/198\). CITED · Relative entropy contracts under a Markov kernel. Apply this to the joint law and product of its marginals under \(P^{\otimes m}\). Their relative entropy equals the sum of marginal weighted entropies minus the joint weighted entropy. Therefore the joint gain is at least the sum of the marginal gains. No independence of the input spins was assumed.

## Limits

**Two different abelian checks.** CHECKED · For U(1) the label walk on \(\mathbb Z\) takes symmetric unit steps. Without a moment restriction, \(p_n\propto r^{|n|}\), \(0<r<1\), gives entropy gain at most \(\beta p_0\log(1/r)\). Indeed \(D(q\Vert p)\ge0\) bounds the gain by the change in mean absolute label times \(\log(1/r)\). Each step increases that mean by the current mass at zero, at most \(p_0\) by averaging. Thus the unit-atom bound genuinely distinguishes these two unrestricted channels. The inverse weight on the circle is nonintegrable.

ARGUED · The **physical** moment restriction changes that conclusion. On the analogous U(1) lattice the same derivative argument gives \(\mathbb E n^2\le5\beta\) for the deleted-face coefficients. Use complex characters with the conjugate for coefficient extraction. Each is still a positive convolution. For \(u=\sum\sqrt{p_n}e^{in\theta}\), Cauchy–Schwarz with weights \(1+n^2/(5\beta)\) gives \(\sup |u|^2\le2(1+\pi\sqrt{5\beta})\le18\sqrt\beta\) by integral comparison. Less than half its Haar mass lies at \(|\theta|\le1/(16\sqrt\beta)\). Elsewhere \(1-w_\beta^2\ge1-e^{-1/(64\pi^2)}\). The same variance argument gives a strictly positive uniform gain per marked face in the abelian theory too.

The conclusions depend on a single common time step. Replacing weights by characters on several steps can lose positivity of the product trace. The entropy is that of dimension-weighted expansion coefficients. It is neither entropy of raw link variables nor a vacuum projection. [Lean](../work/2026-12-23/b20/Spin.lean) and the axiom report verify the indicated scalar algebra, interval counts and constants only. The group, operator and entropy arguments require independent mathematical review.

CHECKED · A [numerical spot check](../work/2026-12-23/b20/spot-check.py) used \(p_n\propto n^{-2}\) through 60, \(\beta=1,4,16\), and 180 Poisson terms. Forming the quotient before the logarithm underflowed in the first test. Using separate logarithms gave gains above the bounds in all three cases. This tests the one-coordinate formulas only.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) — The taper fails for the one-face Wilson multiplier. The entropy bound survives the cutoff even on a whole step. The abelian calculation rejects a gap proof from this gain alone. The next test is to control the all-trivial coefficient ratio after joining two slabs, with a bound sensitive to noncommuting intertwiners. The marginal entropy gain gives no such control. Outcome open.
