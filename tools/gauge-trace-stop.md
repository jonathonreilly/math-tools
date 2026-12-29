---
name: A finite stopping rule for Wilson transfer eigenvalue counts
does: Replaces an infinite Wilson transfer tail by finitely many rank tests with an explicit cutoff-dependent last test and a fixed pressure allowance.
use_when: Local spectral comparisons bound numbers of large modes but leave the infinitely many small eigenvalues uncounted.
kind: counting
field: Lattice gauge theory and operator comparison
status: conditional
checked: CHECKED by Codex by hand for the trial state, tree integrations and transfer reduction. Lean checked the integer recurrence, threshold arithmetic and stopping exponents only. The rank estimates are open.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Torsion-Free-Counterexample-to-the-Kadison-Kaplansky-Projection-Conjecture-September-23-2026/paper.pdf §10, local restriction method only. The Wilson application and constants below are derived here, not asserted in the paper.
found: 2026-12-28
---

## Statement

**CHECKED conditional application.** Fix \(D\ge3\) integral and \(\beta\ge0\). Use periodic four-dimensional SU(2) with Haar probability on each link, one Wilson weight \(w(g)=\exp[-\beta(1-\operatorname{Re}\operatorname{tr}(g)/2)]\) per plaquette, and no twist. Put \(z=\int w\,dg\). Choose nonnegative integers \(b,J\) with
\[
 z\ge 2^{-b},\qquad 4(8+J)\ge3[19+\min\{(16D^3+1)b,\ 96D^3+3b\}].
\]
For \(i=0,1,2,3\) let \(T_i\) be the positive one-step transfer on a spatial torus with \(i\) sides \(2D\) and \(3-i\) sides \(D\), at the **same** \(\beta\). Define
\[
 X_i=T_i^{D/2}/\sqrt{\operatorname{Tr}T_i^D},\quad
 N_i(t)=\operatorname{rank}1_{(t,\infty)}(X_i),\qquad
 m_i(t)=(N_i(t)-1)_+,\quad a_i=2^{3-i}.
\]
The half power uses spectral calculus, including odd \(D\). Suppose
\[
 N_i(2^{-7})\le1\quad(\text{each }i),\qquad
 \sum_{i=0}^3 a_i m_i(2^{-8-j})\le54\,2^j\quad(0\le j\le J).
\]
Then
\[
 0\le16\log Z_\beta(D^4)-\log Z_\beta((2D)^4)\le1/100 .
\]
No top eigenvector is needed for the tests. In upper-bound computations one can replace the denominator of \(X_i\) by a certified positive lower bound to obtain stronger sufficient tests. Use the true normalization in the proof.

**CHECKED converse after enlargement.** Write \(h(D)=2\log Z(D,2D,2D,2D)-\log Z(2D,2D,2D,2D)\), at the original coupling. Then
\[
 \Phi_2(D)\le1/100\ \Longrightarrow\ h(D)\le1/100\
 \Longrightarrow\ \text{all count tests at side }8D\text{, even for every }j\ge0.
\]
Thus the finite tests and the desired pressure entrance are equivalent when the allowed physical size can be enlarged by a fixed factor and the larger boxes are available. The second implication needs only a permutation-symmetric rectangular partition array given in each direction by positive transfer powers with one common spectrum for fixed transverse sides. It does not use a separate propagation theorem.

## Why it works

**1. Bound the one-step trace.** Write \(V=2^iD^3\). On \(3V\) spatial links \(U\), let \(M(U)^2\) be the product of the spatial plaquette weights. Let \(W\) be convolution with the product of \(3V\) link weights and \(P\) Haar projection onto site gauge invariants. Then \(T=MPWM\). In coordinates the middle kernel at \(U,U'\) is
\[
 \int\prod_{e=(x,y)}w(U_e g_y (U'_e)^{-1}g_x^{-1})\prod_x dg_x .
\]
Multiplying slabs and integrating gives \(\operatorname{Tr}T^D=Z_\beta(D,\text{spatial sides})\). The convolution is positive because the exponential series of the fundamental character has nonnegative coefficients on tensor-power characters. It commutes with \(P\) by bi-invariance of the link transition kernel under simultaneous left and right translations. The constant function survives \(P\) with eigenvalue \(z^{3V}\) under \(PW\). Thus \(T\ge z^{3V}|M\rangle\langle M|\) and \(\|T\|\ge z^{3V}\int M^2\).

For the diagonal kernel drop every temporal weight except those on a spatial spanning tree, using \(0<w\le1\). Integrate a leaf site variable at a time. Each edge gives exactly \(z\) by Haar invariance, so \(\operatorname{Tr}T\le z^{V-1}\int M^2\). CITED here, the diagonal trace formula for a continuous positive kernel on a compact space with full-support probability measure (Mercer's theorem). Alternatively factor the positive kernel by its continuous feature vectors and compute their squared integral. The first bound follows immediately,
\[
 \operatorname{Tr} X_i^{2/D}
 =\operatorname{Tr}T_i/(\operatorname{Tr}T_i^D)^{1/D}
 \le \operatorname{Tr}T_i/\|T_i\|\le z^{-(2V+1)} .
\]

**2. Remove the volume factor from the power of \(1/z\).** The following two bounds use the actual spatial torus. First \(\int M^2\le z^{2V-2}\). For side lengths \(a,d,e\) along \(x,y,z_{\rm ax}\), with coordinates starting at zero, retain just the following plaquettes. All other weights are at most one.

1. Retain wrapping \(xy,xz_{\rm ax}\) plaquettes across the \(x\) seam over the edges of a spanning tree of the transverse torus. Eliminate wrapping \(x\)-links from its leaves, paying \(de-1\) factors of \(z\).
2. Retain every nonwrapping-in-\(x\) plaquette containing \(x\). Integrate the two transverse links on each plane in descending order of \(x=a-1,\ldots,1\), paying \(2(a-1)de\) factors.
3. In the plane \(x=0\), retain wrapping-in-\(y\) plaquettes along the path of \(e-1\) consecutive transverse edges and all \(e(d-1)\) nonwrapping-in-\(y\) plaquettes. Eliminate wrapping \(y\)-links from the path leaves, then the remaining transverse links in descending order of \(y=d-1,\ldots,1\).

At removal the link occurs in one surviving weight, with either orientation. Haar invariance gives \(z\) independently of the other links. The sum is \(2ade-2\). Thus \(\operatorname{Tr}T\le z^{3V-3}\). As a separate diagnostic, [link incidence enumeration](../work/face_order.py) checked every removal on [144 small tori](../work/face-order.log).

Next \(\|T\|\ge z_{6\beta}^{3V}\), writing \(z_\lambda=\int e^{-\lambda q(g)}dg,\ q(g)=1-\operatorname{Re}\operatorname{tr}(g)/2\). The ungauged \(MWM\) has the same norm as \(T\). Indeed its continuous positive kernel gives a nonnegative top eigenvector by taking the modulus of a maximizer. Its site gauge average is nonzero and still maximizing since \(M,W\) commute with \(P\). Thus a trial vector need not be gauge invariant.

Use the square root of a product density with one-link law \(e^{-\alpha q}/z_\alpha\), \(\alpha=6\beta\). Write \(U,U'\) for independent samples. Put \(B(U)=\sum_{\rm links}q(U_l)\), \(A(U)=\sum_{\rm spatial\ faces}q(U_p)\) and \(C(U,U')=\sum_l q(U_l U_l'^{-1})\). The Rayleigh quotient is exactly
\[
 z_\alpha^{3V}\mathbb E\exp\!\left(\tfrac\alpha2[B(U)+B(U')]
 -\tfrac\beta2[A(U)+A(U')]-\beta C(U,U')\right).
\]
By central symmetry \(\mathbb E U_l=mI,\ -1\le m\le1\). Independence of the four distinct links of each plaquette gives the exponent's mean as
\[
 3V\{\alpha(1-m)-\beta[(1-m^4)+(1-m^2)]\}\ge0
\]
because \(6(1-m)-(1-m^4)-(1-m^2)=(1-m)^2(m^2+2m+4)\). Jensen gives the claimed lower bound. The Haar density of \(q\) is \(2\sqrt{q(2-q)}/\pi\) on \([0,2]\). Substituting \(u=6q\) and restricting to \(u\le2\) gives \(z_{6\beta}\ge6^{-3/2}z\). Since \(6^9<2^{24}\),
\[
 \operatorname{Tr}X_i^{2/D}\le 6^{9V/2} z^{-3}\le 2^{12V+3b}.
\]

**3. Stop and count.** For \(t=2^{-8-J}\), the sum of squared eigenvalues \(x^2\) with \(x\le t\) is at most
\[
 t^{2-2/D}\operatorname{Tr}X_i^{2/D}
 \le t^{4/3} 2^{\min\{(2V+1)b,\ 12V+3b\}}\le2^{-19}.
\]
Here \(D\ge3,\ V\le8D^3\). An explicit choice is \(b=\lceil\log_2(48(1+\beta)^{3/2})\rceil\). In the SU(2) angle integral restrict to \(0\le u\le(1+\beta)^{-1/2}\), where \(w\ge1/2,\ \sin u\ge u/2\), and integrate the density \(2\sin^2u/\pi\).

Remove one largest eigenvalue from each list. Let \(f_j\) count the rest in \((2^{-8-j},2^{-7-j}]\) summed with weights \(a_i\). The top test excludes larger remaining values. Thus \(C_j=\sum_{k=0}^j f_k\le54\,2^j\). With \(M_j=\sum_{k=0}^j4^{j-k} f_k\), summation by parts gives
\[
 M_j=C_j+3\sum_{k<j}4^{j-1-k} C_k\le(3/2)\,54\,4^j .
\]
Equivalently each new bin can cost its upper squared endpoint. If \(s_i\) is the total squared excited mass of \(X_i\), then
\[
 s=\sum a_i s_i\le 2^{-14}M_J/4^J+15\,2^{-19}
 \le 2607/524288 < 1/201 .
\]

**4. Telescope.** The one-axis ratio \(Z(2D,\ldots)/Z(D,\ldots)^2=\operatorname{Tr}X_i^4\) lies between \((1-s_i)^2\) and 1. Doubling the four directions successively gives exactly \(\Phi_2=\sum a_i(-\log\operatorname{Tr}X_i^4)\). Therefore \(\Phi_2\le2s/(1-s)\le1/100\). [BoxCounts.lean](../work/BoxCounts.lean) proves the finite recurrence bound for arbitrary counts, the cleared final budget and the first stopping exponent. [Trial.lean](../work/Trial.lean) checks the retained-face count, homogeneous integer polynomial identity, power of six and stronger stopping exponent. Positivity, integrations, real powers, the log inequality and the hypotheses on the counts are hand arguments or open inputs.

**5. Recover every count from one rectangular defect at a smaller size.** For a rectangle \(B\), let \(2_u B\) double direction \(u\) and put \(d_u(B)=2\log Z(B)-\log Z(2_uB)\ge0\). The last summand of the telescope is \(h(D)\). For \(L=D,2D,4D\) take rectangles \(B_i(L)\) of time length \(L\) and spatial sides \(4L\) repeated \(i\) times and \(2L\) repeated \(3-i\) times. Denote time by \(u\), set \(d_i=d_u(B_i)\) and \(e_i=d_u(2_uB_i)\). Then \(d_0=h(L)\), \(e_3=h(2L)\). When \(v\) is the next spatial side of length \(2L\),
\[
 d_{i+1}=2d_i-2d_v(B_i)+d_v(2_uB_i)\le 2d_i+e_i .
\]
The last equality of defects \(d_v(2_u B_i)=e_i\) uses the two equal lengths in that box. There is no estimate comparing spectra on different spatial sections here.

Normalize the time-\(L\) eigenvalues to probabilities \(p_k\) in decreasing order on \(B_i\). Set \(q=\sum p_k^2=e^{-d_i}\) and \(s=1-p_1\). As \(q\le p_1\) and \(q\le(1-s)^2+s^2\), one has \(s\le d_i\) and \(2s(1-s)\le d_i\). For \(d_i\le9/100\) this yields \(s\le11d_i/20\le1/20\), \(q\ge91/100\). The time-\(2L\) probabilities are \(p_k^2/q\). Their tail is at most \(s^2/q\), hence
\[
 e_i\le\frac{2s^2}{q-s^2}\le\frac23 d_i^2,\qquad
 \sum_{k>1}\frac{p_k}{\sqrt q}\le\frac{11}{19}d_i .
\]
Indeed \(q-s^2\ge363/400\) and \(\sqrt q\ge19/20\).

Starting at \(h(L)\le1/100\), three steps with multiplier \(2+(2/3)(9/100)=103/50\) keep every \(d_i\le(35/4)h(L)<9/100\). In particular \(h(2L)=e_3\le52h(L)^2\). Twice gives \(h(4D)\le52^3/100^4\). At \(L=4D\) the numbers \(p_k/\sqrt q\) are **exactly** the eigenvalues of \(X_i\) for the desired test with side \(8D\). Their sum after the first is at most
\[
 \frac{11}{19}\frac{35}{4}\frac{52^3}{100^4}<\frac1{128}.
\]
This implies the first cut and \(m_i(2^{-8-j})\le 2\cdot2^j\), giving \(30\cdot2^j\) after weighting. [Enlargement.lean](../work/Enlargement.lean) checks the cleared rational implications. The trace, logarithm and permutation arguments are by hand.

## Limits

The depth is \(O(D^3+\log(1+\beta))\) with the displayed choice and least admissible \(J\). This supplies no finite list independent of the cutoff. At \(\beta=0\) the transfer has rank one. At general coupling the sufficient tests can be too strong even for a passing spectrum. One list with squared weights \(0.9999,0.0001\) has a second \(x=0.01>1/128\), yet even eight times its negative log purity is below \(0.01\). This is a spectral example with no claim of Wilson realizability.

## Tried on

- SU(2) Yang–Mills (2026-12-28) — CHECKED failures. In a passing box \(\mu=\|X_i\|\) satisfies \(\mu^2\ge\operatorname{Tr}X_i^4\ge e^{-1/100}\ge99/100\) since all four log costs are nonnegative. Thus \(\mu>2/128\). The [all-copy restriction obstruction](copy-restriction.md) rules out compressing a target of dimension two or more to one by that norm estimate at the first threshold.

  Even a partition into the two signs of a fundamental once-winding spatial trace has a large cost. Write \(S\) for multiplication by that sign (the zero set is Haar null by integrating one link). A center flip \(J\) multiplies all links crossing one transverse seam by \(-I\). It preserves the weights and commutes with \(X_i\), while \(JS=-SJ\). A unit top vector \(v\) has definite \(J\)-parity since \(\mu^2>1/2\) and \(\operatorname{Tr}X_i^2=1\). Hence \(Sv\perp v\), so \(\|X_iSv\|\le1/10\). Every operator \(B\) preserving both sign spaces satisfies
  \[
   2\|X_i-B\|\ge\|[X_i,S]v\|\ge\mu-1/10\ge89/100 .
  \]
  Discarding all cross-sign transport therefore costs at least \(89/200\) on precisely the boxes one hopes to certify. This concerns a spatial sign partition. It says nothing against resolving the commuting **electric parity** of \(J\). [Obstruction.lean](../work/Obstruction.lean) checks the two final rational inequalities with the operator estimates as hypotheses.

- SU(2) Yang–Mills (2026-12-28) — ARGUED, open. Keep a common direction across the partition. Given any trial vector \(u\) with \(\langle u,X_i u\rangle>0\), remove \(R=|X_i u\rangle\langle X_i u|/\langle u,X_i u\rangle\). Cauchy–Schwarz gives \(Y=X_i-R\ge0\). In a countable gauge-invariant basis apply the local restriction argument to \(Y\) at \(t\), with \(b_{\rm loc}+f+cS_{\rm loss}\le t\). Intersect the resulting test kernel with \(\ker R\) to get \(m_i(t)\le\sum_Q\operatorname{rank}E_Q\). At \(1/128\) first try \(\|Y\|\le1/128\) directly. One trial Rayleigh quotient of \(Y\) above this kills that choice of \(u\). A two-dimensional span with minimum Rayleigh quotient of \(X_i\) above the cut kills every choice. Later cuts still require the summed rank budget on the prescribed coupling trajectory. The tree estimate also works for U(1), so the group distinction must enter elsewhere.
- General compact lattice gauge models — CHECKED. The tree proof uses a central positive-definite weight bounded between zero and one with positive integral and a connected spatial graph. Replace \(2V+1\) by the cycle rank \(|E|-|V|+1\). The four-axis accounting separately assumes rectangular symmetry in dimension four.
