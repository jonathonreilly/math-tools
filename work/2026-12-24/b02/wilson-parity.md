# Which blocks can carry the Wilson purity?

**CHECKED by hand, with the sum-of-squares identity checked in Lean.** This is a separate calculation prompted by the questions about deleting sectors in [cyclic weights](../../../tools/cyclic-signature-weights.md) and [expectation corners](../../../tools/expectation-corner.md). Neither paper claims this estimate. The conclusion concerns local flips of selected links. They need not be symmetries of the transfer operator.

**Result.** On each of the four untwisted periodic rectangles used to double a four-dimensional SU(2) Wilson box, take the normalized transfer power in the direction being doubled. Divide the slice into simultaneous even/odd sectors under \(k\) specified single-link flips by the central element \(-1\). For fixed \(0<\delta\le 1/2\), the **fraction of total purity** contained in blocks whose fraction of differing labels lies outside \((1/2-\delta,1/2+\delta)\) is at most
\[
   b_\delta=\frac{2/k+4(1-1/k)\epsilon_\beta}{4\delta^2},
   \qquad
   \epsilon_\beta=\frac{48+4\log(3\pi^3/8)+6\log\beta}{\beta},
   \qquad \beta\ge1 .
\]
Here \(k\ge D^3/9\). This goes to zero as \(D,\beta\to\infty\), without relating their rates. Thus even allowing a sublinear number of changed labels retains only \(o(1)\) of the purity, regardless of its size. The estimate gives no lower bound on purity. It does not apply to deletion of sectors of a conserved global charge.

## 1. The quantity to estimate

CHECKED. Write \(Z_j\) for the partition function with the first \(j\) sides doubled from \(D\) to \(2D\), at common \(\beta\). Take \(D\ge3\). With axis \(j+1\) as time and the other three lengths fixed, set \(\rho_j=T_j^D/\operatorname{Tr}T_j^D\), \(0\le j<4\). Then
\[
 R_j=\operatorname{Tr}\rho_j^2=Z_{j+1}/Z_j^2,\qquad
 \Phi=16\log Z_0-\log Z_4
   =-\sum_{j=0}^3 2^{3-j}\log R_j.
\]
The weights \(8,4,2,1\) follow by telescoping. Each \(R_j\le1\). The target requires each \(R_j\ge \exp(-0.01/2^{3-j})\). It suffices that all four be at least \(\exp(-1/1500)\).

For clarity, take Haar probability on links and \(w(g)=\operatorname{Re}\operatorname{Tr}(g)/2\), \(f(g)=\exp[-\beta(1-w(g))]\). On the full spatial link \(L^2\) space let \(M\) multiply by the square root of the product of spatial plaquette weights. Let \(K\) have kernel \(\prod_e f(U_e U_e'^{-1})\), and let \(P\) average vertex gauge transformations. Then \(T=MPKM\). Integrating one layer of time links is exactly the gauge average of the second slice in the kernel, by the oriented rectangle formula. Centrality and Haar invariance give \(PK=KP\), and \(M\) is gauge invariant. The real quaternion scalar product of \(g,h\in S^3\) is \(w(gh^{-1})\). Each power is a Gram kernel of tensor powers, so the exponential series gives \(K\ge0\) and \(T\ge0\). The continuous kernel on compact space is Hilbert–Schmidt. Products of at least two copies are trace class. Multiplying kernels cyclically and integrating gives the periodic partition function, each spatial square root appearing twice. Inserting a bounded multiplication operator in the trace gives the corresponding equal-time expectation, by the same Hilbert–Schmidt trace formula. Restricting to gauge-invariant functions gives the same traces since \(T=PTP\).

## 2. The operator estimate

CHECKED. Let \(\rho\) be any positive trace-class operator of trace one on a complex Hilbert space. Take \(k\ge1\) pairs of self-adjoint involutions \(X_i,Z_i\). Operators in different pairs commute, and \(X_iZ_i=-Z_iX_i\). In this section \(Z_i\) denotes an involution, independent of the partition function notation above. Write
\[
 P_t=\prod_i (I+t_i X_i)/2,\quad
 p_t=\operatorname{Tr}(\rho P_t),\quad
 a=k^{-1}\operatorname{Tr}(\rho\sum_i Z_i),\qquad t\in\{-1,1\}^k .
\]
For any fixed string \(s\), put \(x_i=s_iX_i,\ S=\sum x_i,\ Z=\sum Z_i,\ A=\sum x_i Z_i,\ G_i=x_i-x_iZ_i\). Then
\[
  2(k-1)(kI-Z)+2kI-S^2
    = A^*A + \sum_{i<j}(G_i-G_j)^*(G_i-G_j).                     \tag{1}
\]
Indeed \(A^*=-A,\ AS-SA=-2Z,\ G_i^*G_i=2(I-Z_i)\). Expand the pair sum as \(k\sum G_i^*G_i-(S+A)(S-A)\). This proves (1) without assuming that \(\rho\) commutes with the operators.

**Kernel boundary.** [Parity.sos](../../../work/2026-12-24/b02/Parity.lean) proves (1) as a noncommutative ring identity for lists of any length. The two mixed commutations with each tail sum follow by distributivity from commutation between pairs. The adjoint interpretation, order, traces and all lattice arguments are hand proofs. Lean output lists the axioms.

On \(\operatorname{ran} P_t\), \(S\) is \(k-2d_H(s,t)\), where \(d_H\) counts different signs. Take the expectation of (1) and discard the squares. With \(E_\delta(s)=\{t: |d_H(s,t)/k-1/2|\ge\delta\}\),
\[
 \sup_s\sum_{t\in E_\delta(s)}p_t
     \le \frac{2/k+2(1-1/k)(1-a)}{4\delta^2}.                   \tag{2}
\]
For a shrinking band it suffices that its squared half-width dominate \(1/k+1-a\) by a factor tending to infinity.

**Independent check.** Set \(Y_i=\mathrm i x_i Z_i\). For \(i\ne j\), \(U=x_ix_j\) and \(V=Z_i Z_j\) are commuting self-adjoint involutions. Thus \(U+V+Y_iY_j=I-(I-U)(I-V)\le I\). Sum over ordered pairs, adding \(3kI\) on the diagonal. This yields \(S^2+Z^2+(\sum_iY_i)^2\le(k^2+2k)I\). The scalar variance inequality gives the alternative numerator \(2/k+1-a^2\) in (2). One may take the minimum of the two bounds.

## 3. From probabilities to blocks

CHECKED. Put \(W_{st}=\|P_s\rho P_t\|_{\mathrm{HS}}^2\). The sum of all \(W_{st}\) is \(\operatorname{Tr}\rho^2\). For \(p_s>0\) set \(\sigma_s=\sqrt\rho P_s\sqrt\rho/p_s\). These are density operators. Cyclicity gives
\[
 W_{st}=p_s p_t\operatorname{Tr}(\sigma_s\sigma_t)\le p_s p_t .
\]
A zero probability gives a zero block by \(\|P_s\sqrt\rho\|_{\mathrm{HS}}^2=p_s\). Consequently the same right-hand side in (2) bounds both \(\sum_s p_s\sum_{t\in E_\delta(s)}p_t\) and \(\sum_s\sum_{t\in E_\delta(s)} W_{st}\). In particular take \(\delta=1/2\) for an upper bound on the matched blocks alone. Within-sector ranks and the dimension of the ambient space do not enter.

**A second application gives a relative bound.** Use the Hilbert space of Hilbert–Schmidt operators with the unit vector \(\rho/\sqrt{R}\), \(R=\operatorname{Tr}\rho^2>0\). On that space take
\[
 \mathcal X_i M=X_i M X_i,\qquad \mathcal Z_i M=Z_i M .
\]
These are self-adjoint involutions with exactly the required relations. On a block \(P_s M P_t\), the first acts by \(s_i t_i\). The blocks form an orthogonal direct sum. The probability of the joint label \(u\) in this vector is therefore \(\sum_{s,t:\,st=u}W_{st}/R\), with \(st\) coordinatewise. The second involutions have mean
\[
 a_2=\frac{1}{kR}\sum_i\operatorname{Tr}(\rho Z_i\rho)
     =\frac1k\sum_i\operatorname{Tr}\!\left((\rho^2/R) Z_i\right).
\]
Apply (2) relative to the all-plus string, observing \(d_H(st,\boldsymbol{+})=d_H(s,t)\). This gives
\[
 \frac{\sum_s\sum_{t\in E_\delta(s)}W_{st}}{R}
 \le \frac{2/k+2(1-1/k)(1-a_2)}{4\delta^2}.                  \tag{3}
\]
The extra hypothesis is polarization in the **squared** state. It does not follow formally from the corresponding first moment in \(\rho\). For the transfer power this is just the next periodic rectangle.

Two endpoint tests illustrate the missing information. On \(k\) qubits take \(X_i\) the bit flip and \(Z_i\) the diagonal sign. Use the all-zero vector tensored with any density operator on a spectator space, taking the rank-one projection on the vector. Then \(a=1,\ p_s=2^{-k}\), yet the total purity equals the spectator purity, which can be one or arbitrarily small. Closeness of \(a\) to one cannot supply the required lower bound.

## 4. Wilson realization, uniformly in the volume

CHECKED. On a spatial slice of sizes \(L_1,L_2,L_3\in\{D,2D\}\), use squares in the first two spatial directions with origins
\[
 (2a,2b,c),\quad 0\le a<\lfloor L_1/2\rfloor,\quad
 0\le b<\lfloor L_2/2\rfloor,\quad 0\le c<L_3 .
\]
They have disjoint links and number \(k=\lfloor L_1/2\rfloor\lfloor L_2/2\rfloor L_3\ge D^3/9\). For each square choose its bottom link. The pullback by negating that link is \(X_i\). Take \(Z_i\) to multiply by the sign of the square trace. The trace-zero set is null by integrating one Haar link. Both actions preserve gauge invariance. Negation reverses that square trace and preserves all other selected traces. This verifies every operator relation. There is no spin cutoff.

Let \(V\) be the four-volume in sites and \(Q=\sum_p(1-w(U_p))\ge0\), summing each elementary plaquette once. Write \(\mathcal Z=\int e^{-\beta Q}\). Nonnegativity of the entropy of the Gibbs measure relative to product Haar gives \(\beta\,\mathbb E Q\le-\log\mathcal Z\) directly by convexity of \(u\log u\). For \(0<r\le1\) the Haar mass of a quaternion ball of angular radius \(r\) about identity is
\[
 v(r)=\tfrac2\pi\int_0^r\sin^2 t\,dt\ge 8r^3/(3\pi^3).
\]
Restricting all \(4V\) links to that ball costs \(v(r)^{4V}\). The triangle inequality bounds every plaquette angle by \(4r\), hence the action per plaquette by \(8r^2\). There are \(6V\) plaquettes, so
\[
 -\log\mathcal Z\le V\{48\beta r^2+4\log(1/v(r))\}.
\]
There are \(V\) translates of a given orientation. By translation invariance and positivity, \(\mathbb E(1-w(U_p))\le\mathbb E Q/V\le\epsilon_\beta\) upon taking \(r=\beta^{-1/2}\). No permutation symmetry of the unequal sides is needed. Since \(1-\operatorname{sgn}(w)\le2(1-w)\), we have \(1-a\le2\epsilon_\beta\). The same calculation applies to \(\rho_j^2/R_j=T_j^{2D}/\operatorname{Tr}T_j^{2D}\), with time doubled, the same spatial links and the same \(\epsilon_\beta\). Thus \(1-a_2\le2\epsilon_\beta\) as well. Substitution in (3) proves the relative estimate. Substitution in (2) bounds the omitted product probability by the same number.

In particular any Hilbert–Schmidt approximation \(M\) supported only on the excluded blocks satisfies \(\|\rho_j-M\|_{\rm HS}^2\ge(1-b_\delta)R_j\) by orthogonality. The factor \(1-b_\delta\) may be replaced by zero when negative. This rules out a relative approximation by a narrow band about **distance zero** in this decomposition.

## 5. The next estimate and its failure test

ARGUED. Take the band \(B=\{(s,t):1/4<d_H(s,t)/k<3/4\}\). The step still missing is an upper bound on
\[
 L_B=\sum_{(s,t)\in B}p_sp_t\left(1-\operatorname{Tr}(\sigma_s\sigma_t)\right)
\]
on each of the four rectangles, omitting zero weights. This has nonnegative summands. CHECKED by splitting the sum,
\[
  L_B\le 1-R_j\le L_B+b_{1/4}.
\]
For example, \(L_B\le1/3200\) on all four and \(b_{1/4}\le1/3200\) imply \(1-R_j\le1/1600\), hence \(\Phi\le15/1599<1/100\) by \(-\log(1-x)\le x/(1-x)\). The excluded error vanishes for growing \(D,\beta\), with no claim that it is small at accessible cutoffs. For the full entrance one still needs the common family and physical scale in the supplied skeleton S1a.

ARGUED. This locates the difficulty. It has not made the overlap easy. The same flip, real-part sign and small-angle restriction work for U(1), with circle cap mass \(r/\pi\). Reject any proposed proof of the missing estimate using just those features or just polarization. A useful first test for an SU(2) argument is whether it actually controls the leftover intertwiner multiplicities when labels differ on a positive fraction of the links. The spectator example defeats estimates that ignore a tensor factor. This calculation establishes neither a pressure seed nor a continuum gap.
