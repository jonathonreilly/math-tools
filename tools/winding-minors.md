---
name: High-order cancellation in a doubled transfer trace
does: Turn rank-one Taylor agreement on one layer into a vanishing order proportional to the period.
use_when: A partition function is a cyclic integral and the first boundary-dependent term requires a closed loop.
kind: decay-and-gaps
field: Lattice gauge theory
status: claimed
checked: CHECKED derivation here. Lean checked the abstract product and trace algebra only. Haar and series arguments by hand.
source: https://hexagonmath.org/2612.08259v1 §2 motivates the question. The minor proof and coefficients below are derived here, outside that paper.
found: 2026-12-26
---

## Statement

**CHECKED here, not an assertion of the paper.** Let $\mu$ be a probability measure and $T_z(x,y)$ a bounded measurable kernel analytic in the sup norm near 0, with $T_0=1$. Define $Z_n$ by integrating the product of $n$ copies around a cycle against $\mu^{\otimes n}$. Suppose
$$T_z(x,y)=a_z(x)b_z(y)+z^g E_z(x,y)$$
for bounded sup-norm analytic factors and integer $g\ge1$. Then
$$2\log Z_n(z)-\log Z_{2n}(z)=O(z^{gn})$$
for every $n\ge1$, with branches zero at the origin. The constant may depend on the slice and $n$.

For pure four-dimensional SU(2) Wilson action on a periodic side-$D$ lattice with Haar probability on links and weight $\exp(z(\mathrm{tr}(U_p)/2-1))$ per unoriented plaquette, $\Phi_D=16\log Z_D-\log Z_{2D}$ vanishes to order at least $4D$ for $D\ge4$. For $D\ge5$ the first coefficient is exactly
$$[z^{4D}]\Phi_D=192D^3\,256^{-D}.$$

## Why it works

**CHECKED general proof.** Set $\Delta T(x,y;u,v)=T(x,u)T(y,v)-T(x,v)T(y,u)$. A rank-one kernel has zero minor, so $\Delta T_z=O(z^g)$. Expanding products and interchanging the two integration variables gives $\Delta(AB)=(\Delta A)(\Delta B)/2$ with convolution over the paired variables. Thus $\Delta(T_z^n)=O(z^{gn})$. Its integrated diagonal is $Z_n^2-Z_{2n}$. Divide by the analytic unit $Z_{2n}(z)$, whose constant term is one, then take $\log(1+\cdot)$. No positivity of the complex operator is needed.

**CHECKED Wilson specialization.** Double one direction at a time. Write a spatial slice as links $U_e$ on the transverse three-torus. With independent temporal links $h_x$, the cross-layer factor from $U$ to $V$ is
$$K_z(U,V)=\int\prod_{e=(x,y)}\exp\{z\,\mathrm{tr}(U_e h_y V_e^{-1} h_x^{-1})/2\}\,dh.$$
Assign within-slice weights to the left and include removed constants separately. A Taylor term supported on a forest of distinct edges integrates to a scalar by stripping leaves, including arbitrary powers on an edge. Indeed the leaf variable occurs on only one distinct edge and its plaquette holonomy is Haar conditionally on the rest. Equivalently subtract the Haar mean of each exponential before expanding over subsets. Every nonempty surviving subset then has minimum degree two. The slice girth is at least four. Thus through degree three $K_z$ is scalar, giving the required rank-one approximation. This proves the order claim by telescoping the four doublings.

For sides at least five, the only four-edge cycles are elementary squares. At degree four, each edge on a surviving square occurs once. Orient around it, using invariance of the trace under inversion. Haar orthogonality $\int h_{ij}\bar h_{kl}\,dh=\delta_{ik}\delta_{jl}/2$ at its four vertices and four half-traces give the kernel
$$Q(U,V)=2^{-8}\sum_p\mathrm{tr}(U_p)\mathrm{tr}(V_p).$$
CHECKED separately on one square by the eight unit quaternions in work/checks.py. After gauging three edges to the identity on each boundary, there are 64 pairs of remaining group elements in this test. Averaging the product over all $8^4$ temporal assignments reproduces the displayed kernel. The eight points $\{\pm1,\pm i,\pm j,\pm k\}$ have real second moments $I_4/4$, exact here since each temporal variable enters quadratically. The tested boundary pairs do not exhaust SU(2).

The functions in this sum have mean zero, norm one by character orthogonality, and are mutually orthogonal by integrating an edge appearing on only one square. The rank-one part at zero is the constant projector. Consequently $\Delta T_z/2$ at degree four is $1/256$ times the orthogonal projection onto the functions $(\mathrm{tr}(U_p)-\mathrm{tr}(V_p))/\sqrt 2$ in the **paired slice** variables. This follows by expanding the four linear terms of the minor. The integrated minor for $D$ steps therefore starts with $2(3V)256^{-D}z^{4D}$ for transverse volume $V$. Taking the log ratio leaves that coefficient unchanged. The four terms have $V=2^iD^3$ and weights $2^{3-i}$, $0\le i<4$. Each contributes $48D^3\,256^{-D}$. As a count check, a tube is specified by a time axis, one of three transverse plaquette planes and a transverse basepoint. There are $12D^3$ in the smaller torus, multiplied by 16 in the defect.

## Limits

At side four, straight winding cycles can also have length four. At side three even the order argument changes. This is a local Taylor result. It gives no uniform complex radius or gap.

**CHECKED scope of Lean.** The accompanying WilsonJets.lean proves the one-step factor, continuous Cauchy–Binet algebra for a linear functional, the resulting divisibility in a commutative ring with a half, and the four-axis arithmetic. For series use the indeterminate as $z$ and coefficientwise integration on admissible functions. The abstract total functional can be interpreted on finite sets or by linearly extending the integral from bounded measurable scalar functions before passing to series. The analytic interpretation, forest argument and leading projection are hand proofs.

## Tried on

- Yang–Mills (2026-12-26) — CHECKED. Use $m=4D$ in the relative Poisson estimate of fisher-distance. The fast test is the abelian theory. For U(1) with plaquette factor $\exp(z(\cos\theta_p-1))$, both orientations survive with factor $2^{-4}$ each. The coefficient is $384D^3\,16^{-D}$ by the same orthogonal projection calculation. Thus the coefficient distinguishes the groups, but the order alone does not. One still needs complex control along a calibrated physical family.

  **CHECKED obstruction for discs.** Suppose $D\ge5$, $p(0)=0$, $p$ holomorphic on the unit disc with $\Re p>-b$, $b>0$, and neither $Z_D\circ p$ nor $Z_{2D}\circ p$ vanishes. The real part of each analytic log divided by its physical lattice site count $j^4$ is at most $12b$, with constant term zero. CITED Carathéodory's coefficient estimate gives modulus at most $48b$ for every coefficient of their difference. At degree $4D$ the coefficient is $(12/D)(p'(0)/4)^{4D}$ for SU(2) and $(24/D)(p'(0)/2)^{4D}$ for U(1). Therefore
  $$|p'(0)|\le 4(4bD)^{1/(4D)}\quad\text{or}\quad |p'(0)|\le 2(2bD)^{1/(4D)},$$
  respectively. Setting $p(z)=Lz$, $b=L$, proves that one of the two boxes has a Fisher zero of modulus at most $4(16D)^{1/(4D-1)}$ for SU(2), or $2(4D)^{1/(4D-1)}$ for U(1). These are upper bounds for the nearest zero of the product. They give neither lower bounds nor a wall that separates the real endpoints.

- High-temperature finite-size effects (2026-12-26) — ARGUED test on a new model by looking for a nonconstant open-path integral at degree below the proposed girth. Matter fields can supply endpoints.
