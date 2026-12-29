---
name: Controlling a covariant Laplacian by nearby plaquettes
does: Convert bounded conditional link densities into a lower-tail bound on the spectral floor, then localize a Gaussian determinant.
use_when: Orthogonal transport along loops can detect all fiber directions but rare almost-reducible sites prevent a deterministic lower bound.
kind: decay-and-gaps
field: Random operators and lattice gauge theory
status: conditional
checked: Reader derived the probability, localization and heat arguments by hand. Lean 4.37.1 checks the finite loop energy implication and selected scalar bounds.
source: https://arxiv.org/pdf/2612.40867 §II (29)–(37) for the scalar determinant ingredient in paired-gaussian. The probability argument is a reader extension. See also LIBRARY/tools/line-holonomy.md, part 1.
found: 2026-12-26
---

## Statement

CHECKED by hand under the following hypotheses. On the four-dimensional periodic lattice of side $D$, take the SU(2) Wilson probability proportional to
$$\exp\!\left(\beta\sum_p \tfrac12\mathrm{Tr}\,U_p\right)\prod_e dU_e,\qquad \beta\ge0,$$
with Haar probabilities, one factor per positive link and one term per unoriented elementary square. Put $K=1+6\beta$. On the real adjoint fiber define
$$\langle u,A_Lu\rangle=\sum_{x}\sum_{i=1}^4\|u_x-\mathrm{Ad}(U_{x,i})u_{x+e_i}\|^2.$$
Use either $L=D$ or any integer multiple with periodically **repeated** data. The same event controls every such $L$. Write $\lambda_L=\min\mathrm{spec}\,A_L$. For integer $m\ge1$, $D\ge\max(3,2m)$ put $C_m=64m+8(m-1)^2$. Then
$$\Pr\{\text{some }\lambda_L<s\}\le D^4(2^{13}K^3 C_m s)^m,\qquad 0<s\le1/C_m.\tag{1}$$
For $m=8$ one may round $C_8$ up to 1024 with the corresponding range. In particular the integrals below exist almost surely.

Let $G_L(U)$ be the Gaussian integral with precision $A_L$ and Lebesgue measure, and $\Phi(U)=16\log G_D(U)-\log G_{2D}(U)$. Then
$$D\ge 2^{27}K^2\quad\Longrightarrow\quad \mathbb E_{\mathrm{Wilson},D}|\Phi|<1/200.\tag{2}$$
For $\beta=O(\log D)$ and any fixed $q>0,N>0$,
$$\mathbb E_{\mathrm{Wilson},D}\big(e^{q|\Phi|}-1\big)=O_{q,N}(D^{-N})\tag{3}$$
with the implicit constant also depending on the coupling bound. The random exponent is the **paired Gaussian** defect. Neither the action nor the sampling law includes a determinant tilt.

CHECKED generalization of (3). Take any compact connected group $G$, a continuous unitary representation $R$ of dimension $r\ge1$ for the plaquette action $\beta\,\Re\mathrm{Tr}\,R(U_p)/r$ in the exponent, and any continuous orthogonal representation $\rho$ on $\mathbb R^p$ with no nonzero invariant vector for the transports. For fixed representations and group, (3) still holds, allowing dependence on those data. In particular it holds for the adjoint action of a compact connected simple Lie group with a nonabelian simple Lie algebra, since its invariant subspace is the center of that Lie algebra. The explicit bound (2) uses SU(2).

## Why it works

**CHECKED · one pair.** Given all other links, a link is a unit quaternion with density proportional to $\exp(\kappa\Re(hU))$ for a unit quaternion $h$, $0\le\kappa\le6\beta$. Each of six staples contributes a real linear functional of norm one. Under Haar, $t=1-\Re(hU)$ has density $2\sqrt{t(2-t)}/\pi$ on $[0,2]$ by spherical slicing. Integrating $e^{-\kappa t}$ on $[0,1/K]$ gives at least $4/(3\pi e K^{3/2})$. Thus the conditional density is at most $9K^{3/2}$. This is the one-link calculation used in LIBRARY/tools/line-holonomy.md. The proof here only needs this maximum.

At $x$ take the positive squares in planes 12 and 34. Write $W_i$ for their adjoint holonomies based at $x$, and
$$b_x=\min_{\|v\|=1}\sum_{i=1}^2\|(I-W_i)v\|^2.$$
For $0<a\le1$, a maximal chordally $\sqrt a/2$-separated net on $S^2$ has size at most $64/a$ since disjoint caps of chord radius $\sqrt a/4$ have area fraction $a/64$. If $b_x<a$, a net point moves by at most $2\sqrt a$ under each rotation. Under Haar variation of a single edge of a square the transported point is uniform on the sphere. Its cap probability is $a$. For a prescribed net point the two events therefore cost at most $(9K^{3/2}a)^2$. To multiply the two bounds, condition out one edge used only by the first event, then one used only by the second. This works even when the two edges share a staple. The union bound gives $2^{13}K^3 a$.

**CHECKED · avoiding bad sites.** For each origin use centers $x+2je_1$, $0\le j<m$. These pairs use disjoint edge sets, including across the seam. For fixed net choices, the same successive conditioning works for all $2m$ square events. Sum over the net choices and over $D^4$ origins. Except on an event of probability at most $D^4(2^{13}K^3 a)^m$, every origin has a selected center $y$ with $b_y\ge a$.

Write $E=\langle u,A_Lu\rangle$. For one shape, telescoping around the square, applying Cauchy and summing over all bases gives $\sum_y\|(I-W_i(y))u_y\|^2\le16E$. Each fixed step uses every edge of its orientation once. A selected center has at most $m$ preimages. Transport from $x$ to its selected $y$ by at most $2(m-1)$ forward steps. Bounding the square of the sum by twice the two squares gives
$$a\|u\|^2\le 2m(2\cdot16)E+2a[2(m-1)]^2 E\le C_m E.$$
For the second term, extend the edge sum in Cauchy's bound to the maximum path length before summing over $x$. Selection repeats on every cover. Take $a=C_ms$ to prove (1).

**CHECKED · finite budget.** Take $\lambda=\lambda_{2D}$, which is no greater than $\lambda_D$ by restriction, and $\lambda_*=(256/D)^2$. With $m=8$ and the size in (2), (1) gives
$$\Pr(\lambda<y\lambda_*)\le\eta y^8,\quad 0<y\le1,\qquad
\eta=D^4(2^{39}K^3/D^2)^8\le1/4096.$$
The [paired Gaussian estimate](paired-gaussian.md) bounds short times up to $t_0=D^2/1024$ independently of the floor. At later times its absolute integrand against $dt/t$ is bounded by $(51/2)49^4 e^{-t\lambda/2}$. For $v=t\lambda_*/2$, integration of the lower tail gives
$$\mathbb E e^{-v\lambda/\lambda_*}\le e^{-v}+\eta\int_0^\infty v e^{-vy} y^8\,dy=e^{-v}+\eta\,8!/v^8.$$
The first term together with short times costs less than $1/250$. The extra term integrated from $v=32$ costs at most $\eta(51/2)49^4\,7!/32^8<\eta$. This proves (2). [Lean source](../work/2026-12-25/b11/Gaussian.lean) and log check the eight-center scalar combination and integer budgets. Probability, geometry, spectra and integration are hand proofs.

**CHECKED · a second determinant argument.** With $Q_L=I-A_L/16$, the edge triangle inequality gives $0\le Q_L\le(1-\lambda_L/16)I$. Thus
$$\log G_L=\tfrac32 L^4\log(2\pi/16)+\tfrac12\sum_{n\ge1}\mathrm{Tr}(Q_L^n)/n.$$
Truncating before $n=D$ leaves an error at most $24L^4 e^{-D\lambda_L/16}/(D\lambda_L)$ by the geometric series. All retained terms cancel on the paired cover. When $\lambda\ge D^{-1/2}$ this proves a superpolynomially small defect. The same truncation gives a local approximation on each single torus, without comparing its law to another one.

To control exponential moments on the complement one needs a logarithmic loss for very small $\lambda$. Again use the heat argument. The short cost is bounded absolutely. From $t_0$ to $2D^2$ use $(51/2)49^4$ integrated against $dt/t$, a constant independent of $D$. For $t\ge2D^2$, the free trace at $t/2$ is at most $(1+2/(e^4-1))^4<2$ by summing the sine bound over the four frequency coordinates. Integration then yields
$$|\Phi|\le C+51\log_+(1/(D^2\lambda))$$
for a universal $C$, since $\int_z^\infty e^{-v}dv/v\le1+\log_+(1/z)$. Put $s=D^{-1/2}$, $h=51q$. On $\{\lambda<s\}$, $e^{q|\Phi|}\le e^{qC}(s/\lambda)^h$. Integrating (1) there bounds its expectation on the event by
$$e^{qC}D^4(2^{13}K^3 C_m s)^m\left(1+\frac{h}{m-h}\right)$$
whenever $m>h$ and $s\le1/C_m$. Choose fixed $m>\max(h,2N+10)$, then take $D$ large. This proves (3) without interchanging the large-volume and small-eigenvalue limits.

**CHECKED · avoiding group-specific integration.** If single-link conditional densities are bounded by $H$ relative to Haar, then for any integer $l>p$ and $D\ge\max(3,l)$ put $B_l=l(2l+2)^2$. For $0<s\le1/B_l$ one has
$$\Pr\{\text{some }\lambda_L<s\}\le D^4\,5^p(6H)^l (B_l s)^{(l-p)/2}.\tag{4}$$

1. For a unit vector $v$ the Haar average of $\rho(g)v$ is invariant, hence zero. The orbit contains a point at distance at least one from $v$, since its mean squared distance from $v$ is two. Connectedness makes all intermediate distances attainable. At distances $0,3d,6d,\ldots\le1$ pick orbit points. Their radius-$d$ balls are disjoint and have equal orbit probability by transitivity. Thus $\Pr_{\rm Haar}(\|\rho(g)v-v\|\le d)\le 3d$ for $d>0$.
2. From each $x$ go $j$ steps along direction 1, traverse a positive square in plane 23 and return along the same stem, for $0\le j<l$. No stem touches any chosen square **edge**. Each loop has its own private edge and length at most $2l+2$. A net of chord radius $\sqrt a/2$ on the unit sphere has size at most $(5/\sqrt a)^p$ for $0<a\le1$ by packing ambient balls. If some unit vector has total squared displacement below $a$ over these loops, a net point moves by at most $2\sqrt a$ for every loop. Given all other links, the conditional probability for its private edge is at most $6H\sqrt a$ by step 1 and Haar invariance under translation and inversion. Condition successively and use the union bound. Otherwise, summing the loop telescoping inequalities over all origins gives $a\|u\|^2\le B_l E$. Taking $a=B_l s$ proves (4).
3. For the indicated action one can take $H=e(1+2K)^{2r^2}$. Give the matrices $R(g)$ their Hilbert–Schmidt distance divided by $\sqrt r$. They lie on a unit sphere in real dimension $2r^2$. A maximal $1/K$-separated set has at most $(1+2K)^{2r^2}$ points by packing and its $1/K$ balls cover. The inverse images of such balls have equal Haar mass by unitary invariance, even if $R$ has a kernel. The single-link log weight changes by at most $6\beta/K\le1$ in a ball about its maximum by the trace Cauchy inequality. Integrating there gives the density bound.
4. For fixed $p$ the heat proof multiplies the three-component estimates by $p/3$, replacing 51 in the logarithmic loss by $17p$. The coefficient 24 in the series tail becomes $8p$. At $s=D^{-1/2}$, (4) costs $D^{4-(l-p)/4}$ times at most a fixed power of $\log D$. Choose $(l-p)/2>\max(17pq,2N+10)$ and apply the previous integration with this exponent in place of $m$. This proves the stated extension.

**CHECKED in Lean.** [LoopBound.pinning](../work/2026-12-25/b11/Loops.lean) (log) proves the finite inequality in step 2 over a linearly ordered commutative ring. Enumerate all sites, use $l$ shapes, and pad each to $n=2l+2$ steps with zero increments. Set $u(x)$ in the theorem to the initial squared norm, $d_{ixj}$ to the distance between the initial vector and the vector transported back along the first $j$ steps, and $f_{ixj}$ to the norm of the edge error at that step. The theorem assumes zero initial distance, the one-step triangle bound, nonnegative terminal distance, $\sum_x f_{ixj}^2\le E$ and $a u(x)\le\sum_i d_{ixn}^2$. It proves $a\sum_xu(x)\le l\,n^2 E$, including the walk induction, Cauchy inequality and changes of summation order. The multiplicities in the code are sums of ones. Orthogonality, the fixed-step translation bijection and the probability of detection supply hypotheses by hand.

## Limits

CHECKED. The adjoint representation of U(1) fixes every vector, so the cap argument and the spectral claim both fail. A charged U(1) plane with no fixed vector passes (4). This difference concerns the chosen fiber. At a flat SU(2) background there are also constant modes in a commuting gauge. The estimate controls their neighborhoods in the stated probability law. A physical transfer gap would concern an entirely different operator. Even a strong lower tail for this test Laplacian says nothing by itself about neutral excitations.

CHECKED obstruction. In SU(2) set one link to $-I$ and all others to $I$. Perturb that link to $-\mathrm{diag}(e^{it},e^{-it})$. The six affected plaquettes contribute $6\beta(1+\cos t)$ to the usual action, of second derivative $-6\beta$ at zero. For $\beta>0$ this defeats uniform positive quadratic domination of the raw action at every background. It does not establish a lower bound on the probability of this configuration.

## Tried on

- **Yang–Mills (2026-12-26), CHECKED for an auxiliary determinant under the genuine small-box Wilson probability.** This removes a pointwise lower-floor assumption from the repeated-background test. ARGUED next test. Write out the actual quadratic form, ghosts, constraints and measure of a proposed integration step. Reject this use if the kinetic energy fails to dominate the transported differences or if a determinant tilt destroys the conditional bounds. Even with domination, the two independent Wilson integrals have different local terms and background laws. No cancellation of those terms has been shown.
- **Random magnetic operators (2026-12-26), ARGUED.** For other compact groups first check whether a fixed number of independent Haar rotations have a sufficiently small probability of a common almost-fixed vector. A trivial summand kills the test immediately.
- Yang-Mills mass gap (2026-12-29), row 2755, gpt-6.3-astra max, four sessions, author only, not checked. Worked out on the Wilson field, 2 trials. (1) Replace a test on a fixed axis by a small singular value of four quaternion normals. Integrate the corresponding belts under the squared gradient of an arbitrary slow mode using (1)–(4). Outcome: PROVED even for a root chosen by the gradient and a path chosen by the whole field. Conditional small probabilities by themselves do not justify this change of law. (2) Use both signs of the actual same-direction hopping matrix at diagonal scale six. Prove coercivity on boxes with a density of good trees, then cover the powers by finite propagation and (4). Outcome: PROVED stretched exponential (10) through diffusive orders on slow gradients. This calculation freezes the field and uses the flat diagonal. Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-toolkit-new.md).
