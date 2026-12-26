# What one adjoint measurement can rule out

**ARGUED · A proposed test for an SU(2) transfer estimate.** This is a deduction prompted by [projection compensation](../../../tools/projection-compensation.md) and [private witnesses](../../../tools/singleton-witnesses.md). Neither manuscript contains a Yang–Mills theorem. The physical comparison in the last section is open.

## A one-group calculation

**CHECKED by hand, with the polynomial step in Lean.** Let $\mu$ be a conjugation-invariant probability on $\mathrm{SU}(2)$. Let $K$ average left translations on $L^2$ for Haar probability and let $E$ be projection onto constants. With eigenvalues $e^{\pm i\theta}$ write $c=\tfrac12\operatorname{tr}g=\cos\theta$ and put
$$\Delta=\int(1-c^2)\,d\mu(g).$$
Then
$$\left|1-\frac43\Delta\right|\ \le\ \|K-E\|\ \le\ 1-\frac12\Delta.$$
Thus a family of these averages contracts all nonconstant functions uniformly **if and only if** its $\Delta$ is bounded below by a positive constant. The upper bound also holds with $K=\int U(g)d\mu$ for a continuous unitary action and $E$ its invariant projection. The lower bound needs an adjoint summand.

**CITED · Standard ingredients.** Schur's lemma, density of matrix coefficients for a compact group and the SU(2) symmetric-power description. One way to see the requisite completeness is to use homogeneous polynomials of degree $n$ in two variables. The diagonal torus separates their $n+1$ monomials and the two complexified infinitesimal off-diagonal operators connect adjacent monomials, proving irreducibility. Products of defining matrix entries span a dense algebra on the group by Stone–Weierstrass, since the conjugate entries are signed entries. Tensoring the defining representation with degree $n$ splits into degrees $n+1$ and $n-1$ for $n\ge1$, by multiplication and its kernel obtained by inserting the alternating tensor. This accounts for the dense algebra. For other continuous unitary actions the same bounds follow by decomposing into compact-group isotypes, or by applying the regular bound to the vector-valued function $g\mapsto U(g)^{-1}v$.

**CHECKED.** Conjugation invariance makes the averaged matrix scalar on each irreducible, by commutation. Its scalar is the integral of the real normalized trace. In dimension $d$ this trace at $g$ is
$$\frac1d\sum_{j=0}^{d-1}\cos((d-1-2j)\theta).$$
For $d=3$ this is $(4c^2-1)/3$. To bound every $d\ge2$, partition consecutive terms into pairs and at most one triple. A pair is $2c$ times the cosine at its midpoint, so its absolute average is at most $|c|\le(1+c^2)/2$. A triple is $(4c^2-1)$ times its middle cosine, and $2|4c^2-1|\le3(1+c^2)$ for $0\le c^2\le1$. Summing and integrating proves the bounds. The coefficient $1/2$ in the upper estimate cannot be increased uniformly. Use the dimension-two mode on classes with $\theta\to0$, for which $(1-\cos\theta)/\sin^2\theta\to1/2$.

[Lean source](../../../work/openai/b00/Spin.lean) and receipt prove the finite-sum inequality for arbitrary $d\ge2$ from the bounded sequence and addition recurrence in a linearly ordered commutative ring. Use $x_j=\cos((d-1-j)\theta)$ and its negative, start at zero and take every other term. The kernel proof uses the standard Lean axioms listed in the receipt. The identification with cosines, the representation argument, integration and physical comparison are outside that formalization.

## Fast tests on holonomies

**CHECKED.** Use a pair of closed holonomies $g,h$ based at the same point and set $W=ghg^{-1}h^{-1}$. Simultaneous conjugation invariance of the pair implies centrality of the law of $W$. For SU(2), $\Delta(W)=\tfrac34(1-\mathbb E[\chi_3(W)/3])$ with $\chi_3$ the adjoint character. This measures escape from **both** central elements. For U(1) every such commutator is the identity.

* If $g,h$ are independent Haar variables then $\mathbb E[\chi_d(W)/d]=1/d^2$. Averaging the conjugate of $h$ first gives $(\chi_d(h)/d)I$, then character orthogonality gives the result. Here $\Delta=9/16$ and the exact centered norm is $1/4$.
* If $h=g$ with a Haar marginal then $W=I$ and $\Delta=0$. Separate Haar marginals cannot serve as a mixing test. If either input concentrates near the identity, compactness and continuity likewise give $\Delta\to0$. This rules out such a choice of scale.
* If the law is confined to a fixed diagonal subgroup, $\Delta$ can equal one while the adjoint axis stays invariant. For instance take the two inverse elements with angle $\pi/2$ with equal probabilities. This law is not central. Conditioning on an exterior can leave precisely this defect.
* Two simultaneous left updates by the **same** Haar element on two independent group coordinates preserve every function of their relative product $x^{-1}y$. Both one-coordinate tests are perfect. This rules out treating an averaged one-link gain as a block gain.

## A sufficient physical comparison and its missing premise

**CHECKED conditional implication.** Work in one identified phase, with physical time $\tau>0$, $H\ge0$, $H\Omega=0$, $\|\Omega\|=1$, and $T=e^{-\tau H}$. For each of finitely many blocks $B$, take commuting continuous unitary SU(2) actions **within** the block that fix $\Omega$. Let $E_B$ be the product of their Haar projections. Let $K_B$ be the product of their central averages, each with $\Delta\ge\delta>0$. The commuting projections split the space by which actions are invariant. Outside the common invariant part at least one factor has norm at most $1-\delta/2$, while all others have norm at most one. Thus $I-K_B\succeq(\delta/2)(I-E_B)$, independently of the number of factors. This step uses the product structure.

Suppose for weights $w_B\ge0$ and constants $a,b>0$ one proves, on the same space,
$$I-T\succeq a\sum_B w_B(I-K_B),\qquad
A=\sum_B w_B(I-E_B),\quad A^2\succeq bA,\quad\ker A=\mathbb C\Omega.$$
The spectral theorem gives $A\succeq b(I-|\Omega\rangle\langle\Omega|)$ and hence $T|_{\Omega^\perp}\preceq(1-ab\delta/2)I$. If $0<ab\delta/2<1$ and there are nonzero excitations this yields a gap at least $-\log(1-ab\delta/2)/\tau$. For a cutoff argument one must recover these bounds on a dense set of full physical states in the same limiting construction, with uniform constants at that physical time. A local sampler with unrelated time units cannot supply the first inequality.

**ARGUED · First experiment.** On one coarse block retain the boundary data. Check whether the proposed action and its Haar projection actually act on physical states. Ordinary left translation of one link need not preserve the Gauss constraint or the interacting measure. Compute the worst conditional adjoint deficit, including the representation multiplicities paired across the boundary. Look for a surviving relative mode with zero paying energy. An exceptional exterior may force a weighted comparison instead of a worst-case estimate. Then test the first form inequality on those same modes. A vanishing ratio of physical energy to the proposed block cost kills the comparison even with an excellent commutator law. None of the slab factorization, the two uniform form estimates or the required continuum identification has been established here.

**CHECKED · Another rejection test.** For the [nonbacktracking estimate](../../../tools/nonbacktracking-compression.md), splitting a positive centered compression of norm $\lambda>0$ into $N\ge4$ identical pieces gives $a=\lambda/N$, $b=\lambda/\sqrt N$, $\rho=(N-1)\lambda/N$ by the off-diagonal all-ones matrix. Its optimized upper bound is $\lambda(1+2/[N(N-2)])$. Splitting alone cannot create a strict uniform margin if $\lambda\to1$. Any successful decomposition must exploit actual relations among different terms.
