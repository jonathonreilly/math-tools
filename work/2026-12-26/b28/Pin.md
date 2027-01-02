# What a pinned layer can and cannot certify

**CHECKED** · [Pin return](../../../tools/pin-return.md) extracts a test from [Xu, §3](https://doi.org/10.5281/zenodo.25646202). The positive-operator bound, the longer return and the obstructions below are my derivations. They use no ordering of row configurations. No Wilson estimate is assumed to have passed.

## The longer return

**CHECKED** Let \(T\) be a real continuous, strictly positive, symmetric kernel on a compact metric slice with full-support probability measure \(\mu\). Assume also that \(T\) is positive semidefinite as an operator. Fix an integer \(D\ge2\), put \(A=T^D\), \(Z=\operatorname{Tr}A\), \(R=\operatorname{Tr}(A^2)/Z^2\), \(E=-\log R\). Powers of order at least two are trace class by Hilbert–Schmidt composition and the diagonal integral gives their trace. Let \(C\) be a finite group of commuting, continuous, measure-preserving involutions preserving \(T\), allowing the trivial group. Let \(P\) average their actions on functions. Set
\[
 d_j^+(z)=\frac1{|C|}\sum_{c\in C}T^j(z,cz),\quad
 B_z=-\log\frac{d_{2D}^+(z)}{Z\,d_D^+(z)} .
\]
Here \(Z\) includes every symmetry sector. For \(E\le\log 2\), and for every \(E\) if \(C\) is trivial,
\[
 \boxed{\qquad E/2\le \min_z B_z\le E .\qquad}
\]
In particular the minimum tracks a small defect even with arbitrarily many small eigenvalues. The minimum need not occur at a flat configuration.

**CHECKED** Pointwise, \(PA^2\le\|A\|PA\) as operators. Test against indicators of shrinking balls normalized to integral one and pass to the continuous diagonal. Consequently \(e^{-B_z}\le\|A\|/Z\le\sqrt R\). For the converse put
\[
 p=\operatorname{Tr}(PA)/Z,\qquad s=\operatorname{Tr}(PA^2)/Z^2.
\]
Averaging \(e^{-B_z}\) with density \(d_D^+/(pZ)\) gives \(s/p\). For the trivial action this is \(R\). In general decompose into the simultaneous sign spaces. Each character weight \(p_\chi\) is the trace in that space divided by \(Z\), hence nonnegative. Fourier inversion gives
\[
 p_\chi=|C|^{-1}\sum_c\chi(c)\operatorname{Tr}(cA)/Z\le p
\]
since the twisted traces integrate strictly positive kernels. Squared eigenvalues sum to at most the square of their sum in each sector. Thus \(R\le\sum p_\chi^2\le p\) and \(R-s\le(1-p)^2\). For \(R\ge1/2\), \(1-p\le R\), whence \(s\ge pR\). Some pin attains at least this mean ratio. All minima exist by compactness.

**CHECKED** A second argument needs only a commuting orthogonal projection retaining a top eigenvector and having strictly positive projected diagonals. With normalized eigenvalues \(w_i\) of \(A/Z\), \(R=\sum_i w_i^2\le \max_i w_i\le p\). The omitted eigenvalues contribute at most \((1-p)^2\). This gives the same average bound. For a finite symmetry group, take an eigenvector maximizing the Rayleigh quotient of \(A\). Pointwise positivity ensures its absolute value still maximizes the quotient. Averaging that nonnegative vector over the group yields a nonzero invariant top vector. This proof works for noncommuting symmetries as well when \(P\) averages the whole finite group.

**CHECKED** The restriction on \(R\) cannot simply be dropped with a projection. Take two copies of 129 states, interchanged by an involution. In the even and odd bases let \(T\) have blocks \(U=I/4+3J/4\) and \(V=J/2\), where \(J\) is the orthogonal projection onto constants on 129 states. In the original basis the blocks are \((U\pm V)/2\), all entries strictly positive. Use ordinary matrices, equivalent to scaling the kernels by the number of states for uniform probability measure. Take \(D=2\). The eigenvalues of \(A\) are \(1\) and 128 copies of \(1/16\) in the even block, and \(1/4\) and zeros in the odd block. Thus \(Z=37/4\), \(R=25/1369\). All even projected diagonals are constant by symmetry. The even block has trace \(9\) and sum of squared eigenvalues \(\operatorname{Tr}(U^4)=3/2\). Hence every projected pin has \(e^{-B_z}=(3/2)/(9Z)=2/111<25/1369\). Here \(\min B_z>E\). This example leaves open how far the sufficient range can be enlarged.

**CHECKED** This yields a rejection test independent of any pin. For one symmetry, write \(t=\operatorname{Tr}(cA)/Z\). The weights are \((1\pm t)/2\), so \(2R\le1+t^2\). For a rectangle of weight \(w\) in the sum below, the target requires
\[
 t^2\ge 2\exp[-1/(100w)]-1 .
\]
Violation at a given rectangle kills the full box target for that size and coupling. Passing leaves all multiplicities within each sector to be controlled. This test uses a trace over the slice. A ratio at one boundary in the shorter test below has a different meaning.

## Opening a loop at one seam

**CHECKED** There is a representation of \(e^{-B_z}\) without any unknown normalization inside the observable. Take jointly a length-\(D\) path from \(z\) to \(cz\) and its label \(c\), with density proportional to the product of its transition kernels against the uniform group and the intermediate slice measures. Thus the label is biased by the return. Independently take a periodic \(D\)-step path with density proportional to its kernel product. Write \(u\) for the penultimate state of the first path, \(v\) for the penultimate state of the loop and \(y\) for the start of the loop. Then
\[
 e^{-B_z}=\mathbb E\!\left[
 \frac{T(u,y)T(v,cz)}{T(u,cz)T(v,y)}
 \right].
\]
Cancellation exchanges the two terminal edges. The free variables now form the interior of one path of length \(2D\) from \(z\) to \(cz\). This proves the identity directly by integration. A symmetric diagonal normalization \(T(x,y)\mapsto f(x)T(x,y)f(y)\) cancels in the displayed observable, though it changes the sampling laws. For a gauge-projected kernel the one-step weight already integrates temporal links. A further factorization across spatial patches needs its own proof.

**ARGUED** This gives a concrete task for gluing estimates. Preserve the log of the mean of the seam ratio. A lower bound from the mean log can lose a full boundary cost. For example take two states, \(C\) trivial, \(T\) with diagonal \(3/4\) and off-diagonal \(1/4\). As \(D\) grows, \(R\to1\) and the seam ratio has mean tending to one. With \(z=0\), the event \(u=0, v=y=1\) has limiting probability \((3/4)(3/8)>0\) by the eigenvalues \(1,1/2\), and the ratio there is \(1/9\). Strict Jensen then gives a negative limiting mean log. Independent spatial products multiply that loss by the number of factors. This falsifies the crude log estimate as a uniform route even in a gapped product model.

**CHECKED** Write \(H\) for that ratio. The joined path law has density \(e^{B_z}H\) relative to the separate law. Thus \(\mathbb E_{\rm joined}H^{-1}=e^{B_z}\). **ARGUED** A [reflection comparison](../../../tools/random-reflection-fold.md) should target an upper bound on this reverse mean. The forward comparison would bound \(B_z\) in the wrong direction. The two-state example already has \(H^{-1}=9\) on an event of positive probability. Dividing each local factor by its supremum to allow deletion pays an extensive normalization unless it cancels. A useful application needs a comparison retaining that cancellation.

## The shorter return and a pin-dependent rejection test

Let \(K=T^{D/2}\) be a real continuous pointwise positive, positive semidefinite kernel on a compact slice with full-support probability measure. Take \(D\) even. Set \(Z=\operatorname{Tr}K^2\), \(d=K(z,z)\), \(b=K^2(z,z)\), \(I=\log(Zd^2/b^2)\). Composition defines the diagonal of the square. For a finite measure-preserving group \(C\) acting continuously and preserving \(K\), put \(t_c=K(z,cz)/d\).

**CHECKED** The exact obstruction is
\[
 e^{-I}\ \le\ |C|^{-1}\sum_{c\in C} t_c^2.
\]
Use Gram vectors \(u_x\) with \(K(x,y)=\langle u_x,u_y\rangle\), obtained by completing the formal span after quotient by null vectors. Positivity on point masses follows by continuous approximation. Define
\[
 B=\int u_x\otimes u_x\,d\mu(x),\qquad
 A=\frac1{|C|d}\sum_c u_{cz}\otimes u_{cz}.
\]
The integrand is bounded and continuous. Direct contraction gives \(\|B\|_{HS}^2=Z\), \(\langle A,B\rangle=b/d\) by invariance, and \(\|A\|_{HS}^2=|C|^{-1}\sum t_c^2\) by reindexing pairs. Apply Cauchy–Schwarz. For one involution, \(2e^{-I}\le1+t^2\). Hence \(I\le1/3000\) requires \(t^2\ge 1-1/1500\). In particular \(t\le999/1000\) rejects that pin. Near equality of the two returns alone cannot certify it. For a trivial action all ratios are one regardless of the spectrum.

**CHECKED** A second proof of the one-involution bound splits the Gram span into the even and odd eigenspaces of the isometry induced by the involution. The two squared lengths of the normalized pin are \((1+t)/2,(1-t)/2\). The operator \(B\) respects this splitting. Bound the two diagonal expectations by the respective block operator norms, then apply scalar Cauchy–Schwarz and sum squared Hilbert–Schmidt norms.

## Two stress tests

**CHECKED** Take a circle heat kernel with Fourier weights \(2^{-n^2}\), translation by half a turn, and any pin. At the antipode the constant and first harmonic cancel. The remaining alternating series lies between zero and \(2/16\). The diagonal is at least two. Thus \(t\le1/16\) fails decisively. This is a compact rotor control only. It says nothing quantitative about four-dimensional weakly coupled U(1).

**CHECKED** The Ising extremal conditional ratio in the paper cannot simply be imposed on a group convolution. On SU(2) take the one-plaquette factor \(k(g)=\exp(\beta\,\mathrm{Re}\,\mathrm{tr}(g)/2)\), \(K(x,y)=k(x^{-1}y)\), \(z=1\). For \(x=\mathrm{diag}(e^{i\pi/3},e^{-i\pi/3})\), \(y=x^{-1}\), one has \(K(x,y)K(z,z)=e^{\beta/2}<e^\beta=K(x,z)K(z,y)\) for every positive coupling. Squaring preserves this strict reversal. This only rejects that ordering argument at the elementary factor. The positive-operator test survives.

## Wilson use and open obligations

**ARGUED** On a periodic spatial section flip all links in one direction crossing a fixed dual cut by the central element \(-1\). Simultaneous flips at both ends extend to every slice of the slab. Each plaquette has an even number of flipped links and Haar measure is invariant. This gives three commuting involutions for the ordinary untwisted SU(2) Wilson kernel with symmetric boundary splitting. Test the twisted traces, then try the longer return at a flat boundary. In the shorter version for even \(D\), compare returns with one end flipped at time \(D/2\) first. Failure of that shorter test excludes just the specified pin and budget. Electric neutrality alone has no control over a second neutral eigenvector.

**CHECKED** Use the same coupling for four successive rectangular doublings. In each case \(Z\) is the trace on the current rectangle. Substituting \(\log Z_{j+1}=2\log Z_j-e_j\) gives \(\Phi=16\log Z_0-\log Z_4=8e_0+4e_1+2e_2+e_3\). Write \(F\) for the same weighted sum of the four minima of \(B_z\), allowing different pins. Then \(\Phi\le2F\) always and \(F\le\Phi\) if \(\Phi\le\log 2\), since every \(e_j\ge0\). A sufficient condition is \(F\le1/200\), for example \(B_z\le1/3000\) on each rectangle. A value \(F>1/100\) rules the target out on this box. The short-return test can be much harder, as the flat-spectrum example in the card shows.

**CITED** The working contract in cmtev-skeleton-r1.md S1a fixes one witness and its refinement, then one physical upper scale \(r\) before the periods and cutoffs. For cofinally many refined periods and arbitrarily fine good meshes at each, it asks for some \(3\le D\le\min(r/a_N,X_{N,P})\) at that construction's \(\beta_{N,P}\). The long return allows either parity. **ARGUED** No uniform estimate for \(F\) is obtained here. The reduction works equally for abelian theories. The missing estimate must distinguish their weak-coupling behavior, retain the neutral multiplicities and remain uniform in physical units. The center test alone cannot be universal, since a simple group may have trivial center.

## Scope of verification

**CHECKED** [FinitePin.lean](FinitePin.lean) proves the finite spectral version of both inequalities from normalized nonnegative lists of eigenvalues and mode intensities. For the retained modes \(N\), let \(v_{zi}\ge0\) sum to one over pins for each \(i\), \(d_z=\sum_{i\in N}w_i v_{zi}>0\), \(b_z=\sum_{i\in N}w_i^2 v_{zi}\). The theorem assumes a retained maximum, and either \(2R\ge1\) or no omissions. It proves \(b_z^2\le R d_z^2\) for every pin and \(b_z\ge R d_z\) for some pin. Taking \(v_{zi}=\mu(z)|u_i(z)|^2\) in a common orthonormal eigenbasis identifies \(b_z/d_z=e^{-B_z}\). The kernel checks the sums and existence argument. The eigenbasis identification, compact-space passage and the examples are hand proofs. The initial run failed on a missing function argument and the empty omitted list. The next run passed, then I made positivity of the denominator explicit in the final run.

**CHECKED** Lean 4.37.1, standard library only, one thread with a 640 MB Lean limit. [Pin.lean](../../../work/2026-12-26/b28/Pin.lean) checks \(b^4\le w d^4\) given \(0\le b\le ad\), \(a^4\le w\), where \(w=\operatorname{Tr}K^4\), and the four log budgets. [Twist.lean](../../../work/2026-12-26/b28/Twist.lean) checks rejection from the orbit and tangent inequalities. Successful run and twist run list propext, Classical.choice and Quot.sound. First run failed to resolve order classes until the Std namespace was opened. The Hilbert-space reasoning, exponentials, measure theory and example calculations are hand checks. No downloaded proof code was executed.

**CHECKED** [Returns.lean](../../../work/2026-12-26/b28/Returns.lean) checks the unequal-split multiplication in the card, \(s\ge pR\) from the scalar block bounds, and the twisted-trace arithmetic. The first run failed on the last identity. The successful run uses the explicit sum-of-squares identity and lists the same three axioms. The spectral and gluing steps are hand proofs. Neither the Wilson input nor the continuum construction was formalized here.
