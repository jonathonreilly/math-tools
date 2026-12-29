---
name: Recovering the orientation of an SU(2) slice from pair traces
does: Bound the error in a doubled Wilson partition ratio caused by discarding the handedness of a family of based loops.
use_when: A pair Gram matrix gives at most two gauge orbits and the underlying law makes short loops nearly flat.
kind: decay-and-gaps
field: Lattice gauge theory, inspired by group theory and graph spectra
status: claimed
checked: CHECKED (Codex) by hand on the finite torus. The Lean file covers selected algebra and constants only. No independent review of the probability or operator arguments.
source: https://github.com/SalienceCassandra/palomar-dihedral-covers/blob/f54c76628698e21604709b420d220d5e8d77deaf/paper/DihedralCovers.pdf pp. 5–6, §§4–5 for the dihedral inspiration only. The Wilson argument below is a separate derivation in this entry.
found: 2026-12-28
---

## Statement

ARGUED new application. The source proves a dihedral reconstruction theorem. The following Wilson estimate is my own claim. Related library methods are joint plaquette tails from convolution order and recovery from cut labels.

Take a periodic four-dimensional hypercubic lattice of periods $X,Y,Z,n\ge3$, independent Haar probability as reference and one factor $e^{-\beta(1-\operatorname{Re} U_p)}$ per geometric plaquette. Use unit quaternions, so $\operatorname{Re}$ means half the fundamental trace. Assume $\beta\ge32$ and $X-1\ge6\beta+4$. Set
$$m=\lfloor Y/2\rfloor\lfloor Z/2\rfloor,\qquad \epsilon=(8/9)^m.$$

On a slice perpendicular to the last axis use the spanning tree below. The label $L$ consists of the half-traces of the based chord loops and of their pair products. There is a deterministic choice of one gauge orbit per label with probability of error at most $\epsilon$ under the Wilson slice marginal.

For even $n$, let $\xi$ be the law of $L$ under **reference** slice Haar measure. Let $f$ be the density relative to $\xi\otimes\xi$ of the two labels at times $0,n/2$ in the **Wilson** law on the shorter torus. Write $F(i,j)=\sqrt{f(i,j)}$ for the entrywise square root, acting on $L^2(\xi)$, and $Z_n$ for the partition function at fixed spatial periods. Then
$$Q-4\sqrt{2\epsilon}\ \le\ P=\frac{Z_{2n}}{Z_n^2}\ \le\ Q=\operatorname{Tr}(F^4)\ \le\ 1.$$
Only the error of dropping the orientation has been estimated. $Q$ can still be far from one.


## Why it works

**1. Arrange local tests of the same bit.** CHECKED. Take any tree in the plane $x=0$, rooted at the origin. Attach the straight positive $x$ paths of length $k=X-1$ from the plane at every transverse site. At $x=k$ mark the $yz$ squares with lower corners $(2i,2j)$, $0\le i<\lfloor Y/2\rfloor$, $0\le j<\lfloor Z/2\rfloor$. In each square number the corners $0,1,2,3$ in the order $+y,+z,-y,-z$. Remove the last $x$ edge of leaf 3, attaching it to 0 by the $z$ edge instead. These disjoint leaf moves preserve the tree.

Set the tree links to one. Equivalently, for any oriented edge $uv$ take $H_{uv}=P_u U_{uv}P_v^{-1}$ with $P_u$ the root-to-$u$ tree product. The remaining freedom is simultaneous conjugation. Write each positively oriented chord as $(a_i,v_i)$. The label gives $a_i$ and $v_i\cdot v_j=a_i a_j-\operatorname{Re}(H_iH_j)$. The Gram matrix fixes the vectors up to O(3), while conjugation realizes SO(3). Below rank three there is one orbit. Otherwise the second orbit inverts every chord. A measurable representative follows by taking the first independent vectors in order and using positive successive pivots. In fact one needs only the singles and the products against at most three previously chosen pivots per chord, since a new squared residual is determined by these inner products.

On a marked square let $A,B,C$ be the first three directed links in tree gauge. The last is one. The alternative inverts even a chord traversed backwards. The two defects are
$$d=1-\operatorname{Re}(ABC),\qquad d'=1-\operatorname{Re}(BAC)$$
by inversion and cyclicity. With $D=|\operatorname{Im} A\times\operatorname{Im} B|^2$,
$$4D=|(AB-BA)C|^2\le2(|ABC-1|^2+|BAC-1|^2)=4(d+d').$$
CHECKED independently by a sum of squares. If $A=(a,x), B=(b,y), C=(c,z)$, then
$$d+d'-D=(ab-x\cdot y-c)^2+\|ay+bx+z\|^2.$$
The polynomial identity before imposing unit norms is Lean theorem $\,\mathrm{PaperChecks.defect\_identity}$.
Choose the smaller sum of marked defects, with fixed tie breaking. On any error $\sum D\le2\sum d$, with $d$ always the true defect.

**2. Randomize the commutator without touching the true defects.** CHECKED. In the original, unfixed configuration condition on everything except the straight $x$ arms ending at corners 0 and 2 of every mark. No two exposed links lie on one plaquette. Parallel links in a plaquette would need the same $x$ step and transverse nearest-neighbor sites. The selected sites have both coordinates even or both odd, with the final coordinate value unused in any odd period. Thus periodic wrap creates no exception. The exposed links are conditionally independent. The $d$'s are fixed since they involve only original $y,z$ links. Each $A$ uses one fresh arm at 0, each $B$ another at 2, with the arm at 1 fixed. All these $A,B$ are therefore conditionally independent. No such assertion is needed for $C$.

For each fresh link the six incident plaquette terms give a linear functional of its four coordinates of norm $\kappa\le6\beta$. After translation its law on $S^3$ has density proportional to $e^{\kappa a}$, $a$ the real part. Put $s=\mathbb E(1-a^2)/3$. Integration of the derivative of $a(1-a^2)^{3/2}e^{\kappa a}$ on $[-1,1]$, using scalar Haar density proportional to $\sqrt{1-a^2}$, gives
$$4\mathbb E a^2=1+\kappa\mathbb E[a(1-a^2)],\qquad (\kappa+4)^{-1}\le s\le1/4.$$
Indeed the last expectation is nonnegative by pairing $a,-a$ and at most $3s$. The link second moment matrix is $sI_4+(1-4s)uu^\top$ for a unit axis $u$. Multiplication on either side by a fixed unit quaternion and inversion act orthogonally. In a product, conditional on the old value $x$, the new axial term has direction $xu$. Right multiplication by $u$ rotates the old moment matrix. Induction gives a product moment of the form $(1-\ell)I_4/4+\ell ww^\top$ with
$$0\le\ell=\prod_j(1-4s_j)\le e^{-4k/(6\beta+4)}\le e^{-4}<1/32.$$
Each imaginary second moment matrix dominates $(31/128)I_3$. For fixed $v$ the quadratic form of $|v\times w|^2$ in $w$ has trace $2|v|^2$. Independence now gives $\mathbb E D\ge6(31/128)^2\ge7/20$. Since $D\in[0,1]$, the chord bound on $e^{-D}$ gives $\mathbb E e^{-D}\le1-(1-e^{-1})7/20\le25/32$. Here $e>8/3$ suffices. All these estimates are conditional. Exponential Markov and removal of the conditioning yield
$$\Pr(\text{error})\le (25/32)^m\,\mathbb E e^{2\sum d}.$$
The same upper bound applies to $\mathbb E e^{2\sum d-\sum D}$, which is useful when a strict score margin is needed after rounding.

**3. Pay for the marked plaquettes.** CHECKED. Use $y$ temporarily as the transfer direction. The exponential moment reduces $\beta$ to $\beta-2$ on the marked crossing plaquettes. For $0<c\le b$ the convolution kernels on unit quaternions satisfy the positive operator order
$$0\preceq K_c\preceq(b/c)^2 K_b,\qquad K_b(u,v)=e^{-b|u-v|^2/2}.$$
Indeed the Gaussian on $\mathbb R^4$ has Fourier probability density $(2\pi b)^{-2}e^{-|\omega|^2/(2b)}$. The ordered densities give ordered quadratic forms by integrating squared Fourier sums, also on restriction to the sphere.

A step is the tensor product of these kernels on tangential links, averaged over gauge transformations on the far slice, between multipliers by the square root of the within-slice weight. This follows by integrating the $y$ links, one gauge variable per site. The average is an orthogonal projection commuting with every such tensor product since simultaneous left and right translations preserve distance on each link. Thus each modified step $T_j$ with $m_j$ marks satisfies
$$0\preceq T_j\preceq(\beta/(\beta-2))^{2m_j}T$$
for the unmodified step $T$. All are Hilbert–Schmidt. The periodic integral is a trace of the cyclic product. CITED standard eigenvalue min–max and Schatten Hölder give
$$\operatorname{Tr}\prod_{j=1}^{Y}T_j\le\prod_{j=1}^{Y}\|T_j\|_{S_Y}\le(\beta/(\beta-2))^{2m}\operatorname{Tr}T^Y.$$
This avoids assuming commutativity of successive steps. For even $Y$ one can instead alternate the same modified step $S$ with $T$ and compare eigenvalues of $T^{1/2}ST^{1/2}$ to those of a multiple of $T^2$. Hence the probability is at most $[(25/32)(16/15)^2]^m=(8/9)^m$.

**4. Transfer the decoder error to purity.** CHECKED. Return to the last axis, with step $R$. The symmetric nonnegative kernel $q=R^{n/2}/\sqrt{Z_n}$ descends to orbits on both sides because of the gauge projection. Use Haar pushed to orbits as measure $\mu$. The opposite slices have density $q^2$ pointwise under $\mu^2$, by integrating the two disjoint half cylinders. Thus $\|q\|_{S_2}=1$ and $P=\operatorname{Tr}(q^4)$. Here and below operator powers mean integration, unlike a pointwise square.

At fixed labels on a cycle of four vertices, use independent draws from the corresponding conditional Haar fibres. The integral of the four edge kernels is at most the product of their four $L^2$ norms, by Cauchy–Schwarz first at opposite vertices and then at the two remaining vertices. Those norms are $F$ on the four edges. Integration gives $P\le Q$, valid for any measurable coarsening on standard Borel spaces. Also $\|F\|_{S_2}=1$.

Let $G$ be the set of orbits selected by the decoder. Restrict both ends of $q$ to $G$, giving $q_g$. Let $F_g$ be the square root of the corresponding pushed density without renormalizing. On a fibre $i$ write $a_i$ for its conditional Haar mass in $G$ and $x_i$ for the chosen orbit. Then $F_g(i,j)=\sqrt{a_i}\,q(x_i,x_j)\sqrt{a_j}$, so the cycle integrals of $F_g$ and $q_g$ are identical. The latter is at most $P$ by nonnegativity. The two endpoint Wilson error probabilities give
$$\|F-F_g\|_{S_2}^2\le\int(F^2-F_g^2)\,d\xi^2=1-\|q_g\|_{S_2}^2\le2\epsilon,$$
where the integrand uses pointwise squares. Telescoping the four factors and bounding each trace by the product of Hilbert–Schmidt norms gives $Q-P\le4\sqrt{2\epsilon}$.


## Limits

ARGUED. This resolves one bit with an area exponent. The remaining continuous data still carry essentially every degree of freedom of a gauge orbit. No bound on their long-distance dependence follows. Large $X/\beta$ is needed here, and the opposite-slice interpretation uses even $n$. For U(1) the commutator vanishes identically. Inversion preserves the action and, for real-part labels, exchanges distinct typical orbits with equal weight. The decoder argument fails there. This distinction alone gives no mass gap.


## Tried on

- Yang–Mills (2026-12-28) — CHECKED reduction for even cubic side $D\ge6\beta+5$, $\beta\ge32$. Double one axis at a time, computing $Q_j$ on the four shorter rectangles before each doubling. Put $\zeta=4\sqrt2(8/9)^{D^2/8}$. The four $P_j$ lie in $[Q_j-\zeta,Q_j]$. Telescoping gives $16\log Z(D)-\log Z(2D)=-\sum_{j=1}^4 2^{4-j}\log P_j$. Since $\zeta<1/4000$, all $Q_j\ge3999/4000$ would suffice by $15\log(2000/1999)\le15/1999<1/100$. For the error constant use $D\ge32$, $(8/9)^6<1/2$ and $8/2^{16}<1/4000$. ARGUED open — no such lower bounds on the $Q_j$ are proved.
- Fast rejection (2026-12-28) — CHECKED. For any one binary event in the first slice label form its opposite-slice joint probabilities $p_{ab}$ on the cube. Further coarsening gives $P_1\le1-2(\sqrt{p_{00}p_{11}}-\sqrt{p_{01}p_{10}})^2$ by the two-by-two determinant identity for the entrywise square root matrix. Absolute difference at least $1/40$ forces the weighted first term alone above $1/100$ since $-\log(1-t)>t$ for $0<t<1$. This kills that box size at that coupling. Rejecting a whole family requires the corresponding quantifiers.
