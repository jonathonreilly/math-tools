---
name: A finite trace test for Wilson doubling with a uniform rounding error
does: Bound a four-axis doubling defect by opposite-slice affinities of finite lists of rounded traces.
use_when: One can test dependence of entire gauge-invariant slice records while retaining rare sectors and missing orientations.
kind: decay-and-gaps
field: Lattice gauge theory
status: conditional
checked: Codex derived the probability, rounding and transfer arguments by hand. Lean checked the frame identities and rational budget. The Wilson affinity premise is open.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/bullock-przytycki-sikora.html §§4–6, CA 2.45–46 and 3.28 for trace coordinates only. Derived here with LIBRARY line-holonomy, commutator-tail and amplitude-prefix as related methods.
found: 2026-12-28
---

## Statement

**CHECKED — conditional application, not a claim of the source.** Use a four-dimensional periodic SU(2) lattice with normalized Haar links and Wilson weight \(\exp(\beta\sum_p(\tau U_p-1))\), \(\tau=\mathrm{tr}/2,\ \beta\ge0\). Fix even \(D\ge6\). Double axes successively from \(D^4\) to \((2D)^4\) at the same coupling. In each of the four boxes **before** a doubling take the axis to double as time, and use the opposite spatial faces at times \(0,D/2\). Put \(K_0=1+6\beta\). Assume
\[
 (12\pi)^2 K_0^3\exp\!\left(-\frac{D-4}{4eK_0}\right)\le1.
\]
This holds eventually if \(D\to\infty,\ \beta=O(\log D)\). It is an explicit sufficient size condition.

On each face use its three spatial coordinates. At \((0,0,i)\), \(0\le i<6\), take straight once-winding lines in directions one and two. Transport each pair together to the origin along direction three. Use the **first** pair with [anchor discriminant](trace-anchors.md) at least \(1/100\). Record its index, its three anchor numbers and the four measurements for every edge off a fixed spanning tree. If none qualifies, record one failure symbol. Use identical bins of width at most
\[
 \eta=\frac{1}{1500000\, b_1\max(1,\beta)},\qquad b_1=|E|-|V|+1
\]
on \([-1,1]\) for all real entries, applying the selection before rounding.

Let \(p_{ij}\) be the joint law of the two records under the normalized Wilson law on the box, and \(p_i,q_j\) their marginals. Set
\[
 H_{\rm rec}=\sum_{ij}\sqrt{p_{ij}p_i q_j}.
\]
If \(H_{\rm rec}\ge 1-1/7000\) on all four rectangles, then
\[
 16\log Z_\beta(D^4)-\log Z_\beta((2D)^4)\le1/100.
\]
The premise concerns a joint law of **whole records**, not separate loop marginals.

## Why it works

**CHECKED — controlling the failure symbol.** Here is a self-contained estimate using **CITED** SU(2) character orthogonality, Peter–Weyl and the dimension-\(d\) character \(\sin(d\theta)/\sin\theta\). Condition on all links except one straight line. No plaquette contains two of its links. Each conditional increment is independent, with density a translate of \(\exp(\kappa(\cos\theta-1))/Z_\kappa\), \(0\le\kappa\le6\beta\), by taking the norm of the sum of at most six quaternion staples. For Haar angle density \(2\sin^2\theta/\pi\), integration up to \(1/\sqrt{K_0}\) gives \(Z_\kappa\ge1/(12\pi K_0^{3/2})\), using \(\sin\theta\ge\theta/2\) and \(\exp(-1/2)>1/2\).

Pair adjacent phases of the character. For \(d\ge2\) at least \(2/3\) of its terms are paired, so \(|\chi_d|/d\le1-\sin^2\theta/3\). If \(\kappa\le1\), symmetry of \(\cos\theta\) and Haar mean \(E\sin^2\theta=3/4\) give \(E_\kappa\sin^2\theta\ge3/(4e)\) by pairing opposite cosines. For \(\kappa\ge1\), integrating the derivative of \(\sin^3\theta\,e^{\kappa\cos\theta}\) gives \(\kappa E_\kappa\sin^2\theta=3 E_\kappa\cos\theta\). The latter cosine mean increases by the variance derivative, and at one it is at least \(1/(4e)\) since \(x\sinh x\ge x^2\) and \(E_{\rm Haar}\cos^2\theta=1/4\).

Thus each nonconstant Fourier block has operator norm at most \(1-1/(4eK_0)\), and also at most \(\sqrt{12\pi K_0^{3/2}}/d\) by the density bound and orthogonality. Translations do not change either bound. Use the second on four increments, the first on the rest. Summing the inversion bound with multiplicity \(d^2\) and \(\sum_{d\ge2}d^{-2}\le1\) bounds the absolute deviation of the line density from one by \(\delta=(12\pi)^2 K_0^3\exp(-(D-4)/(4eK_0))\). In particular the density is at most two under the size condition. Conjugation by the fixed transport does not change this.

For fixed noncentral \(B\), a Haar \(A\) has squared imaginary projection onto the two-plane perpendicular to \(\mathrm{Im}B\) uniform on \([0,1]\) by the sphere law on \(S^3\). Thus the conditional probability of \(D_*<u\) is at most \(2u/|\mathrm{Im}B|^2\). Integrate the second line, whose density is also bounded by two, and use \(E_{\rm Haar}|\mathrm{Im}B|^{-2}=2\). This costs \(8u\). For an intersection with failures of other pairs, their indicator survives both conditional integrations because their tested links are disjoint. Repeat without assuming independence between pairs. Each face fails with probability at most \((8/100)^6\).

**CHECKED — rounding the two faces.** Write \(K(X,Y)\) for the half-period path integral with half of each endpoint spatial action included. Use Haar face measures \(dX,dY\). Time reflection and gluing give the opposite-face law \(J=K^2\,dX\,dY/Z\), \(Z=\int K^2\), and the doubled ratio \(R=\operatorname{Tr}((KK^*)^2)/Z^2\). For \(M\) the product of the marginals, write \(f=\sqrt{dJ/dM}\) and \(H=\int f\,dM\). Since \(H\) is the matrix element of \(K/\sqrt Z\) between the two unit square-root marginal densities, \(R\ge H^4\).

Factor \(K=\sqrt{w(X)w(Y)}L\) with \(w\) the spatial Boltzmann factor. The kernel is invariant under separate endpoint gauge transformations by change of variables on the temporal links. Inside one successful record bin choose the representatives given by [anchor reconstruction](trace-anchors.md). Tree links agree and every other link changes by at most \(3000\eta\). In \(L\) each endpoint spatial link occurs in just one adjacent temporal plaquette. Quaternion multiplication by units preserves distances. Thus changing one end in its bin changes \(\log L\) by at most \(a=3000\beta b_1\eta\), also after positive integration. In
\[
 f(X,Y)=\frac{\sqrt Z\,L(X,Y)}
 {\sqrt{\int L(X,y)^2 w(y)\,dy}\sqrt{\int L(x,Y)^2 w(x)\,dx}}
\]
the endpoint weights have cancelled. On each successful joint bin the oscillation of \(\log f\) is at most \(4a\le1/125\).

If \(0<m\le f\le B\) on a cell then \(E f^2\le(m+B)Ef-mB\). Completing the square gives \(Ef/\sqrt{Ef^2}\ge2\sqrt{mB}/(m+B)\). This is at least \(1-\log^2(B/m)/8\), since \(1-\mathrm{sech}(x)\le x^2/2\) by differentiation. Cell expectations are under conditional \(M\). The observed contribution uses the root mean square in place of the mean, so total rounding loss is at most \(8/10^6\). On cells with a failure symbol use Cauchy–Schwarz. Both \(J\) and \(M\) give their union mass at most \(2(8/100)^6<10^{-6}\). Consequently
\[
 H\ge H_{\rm rec}-9/10^6>1-1/6001
\]
under the premise. Each single-axis cost is \(-\log R\le-4\log H\le4/6000\). The four costs telescope with weights \(8,4,2,1\), giving the claim.

## Limits

**CHECKED.** [Lean arithmetic](../work/TraceFrame.lean) and [log](../work/TraceFrame.log) concern polynomial identities and cleared constants only. No integral or transfer estimate has been replayed in Lean. The error bound is independent of the cutoff, but precision must grow, and the number of possible records is exponential in spatial volume up to logarithmic factors in its exponent. For a coarser mesh and two-sided bounds, [prescribing two holonomies](pinned-trace-grid.md) is an alternative when the line error is smaller. The even-side premise is a sufficient restriction. It is not implied by an arbitrary lattice witness.

## Tried on

- **ARGUED — Yang–Mills (2026-12-28), worth testing, open.** The new part is a controlled, orientation-sensitive discretization. The unknown affinity still contains collective modes. First coarsen the records to one binary test per face. Coarsening increases affinity by Cauchy–Schwarz. A single coarse affinity below \(6999/7000\) therefore refutes this sufficient test on that rectangle. For equal unbiased signs with correlation \(\rho\), the coarse value is \((\sqrt{1+\rho}+\sqrt{1-\rho})/2\). In particular \(|\rho|\ge1/25\) fails since its square is at most \(1-\rho^2/4\). Failure on one side does not exclude other physical sizes. U(1) fails the frame hypothesis identically. No estimate yet bounds the full-record dependence along a continuum family.
