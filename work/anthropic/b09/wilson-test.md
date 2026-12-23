# What the two-state bound buys on Wilson links

**ARGUED.** Keep the [Jaffe–Witten formulation, §4](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf#page=6). Ask which contraction controls the **full trace after gluing** at fixed physical size. The [two-state polar estimate](../../../tools/polar-rectangles.md) from [note 201, §13.1](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000201-delsarte-lp-limit/delsarte-lp-limit.pdf#page=31) gives an instructive test. The following application and counterexample are my own. They are outside that paper.

## The observable that actually contracts

**CHECKED by hand.** Take a periodic four-dimensional rectangular Wilson lattice with all sides at least 3, one geometric plaquette per square, Haar probability on each SU(2) link, and plaquette factor \(\exp[-\beta(1-\tfrac12\Re\operatorname{tr}U_p)]\), \(\beta\ge0\). Choose \(N\) links \(E\) with no two in one plaquette. Fix all other links arbitrarily. The conditional law on \(E\) factors. For each selected link, forget its sign by passing to \(SU(2)/\{\pm1\}\), sample one such axis from the conditional marginal, then draw two signs independently from their conditional law on that *same* axis. Do this independently across \(E\). Let \(B,B'\) denote the resulting bit strings, with 1 the less likely sign, breaking ties measurably. Denote all common data by \(C\).

For any complex functions \(|f(C,B)|,|g(C,B')|\le1\),
\[
 \left|\mathbb E\left[f(C,B)g(C,B')(-1)^{\sum_{e\in E} B_eB'_e}
             \,\middle|\,\text{exterior}\right]\right|
 \le \exp(-N e^{-6\beta}/12).
 \tag{1}
\]
The two copies share axes as well as exterior. Each individually has the correct conditional Wilson law. Neither test function can read the other sign string. The mixed parity factor is imposed in the observable.

### Local calculation

Identify SU(2) with the unit quaternions. The six oriented staples contribute six real linear functionals with unit coefficient vectors, since quaternion multiplication by a unit and inversion on the unit sphere are orthogonal in these coordinates. Their sum has length \(s\le6\). Rotate coordinates so the link density with respect to uniform surface measure is proportional to \(e^{S u_1}\), \(S=\beta s\). If \(s=0\) use any axis. Haar here is surface measure because left multiplication acts orthogonally and transitively. Slicing the three-sphere at \(u_1=\cos\theta\) gives surface element proportional to \(\sin^2\theta\,d\theta\). Thus \(x=|u_1|\) before tilting has decreasing density \(w(x)=4\sqrt{1-x^2}/\pi\) on \([0,1]\). Under the conditional law the density is proportional to \(w(x)\cosh(Sx)\).

At fixed \(x\) put \(u=\cosh(Sx),\ p=(1+e^{2Sx})^{-1},\ q=1-p\). In the weighted orthonormal basis the sign kernel is
\[
 M=\begin{pmatrix}q&\sqrt{pq}\\ \sqrt{pq}&-p\end{pmatrix}.
\]
The largest absolute eigenvalue \(\sigma\) is the positive one, since the determinant is negative and trace nonnegative. The squared Hilbert–Schmidt norm is 1. The characteristic polynomial gives
\(\sigma^2(1-\sigma^2)=4(pq)^2\). Since \(4u^2pq=1\),
\[
 1-\sigma\ \ge\ \frac1{8u^4}.
 \tag{2}
\]
Independently, for a one-bit real input with values \(a,b\), subtract the squared output norm \(q(qa+pb)^2+p(qa-pb)^2\) from \((1-4p^2q^2)(qa^2+pb^2)\). The result is
\(pq[q(b-(q-p)a)^2+p(a-(q-p)b)^2]\ge0\). Real and imaginary parts give the complex bound. This proves (2) without choosing eigenvectors.

### Why averaging changes the answer

Let \(c=\int_0^1 w(x)\cosh(Sx)\,dx,\ r=\int_0^1 w(x)\cosh^{-3}(Sx)\,dx\) and \(d=\int_0^1 w(x)\cosh(Sx)(1-\sigma(x))\,dx\). Equation (2) gives \(8d\ge r\). As \(w\) is decreasing and integrates to one, it raises the average of any decreasing function relative to uniform and lowers that of an increasing one. Integrate \((w(x)-w(y))(h(x)-h(y))\) over the unit square to check this assertion. For \(S>0\), writing \(z=e^{-S}\),
\[
 r\ge\int_0^1 e^{-3Sx}\,dx=\frac{1-z^3}{3S},\qquad
 c\le\int_0^1\cosh(Sx)\,dx=\frac{1-z^2}{2Sz}.
\]
Since \(1-z^3\ge1-z^2\), the expected norm loss \(d/c\) is at least \(z/12\). For \(S=0\) it equals \(1-1/\sqrt2>1/12\). At fixed axes the mixed kernel is a tensor product. Apply its operator norm to the two bounded test functions, then average the product of norms using independence of axes given the exterior. Each factor is at most \(1-e^{-6\beta}/12\) on average. This proves (1).

Among links parallel to a fixed axis each selected link excludes at most six others. Greedy selection gives at least \(D^4/7\) links on any of the four rectangles with sides \(D\) or \(2D\). For \(\beta\le\frac12\log D\) the right side of (1) is at most \(e^{-D/84}\). The two inequalities \( \frac13\log D\le\beta\le\frac12\log D\) used in these tests follow eventually **if** \(\beta/\log D\to 11/(3\pi^2)\), with natural logarithms. **CITED** as the selected scalar-family scaling from the supplied skeleton §1, S13, with \(D=r_0 L^k\) for fixed \(r_0\). I did not replay that result or infer it for a different construction.

**CHECKED negative test for the uniform version.** In a neighborhood of all identity links one can have \(s x\ge4\) simultaneously. Then \(p\le e^{-8\beta}\) and with \(f=g=1\) each conditional factor is \(1-2p^2\). Even \(64D^4\) such factors have product at least \(1-128D^4e^{-16\beta}\), tending to one for \(\beta\ge\frac13\log D\). Thus an estimate uniform in *axes* would fail. Note 200's small per-step likelihood floor also fails for directly tilting a fair sign there, since its smaller likelihood ratio is at most \(2e^{-8\beta}\). The neighborhood need not have large probability.

## Why this does not bound the pressure

**CHECKED.** The missing object can be described exactly. Write \(Z_j\) for the mass after doubling \(j\) coordinate lengths in turn, with the same coupling. Then
\[
 16\log Z_0-\log Z_4
 =\sum_{j=0}^3 2^{3-j}\log(Z_j^2/Z_{j+1}).
\]
Whenever a positive trace representation \(Z_j=\sum_k\lambda_k^D,\ Z_{j+1}=\sum_k\lambda_k^{2D}\) holds for this step with the same nonnegative spectrum and finite nonzero mass, put \(p_k=\lambda_k^D/Z_j\). The summand before its weight is \(-\log\sum_k p_k^2\). A sufficient uniform bound per step is \(1/1500\), since the weights total 15. For instance a tail \(\sum_{k>0}(\lambda_k/\lambda_0)^D\le 1/3000\) suffices by discarding the excited contribution in the denominator and using \(\log(1+t)\le t\). A distinct transfer spectrum is allowed at each step. This calculation assumes the trace representation.

The sign matrix has a negative product of its four entries. A strictly positive two-by-two conditional Wilson table has positive product, even after arbitrary nonzero real row and column multipliers. This rules out the simplest identification by changing signs on each side. It says nothing against a more elaborate signed expansion.

**CHECKED counterexample to sufficiency of (1).** Add independent link variables with uniform signs to the following positive spin model as spectators. At each vertex carry four independent spins, one for each coordinate direction. Along each direction the corresponding spins have nearest-neighbor transfer matrix
\[
 T=\begin{pmatrix}1&t\\t&1\end{pmatrix},\quad t=e^{-4\beta}.
\]
Use counting measure on spins and normalized probability on the extra links. Every sign test (1) holds with the stronger \(2^{-N/2}\) by the fair-bit matrix, even allowing all spins as common data. Yet the partition function on the cube is \(((1+t)^D+(1-t)^D)^{4D^3}\). At the same \(\beta\) on both tori the defect equals
\[
 32D^3\log\frac{(1+v)^2}{1+v^2},\qquad
 v=\left(\frac{1-t}{1+t}\right)^D .
\]
For \(\beta\ge\frac13\log D\), \(1-v\le2Dt\to0\). Once \(v\ge1/2\) the ratio is at least \(9/5\). This example refutes the implication from a sign-test estimate alone, with strictly positive edge weights and a simple leading eigenvalue in each chain. It is a comparison model, and makes no assertion about the Wilson defect.

**ARGUED control.** The same qualitative contraction is available on U(1) links. The absolute first coordinate of a uniform circle point has density \(2/(\pi\sqrt{1-x^2})\). Restrict the numerator of the loss integral to \(0\le x\le1/(1+S)\) and bound the denominator by \(e^S\). This gives loss at least \(e^{-S}/(4\pi e^3(1+S))\), still ample at the stated scales. Therefore (1) cannot provide the needed group distinction.

**ARGUED next test.** For the actual glued transfer problem, project off the vacuum and test the incomparable overlaps of [note 206](../../../tools/resolvent-angles.md) on invariant boundary sectors. Before summing sectors, check whether the off-diagonal Gram **operator** norm stays below one and whether the trace of the surviving increments is summable uniformly. Repeating a fixed pair of subspaces in orthogonal summands multiplies the squared Hilbert–Schmidt cost but leaves the operator norm unchanged. Even perfect angle control would leave the trace requirement. Neither requirement is established for the Wilson measure.

## Verification boundary

**CHECKED in Lean.** [Checks.lean](../../../work/anthropic/b09/Checks.lean) uses only Init. The successful kernel log names eight theorems and their axiom sets. The file proves the eigenvalue identity from its characteristic equation, the scalar norm loss, the independent quadratic-form inequality, the average-loss arithmetic from the displayed integral inequalities, the finite product order bound, the row and column sign obstruction, the four-axis threshold arithmetic and the \(9/5\) comparison. It does not formalize Haar measure, integration, asymptotic limits, spectral theory, the papers' main theorems or a mass gap. No source-provided executables were run.
