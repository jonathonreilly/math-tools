---
name: Cumulants under a spherical tilt and sparse Wilson link estimates
does: Control all matrix splits of local log-integral derivatives and products at specified parallel links, uniformly in lattice size.
use_when: An SU(2) link is integrated exactly, weak-coupling derivatives cost powers of the coupling, and some exterior fields cancel.
kind: bound
field: Probability and lattice gauge theory
status: claimed
checked: Codex derived the analytic argument by hand and kernel-checked only four denominator-cleared integer identities in work/Tilt.lean. The Wilson extension is proposed here.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Subpolynomial-query-complexity-for-well-conditioned-log-concave-sampling-September-26-2026/article.pdf §3, polynomial Poincaré to cumulants only. The spherical and Wilson estimates below are my extensions
found: 2026-12-26
---

## Statement

ARGUED · hand derivation. Use normalized surface measure $d\sigma$ on the unit $S^3$ and put
$$
 F(h)=\log\int_{S^3} e^{h\cdot u}d\sigma(u),\qquad
 \lambda(r)=\max\{3,5/4+(\sqrt{35}/8)r\}.
$$
At every real $h\in\mathbb R^4$, every $n\ge2$ and every split into two nonempty sets of indices,
$$
 \|\operatorname{Flat}D^n F(h)\|_{\rm op}
 \le (n-1)!\lambda(|h|)^{-n/2}.
$$
Tensor powers carry Euclidean norms. This uses [the Appell argument](appell-splits.md) from the sampling paper with the factorial refinement given there.

ARGUED · Wilson application. On a four-dimensional periodic cubic lattice of side $D\ge3$, take Haar probability on each link and one factor $\exp[-\beta(1-\tfrac12\operatorname{Re\,tr}U_p)]$ per unoriented plaquette, $\beta>0$. Identify $SU(2)$ with unit quaternions. For link $e$ define $A_e$ as the sum of the six unit staple vectors so each incident half-trace equals $u_e\cdot a_{ep}$. Inverting a quaternion is an orthogonal linear operation. The conditional law given all other links is exactly the tilt $h=\beta A_e$. Define $J_{e,n}$ as the maximum split norm of the $n$th derivative at $x=0$ of
$$
 x\longmapsto F(\beta A_e+\sqrt\beta\,x).
$$
For a prescribed set $I$ of parallel links, no two in a common plaquette, a choice $n_e\ge2$ per link, and $0<\tau<6$, put
$$
 c_\beta=\int e^{-\beta(1-u_0)}d\sigma(u),\quad
 p_\tau=\min\{1,c_\beta^{-6}e^{-(6-\tau)\beta}\},\quad
 a_\tau=8/(\sqrt{35}\,\tau).
$$
Then the unconditioned Wilson expectation satisfies
$$
 \mathbb E\prod_{e\in I}\frac{J_{e,n_e}}{(n_e-1)!}
 \le\prod_{e\in I}\left[a_\tau^{n_e/2}
             +p_\tau(\beta/3)^{n_e/2}\right].
$$
Each factor is uniformly bounded over $\beta>0$ for each fixed order. This is a bound for specified links, with an explicit cost per link.

## Why it works

**ARGUED · Spherical Poincaré estimate.** Rotate the pole to the first axis. Put $s=\sin\theta$, $z=\cos\theta$, $r=|h|$. The other variable $\omega$ is uniform on $S^2$. The radial density $p$ is proportional to $s^2 e^{rz}$ on $(0,\pi)$. The gradient energy is $|f_\theta|^2+s^{-2}|\nabla_\omega f|^2$. For polynomial restrictions split $f$ into its angular mean and its angular fluctuation. These are orthogonal in variance and energy. At fixed $\theta$, the latter has angular energy at least twice its angular variance. To see this, decompose a polynomial in three variables into homogeneous harmonic pieces times powers of the squared radius. This follows by induction on degree using $\Delta(|x|^{2j}H_l)=2j(2l+2j+1)|x|^{2j-2}H_l$ for a homogeneous harmonic $H_l$ of degree $l$, by lifting the decomposition of the Laplacian and subtracting. In polar coordinates these pieces restrict to eigenfunctions of $-\Delta_{S^2}$ of eigenvalues $l(l+1)$. Integration by parts separates unequal eigenvalues. Removing the constant leaves $l\ge1$.

It suffices for the angular fluctuation to bound the quadratic form
$$
 Q_d(v)=\int_0^\pi [v'^2+(2/s^2+d\,rz)v^2]p\,d\theta
 \ \ge\ \lambda(r)\int_0^\pi v^2p\,d\theta
$$
with $d=0$, pointwise in $\omega$ before integration. For the centered angular mean $g$ put $v(\theta)=p(\theta)^{-1}\int_0^\theta gp$. With $W=-\log p$ we have $g=v'-W'v$ and $W''=2/s^2+rz$. Integration by parts gives
$$
 \int g^2p=Q_1(v)=-\int g'vp.
$$
Hence the same form bound with $d=1$ and Cauchy–Schwarz yield $\lambda(r)\int g^2p\le\int (g')^2p$. In both cases $v=O(s)$ at the poles, for the primitive by centering and $p$ vanishing quadratically. The boundary terms vanish.

**CHECKED · square completion.** For $w=s^a e^{-brz}$, subtract $\int (v'-(w'/w)v)^2 p$ from $Q_d(v)$. The residual multiplier of $v^2$ is
$$
 a(a+2)+\frac{2-a-a^2}{s^2}
 +[a+d-(2a+3)b]rz + b(1-b)r^2s^2.
$$
Choose $a=1,\ b=(1+d)/5$ to obtain at least $3$. Choose $a=1/2,\ b=(1+2d)/8$ to obtain at least
$$
 5/4+5/(4s^2)+(7/64)r^2s^2\ \ge\ 5/4+(\sqrt{35}/8)r .
$$
[Lean](../work/openai/b29/Tilt.lean) checks the integer polynomial identities for the four choices after multiplication by $1600s^2$, with $X=rs^2$ and $s^2=1-z^2$. The calculus, real-variable interpretation and norm estimates are hand arguments. The ambient gradient dominates the spherical one. Apply the polynomial Poincaré bound with $C_P=1/\lambda(r)$ to the tilted random vector, whose log moment generating function is $F(h+\cdot)-F(h)$.

**ARGUED · Deleting plaquettes sharing a direction.** If $B$ is any set of plaquettes each containing an edge in one fixed coordinate direction, then for the unnormalized partition functions
$$
 c_\beta^{|B|} Z_{\rm omit\ B}\le Z .
$$
Use that direction as time. A slice $x$ comprises the spatial links, $V(x)$ the product of spatial plaquette weights. In temporal gauge on a single step each spatial edge supplies
$K(u,v)=e^{-\beta(1-u\cdot v)}$. Its kernel is positive semidefinite by the tensor-power expansion of the exponential. Constants are an eigenspace of eigenvalue $c_\beta$ by rotational invariance, so $K$ dominates the constant kernel $c_\beta$ in **operator order**.

Let $K_t$ be the tensor product of these edge kernels, replacing those in the mask at step $t$ by the constant kernel $c_\beta$. Integrating the temporal links for that step applies the orthogonal projection $P$ averaging independent gauge rotations at slice vertices. Indeed a temporal plaquette pairs $x_{ij}$ with $g_i y_{ij} g_j^{-1}$ in the next slice. Each edge kernel is invariant under the same left and right rotations applied to both arguments, so $K_t$ commutes with $P$. Tensor product order and multiplication on both sides give
$$
 0\le T_t=V^{1/2}K_t P V^{1/2}\le T
$$
where $T$ uses all original kernels. Integrating around the torus gives $\operatorname{Tr}\prod_t T_t=c_\beta^{|B|}Z_{\rm omit\ B}$. Bound this trace by $\prod_t(\operatorname{Tr}T_t^D)^{1/D}\le\operatorname{Tr}T^D$.

**CHECKED · noncommuting factors.** For a finite-rank proof truncate the exponential series on every edge at the same order, replacing $c_\beta$ by the resulting constant eigenvalue. The slice operators have finite rank and the kernels converge uniformly for each fixed box and coupling. In a common finite space the top $k$ singular values of a product have product at most the product of the top $k$ singular values of each factor, by the norm on the $k$th exterior power. Taking logs of the singular values gives partial-sum inequalities against the sums of the ordered log lists. For any real $t$, subtract $kt$ in each inequality and maximize over $k$ including zero to compare the sums of positive parts above $t$. Integrate against $e^t\,dt$ to compare sums of singular values with the sum of the pointwise products. Zeros contribute zero by taking log zero as $-\infty$. The absolute trace is bounded by the sum of singular values. Scalar Hölder now gives the displayed trace bound, and ordered eigenvalues are monotone by the variational principle. Uniform convergence of the cyclic integrals finishes the argument.

**ARGUED · Rare cancellations.** For each $e$ with $|A_e|\le\tau$, the six plaquette deficits sum to $6-u_e\cdot A_e\ge6-\tau$. For any $J\subset I$ take $B$ to be all their incident plaquettes. These sets of six are disjoint and all have the same time direction. Drop the event after extracting $e^{-(6-\tau)\beta |J|}$ and omitting these factors. The partition comparison gives joint probability at most $p_\tau^{|J|}$, without an independence assumption. For $\beta\ge1$, integrate the coordinate density $(2/\pi)\sqrt{1-z^2}$ over $[1-1/\beta,1]$ to get $c_\beta\ge 4/(3\pi e\,\beta^{3/2})$. The rescaled derivative costs at most $a_\tau^{n/2}$ after division by $(n-1)!$ off the event and $(\beta/3)^{n/2}$ on it. Expand the product of these upper bounds using indicators and apply the joint probability estimate to each subset.

## Limits

CHECKED. The conclusion concerns derivatives in an added **linear staple source**. Differentiating surrounding links themselves brings additional chain-rule terms. At $A_e=0$ the rescaled Hessian equals $\beta I_4/4$ by Haar isotropy. This exterior exists by setting the six opposite parallel links to three copies each of $I,-I$ and the transverse links to $I$. Hence a uniform assertion for arbitrary pins fails. Suppression of a specified bad set does not exclude a bad link somewhere in a growing box. Supremizing the tail term in $\beta$ also costs order-dependent constants. The product bound does not control derivatives of the log of a marginal after averaging over the exterior.

**CHECKED · One layer fails two uniform tests.** Take one time slab of an even torus, $D\ge4$, with time links split by transverse checkerboard parity. Put every link at the identity. Vary odd time links in one fixed tangent component, keeping the spatial links fixed. Consider the map giving the conditional means at even time links. With $m(r)=\partial_r F(r e_0)$, the mean at field $h$ is $m(|h|)h/|h|$ for $h\ne0$. The six neighboring time links enter the staple with positive orientation after using invariance of the real trace under inversion. Tangential differentiation at $A_e=6e_0$ gives the odd-to-even matrix $W=m(6\beta)A/6$, where $A$ is nearest-neighbor adjacency between the two halves of the transverse three-torus. A Fourier wave of momentum $(2\pi/D,0,0)$ has gain
$$m(6\beta)\,(2+\cos(2\pi/D))/3\longrightarrow 1$$
as $D,\beta\to\infty$. Indeed $m(r)\to1$ since the mass outside each fixed polar cap is exponentially small compared with a smaller cap. The wave has zero mean on each half. Removing the constant mode alone does not give a strict uniform contraction.

On this component $\|W\|_{\rm op}=m(6\beta)$ by the row and column sums and the constant vector. Each of $D^3/2$ rows has six equal nonzero entries. Thus
$$\|W\|_1\ge\|W\|_F^2/\|W\|_{\rm op}=D^3 m(6\beta)/12.$$
Removing the constant singular vector costs only $m(6\beta)$. This is a conditional-mean derivative at a fixed background. It gives no lower bound on the physical transfer trace.

This extension has no full kernel proof or external review. PROVED in the source applies to the general Appell mechanism only. No priority claim.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Worked by hand at one conditional integration and for the indicated products. Open for the pressure. Combine with [opening one trace](one-trace.md) only after deriving a network whose tensors really are these derivatives. Check an order-two chain through consecutive blocks and compare the trace norm of its nonconstant part with the number of transverse modes. Growth with the cut area defeats a direct iteration. Positivity and local concentration alone also occur in abelian models.
- Yang-Mills mass gap (2026-12-29), row 2746, gpt-6.3-astra max, three sessions, author only, not checked. The estimates condition on the exterior, which the observer at a physical distance does not know. No use found. [Write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-gln-method.md).
