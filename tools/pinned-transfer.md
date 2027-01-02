---
name: Forcing noncommuting plaquettes in every slab at small trace cost
does: Replace the Wilson transfer by a positive transfer with a deterministic lower bound on the spatial adjoint Laplacian and an explicit two-sided trace error.
use_when: An estimate requires a quantitative exclusion of reducible connections on every slice and must survive a thermodynamic limit.
kind: decay-and-gaps
field: Lattice gauge theory
status: conditional
checked: Codex derived the slice constraints, trace comparison, deterministic coercivity and Hessian obstruction by hand. Lean checked the word identity, quaternion and angular polynomials, finite weighted implication and constants. The physical spectral estimate is open.
source: https://arxiv.org/pdf/2612.36602v1 Appendix A p. 5 motivates equal weights under restrictions. The Wilson result here combines LIBRARY line-holonomy-2026-12-25-b02 §§4–5 of its statement and plaquette-pinning, Why it works. No source paper claims this result.
found: 2026-12-28
---

## Statement

CHECKED by hand. Use periodic four-dimensional SU(2), Haar probability per link, action \(\beta(1-\Re U_p)\) per geometric plaquette, \(\Re g=\mathrm{tr}(g)/2\), \(\beta\ge0\). Let \(T\) be the Wilson transfer with gauge projection, half spatial action at either end and integrated temporal links. Let the spatial sides be \(n_1\ge4m,\ n_2,n_3\ge3\) with integer \(m\ge4\). Set
\[
 K=4+12\beta,\quad B=(3\pi e/4)K^{3/2},\quad
 r=1-1/(75K^2),\qquad \delta=B^4r^{m-4}<1.
\]
There is an explicit gauge-invariant slice weight \(w\), taking only \(0,2^M\) for \(M=\lfloor n_1/(4m)\rfloor\lfloor n_2/2\rfloor n_3\), such that \(T_*=\sqrt w\,T\sqrt w\) is positive and for every integer \(d\ge3\)
\[
 (1-\delta)^{dM}\le \frac{\operatorname{Tr}(T_*^d)}{\operatorname{Tr}(T^d)}
 \le (1+\delta)^{dM}.
\]
On **every** slice with \(w>0\), for every adjoint vector field \(\xi\) on spatial sites,
\[
 \sum_z|\xi_z|^2\le816m^2\sum_z\sum_{i=1}^3
 |\xi_z-\operatorname{Ad}(U_{z,i})\xi_{z+e_i}|^2 .
\]
This last inequality concerns a test field on a fixed configuration.

**Construction.** At each third coordinate partition direction 2 into bands of width two, putting any leftover row into the last band. Split direction 1 into intervals of \(4m\) vertices, putting any extra vertices in the last interval. In the first row of each resulting rectangle take the first \(4m\) consecutive forward edges, in \(m\) quartets \(x,u,v,y\). The final \(y\) can end in the next rectangle. Replace \(u,v\) individually by three-edge detours \(C,E\) through the second row around the adjacent squares. Define
\[
 P=xCv,\quad Q=uEy,\quad s=C^{-1}u,\quad t=vE^{-1}.
\]
The loops \(s,t\) are based at the middle vertex. For this quartet
\[
 xuvy=P E^{-1}(t^{-1}s t s^{-1})C^{-1} Q.
\]
Let \(H\) be the ordered product of the \(m\) left sides and \(F\) the ordered product of the right sides **with all commutators removed**. In each rectangle require \(\Re(HF^{-1})\le0\). Multiply the indicators times two, one factor per rectangle, to obtain \(w\). Both transports have the same endpoints, so the test is gauge invariant.

## Why it works

**Trace calculation.** Fix all links except those on one run of \(4m\) edges. No two on this run share a plaquette. The conditional laws are independent and proportional to exponentials of real linear functions of quaternion coordinates with coefficient norms at most \(6\beta\). Change variables in each quartet to \(P,Q,s,t\). Haar measure is preserved by successive translations and inversions. At fixed \(P,Q\), \(x=P v^{-1} C^{-1},\ y=E^{-1}u^{-1}Q\). The \(s,t\) are independent translates of central tilts \(e^{\kappa\Re g}\) with \(0\le\kappa\le12\beta\), since each receives two linear terms. The connectors are exterior. Now \(F\) is fixed.

CITED crossed estimate from LIBRARY line-holonomy-2026-12-25-b02, restated with its argument here. For such independent \(s,t\), in any irreducible unitary representation \(\rho\) of dimension \(l\ge2\),
\[
 \|\mathbb E\,\rho(t^{-1}s t s^{-1})\|\le\min(r,B/l).
\]
To see this, bound the integral operator \(J f(t)=\mathbb E_s\rho(st)f(s)\) between the two probability \(L^2\) spaces. Input \(\rho(s^{-1})a\) and output pairing with \(\rho(t)b\) give the claim. Translate \(s\) on the left and \(t\) on the right to remove shifts by constant unitaries. Each density is at most \(B\) by integrating the Haar scalar density at \(1-\Re g\le1/K\). At Haar, the kernel of \(JJ^*\) is \(\chi_l(tt'^{-1})I/l\) by Schur orthogonality, a projection divided by \(l^2\). The density change costs at most \(B\) in norm.

For clarity, the dimension-independent bound uses \(X(h)=\mathbb E_s\rho(shs^{-1})\) for the central laws. The kernel of \(JJ^*\) is \(X(tt'^{-1})\). Triangle in \(L^2(t)\) and Cauchy in \(t'\) give
\[
 \|J\|^4\le\mathbb E_{t'}\|\mathbb E_t X(tt'^{-1})^*X(tt'^{-1})\|.
\]
If the tilt of \(t\) has parameter \(\kappa\), put \(Z_a=\int e^{-a(1-\Re g)}dg\) and let \(\mu_a\) be the normalized law. For fixed \(t'\) the law of \(h=tt'^{-1}\) dominates \(b(t')\mu_{2\kappa}\), where \(b(t')=Z_{2\kappa}e^{-2\kappa(1-\Re t')}/Z_\kappa\), by the squared chord triangle bound. The mean of \(b\) is \(Z_{2\kappa}Z_{3\kappa}/Z_\kappa^2\ge6^{-3/2}\ge1/15\) by scaling \(1-\Re g\) in the Haar integral.

On that central component the matrix average is scalar. Its normalized trace is the mean normalized character of a commutator of independent \(h^{-1}\) and \(s^{-1}s'\), with \(s'\) an independent copy. For a central variable \(g\) write \(a_g=\mathbb E|\Im g|^2\). The tilt of parameter \(\lambda\) has \(3/(4+\lambda)\le a_g\le3/4\) by integrating the derivative of \(z(1-z^2)^{3/2}e^{\lambda z}\) and pairing signs. Thus \(a_h\ge3/(2K)\) and \(a_{s^{-1}s'}=2a_s-4a_s^2/3\ge2/K\). Given scalar parts, put \(A=|\Im h|^2|\Im(s^{-1}s')|^2\). The commutator scalar is \(1-2A(1-z^2)\) with \(z\) uniform on \([-1,1]\), so its expected squared imaginary length is \(4(10A-8A^2)/15\ge8A/15\). Pairing consecutive SU(2) character phases, with one triple if needed, bounds \(|\chi_l(g)|/l\le1-|\Im g|^2/2\). The complementary measure costs at most its mass. Hence \(\|J\|^4\le1-4/(75K^2)\), giving the displayed estimate.

Independence across quartets and the fixed connectors give a density error at most \(\sum_{l\ge2} l^2\min(r,B/l)^m\le\delta\) by Peter–Weyl, spending four factors on summability. The prescribed hemisphere has Haar mass \(1/2\). Each doubled indicator therefore has conditional expectation in \([1-\delta,1+\delta]\), even at fixed \(P,Q\). Other indicators use none of this run's edges. Peel them off successively by conditional expectation, including adjacent time slices. The cycle integral gives the trace comparison. Positivity follows from the usual transfer factorization and sandwiching by a bounded multiplier. In that factorization the temporal-gauge kernel is a product of positive kernels \(e^{\beta X\cdot Y}\) on quaternion links, times positive weights at both ends. Spatial gauge averaging is a commuting orthogonal projection.

**Deterministic floor.** In one rectangle write \(h_j=|\Im s_j\times\Im t_j|\). Telescoping \(H-F\) gives \(\sqrt2\le |H-F|\le2\sum_j h_j\) and hence \(\sum_j h_j^2\ge1/(2m)\). At center \(c_j\) the two squared adjoint displacements sum to at least \(2h_j^2|\xi_{c_j}|^2\). Indeed for unit \(a\) they sum to four times the squared lengths of the two imaginary parts projected perpendicular to \(a\), and the squared cross product is at most twice that sum of projected squares. Each square displacement costs at most four times the sum of its four edge energies. Any internal edge is used at most twice, so \(\sum_j h_j^2|\xi_{c_j}|^2\le4E\), with \(E\) the rectangle's internal edge energy. Every vertex \(z\) reaches each center in at most \(9m\) internal steps. Thus \(|\xi_z|^2\le2|\xi_{c_j}|^2+18mE\). Average with weights \(h_j^2\) to obtain \(34mE\), then sum over at most \(24m\) vertices and over disjoint rectangles.

**Independent algebra check.** For imaginary parts \(a,b\) and a test vector \(z\), write \(P'=a\times z,\ Q'=b\times z\). Then
\[
 (|a|^2+|b|^2)(|P'|^2+|Q'|^2)-|a\times b|^2|z|^2
 =\sum_{i=1}^3 |a_iP'+b_iQ'|^2 + (z\cdot(a\times b))^2 .
\]
The coefficient \(|a|^2+|b|^2\) is at most two. For a unit quaternion \(s\) with imaginary part \(a\), \(|\operatorname{Ad}_s z-z|=|sz-zs|=2|P'|\). These identities yield the center bound even when one axis degenerates. [Geometry.lean](../work/2026-12-23/b12/Geometry.lean) checks the sum of squares, norm multiplication and commutator difference in coordinates. It also checks the angular polynomial after separating \(3z^2-1\) and \(5z^4-1\) for a scalar angle cosine \(z\). Both terms integrate to zero under the uniform law on \([-1,1]\).

## Limits

[Slabs.lean](../work/2026-12-23/b12/Slabs.lean) checks the ordered word cancellation for an abstract multiplication with inverse laws. It verifies the finite weighted sum from the three hypotheses on weight mass, weighted center cost and pointwise path comparison through the factor \(816\), with denominators cleared. The real inequality follows directly by the displayed derivation. The assignment of lattice edges, integration, the operator estimates and the Wilson interpretation are hand arguments.

CHECKED the abelian version has \(H=F\) identically, so its weight vanishes. The adjoint floor does not directly control neutral modes or the Hessian of the action. Indeed choose any admissible slice, repeat it in time, put all temporal links at identity except one at \(-I\). Vary that link along \(-e^{it}\) in a circle subgroup. The six temporal plaquettes through it give action \(6\beta(1+\cos t)\) with second derivative \(-6\beta\) at zero. The slice constraints remain unchanged. A uniform positive Hessian argument fails even on the restricted ensemble.

## Tried on

- Yang–Mills (2026-12-28) — CHECKED reduction. At each of the four successive doublings use the appropriate spatial shape and let \(M_j\) be its rectangle count. For \(d=D,2D\) use the **same** modified transfer within a doubling. Replacing \(2\log\operatorname{Tr}T^D-\log\operatorname{Tr}T^{2D}\) by its modified version costs at most \(2DM_j\log((1+\delta)/(1-\delta))\). Sum with weights \(8,4,2,1\). The total error is at most \(240D^4\log((1+\delta)/(1-\delta))\). Taking \(m=4+\lceil75K^2(4\log B+8\log D)\rceil\) gives \(\delta\le D^{-8}\), and \(4m\le D\) eventually when \(\beta=O(\log D)\). A fixed margin below \(1/100\) for the modified sum would suffice on the required meshes. No such bound was obtained.
- ARGUED next test — on a fixed physical slab seek a coercive estimate for the gauge-invariant transfer response after eliminating the transported adjoint variables. Check for a zero-cost periodic neutral mode before using [boundary storage](boundary-storage.md). A bound on the test Laplacian alone cannot pass this test. The vanishing trace cost was derived without a gap hypothesis.
