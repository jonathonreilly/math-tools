---
name: Winding minors and the spatial covariance coefficient
does: Extract the first time-winding term at unrestricted spatial coupling and the next diagonal correction in a doubled Wilson trace.
use_when: The crossing kernel is nearly rank one and its lowest nonconstant channels can be identified before expanding the slice measure.
kind: decay-and-gaps
field: Lattice gauge theory and finite-size expansions
status: claimed
checked: Codex hand derivation. Lean kernel checked the two power identities and rational factors in work/Jet.lean only.
source: https://arxiv.org/pdf/2612.35971v1 App. A.1–A.2 motivates separating winding from its corrections. Local extension of LIBRARY winding-minors, originally inspired by https://hexagonmath.org/2612.08259v1 §2. Wilson statements are not in either paper.
found: 2026-12-26
---

## Statement

CHECKED by hand, local derivation. This extends the library entry of the same name. The motivating paper separates the first complete winding from higher bond multiplicities. Keep the interactions inside a slice exact while doing that separation.

**General order test.** On a probability space use a bounded kernel $T_z$ analytic near zero in sup norm, $T_0=1$, and $Z_n$ its cyclic product integral with $n$ independently integrated arguments. If $T_z=a_z\otimes b_z+z^g E_z$ with bounded analytic factors, integer $g\ge1$, then $2\log Z_n-\log Z_{2n}=O(z^{gn})$, logs zero at the origin. For $n=1$ use actual bounded kernels with controlled diagonals.

**Spatial covariance formula.** Take a periodic three-dimensional rectangular spatial slice with $V$ sites and all periods at least five. Take time period $n\ge2$ with the usual periodic transfer product (count both layers for $n=2$). Use probability Haar on links, spatial plaquette factors $\exp[b(X-1)]$ with any fixed finite real $b$, crossing factors $\exp[t(X-1)]$. For SU(2) let $X(U)=\mathrm{tr}(U)/2$, for U(1) let $X(e^{i\theta})=\cos\theta$. Put $F_n(b,t)=2\log Z_n(b,t)-\log Z_{2n}(b,t)$. On the spatial slice alone form the probability Gibbs measure $\mu_b$. Use one real probe $\mathrm{tr}(U_p)$ per spatial square for SU(2), or the two probes $\sqrt2(\cos\theta_p,\sin\theta_p)$ for U(1), with one orientation per square. Let $C_b$ be their covariance matrix under $\mu_b$. Put $m=E_{\rm Haar}X^2$, respectively $1/4,1/2$. Then
$$
 F_n(b,t)=2(mt)^{4n}\operatorname{tr}(C_b^n)+O_{b,V,n}(t^{4n+1}).
$$
The remainder improves to $O(t^{4n+2})$ if the periods are at least six.

**Diagonal.** On the four-dimensional cube let $\Phi_D(z)=16\log Z(D;z)-\log Z(2D;z)$ at equal couplings. For $D\ge4$ the order is at least $4D$. For $D\ge5$ the leading coefficients are $192D^3\,256^{-D}$ and $384D^3\,16^{-D}$ respectively. For $D\ge6$,
$$
\begin{aligned}
\Phi_D^{SU(2)}(z)&=192D^3(z/4)^{4D}\{1-7Dz^2/24+O_D(z^3)\},\\
\Phi_D^{U(1)}(z)&=384D^3(z/2)^{4D}\{1-3Dz^2/4+O_D(z^3)\}.
\end{aligned}
$$

## Why it works

**Pair the copies.** For a kernel $T$, use the paired kernel
$$
L(T)(x,y;u,v)=[T(x,u)T(y,v)-T(x,v)T(y,u)]/2 .
$$
Expanding and swapping two dummy variables gives $L(TS)=L(T)L(S)$ under convolution. Its cyclic integral of length $n$ is $(Z_n^2-Z_{2n})/2$. A rank-one kernel has zero minors, proving the order test by division by the unit $Z_{2n}$ and taking a logarithm.

**Identify the crossing operator.** Normalize each crossing factor to Haar mean one, $w_t=e^{tX}/E e^{tX}$, and move all spatial weights into $\mu_b$. The removed constants are exponential in the number of layers and cancel. With $h_x$ temporal links, write
$$
T_t(U,V')=\int\prod_{e=xy}w_t(U_e h_y(V'_e)^{-1}h_x^{-1})\,dh .
$$
Expand in subsets using $w_t-1$. Any leaf integrates to zero. A surviving nonempty edge set contains a cycle, hence costs at least four orders. At degree four only elementary squares survive for periods at least five. At periods at least six there is no five-cycle, nor a five-edge minimum-degree-two support (a square with a chord would require a triangle). A degree-five term on a square with one quadratic factor vanishes by negating the temporal link at an endpoint of that factor. Its two incident factors have opposite parity.

Write $P=1$ for the constant kernel, $Q(U,V')=\sum_p f_p(U)f_p(V')$ with the probe index including channels, and $u(t)=E[Xe^{tX}]/E[e^{tX}]$ on the group. Under unweighted slice Haar, $T_t 1=1,\ T_t f_p=u(t)^4 f_p$ exactly. Indeed integrate each spatial link of $V'$ separately by substituting the crossing holonomy. Its mean matrix under the central weight is $u(t)I$, also for its inverse. The temporal gauges cancel around the square. Symmetry gives the same right action. The probes have mean zero and are orthonormal under Haar by a unique edge for distinct squares and elementary single-group moments. At fourth order, contracting four first-order factors around a square by $\int h_{ij}\bar h_{kl}\,dh=\delta_{ik}\delta_{jl}/2$ gives $4^{-4}\mathrm{tr}(U_p)\mathrm{tr}(V'_p)$. For the circle keep the two opposite Fourier orientations. Thus
$$
T_t=P+u(t)^4Q+R_t,\qquad R_t=O(t^6)
$$
for periods at least six, with $R_t=O(t^5)$ at five. Under Haar, $R_t$ kills the constant and all probes on both sides.

**Center before taking powers.** The cross term in $L(P+u^4Q)$ is $u^4 A$, with $A=\sum_p g_p\otimes g_p,\ g_p(x,y)=(f_p(x)-f_p(y))/\sqrt2$. Under $\mu_b^{\otimes2}$ its Gram matrix is precisely $C_b$. Hence its cyclic integral is $\mathrm{tr}(C_b^n)$. The denominator $Z_{2n}$ in the normalized model is $1+O(t^4)$. This gives the anisotropic statement. It also works with different spatial laws on successive layers repeated in the double period, replacing the power by the trace of the ordered product of covariance matrices.

**Next order.** Set $t=b=z$. After dividing $L(T_z)$ by $(mz)^4$, the kernel is $a+e$ with $a=(u/(mz))^4A$ and $e=O(z^2)$. The quadratic coefficient of $e$ comes only from the cross term of $P$ with $R_6=[z^6]R_z$. Under Haar its product with $A$ on either side is zero by the annihilation just proved. Replacing Haar by $\mu_z$ costs one more power. Thus modulo $z^3$, $ae=ea=e^2=0$ and $(a+e)^n=a^n$ for $n\ge2$.

Here $C_0=I,\ C'_0=0$. In the linear variation any product of three elementary spatial plaquettes has some edge of odd multiplicity, so the central sign flip kills it. For diagonal moments through second order only the probe's own plaquette tilts its distribution. Two copies of another plaquette cancel against normalization by independence of any two distinct holonomies, and two distinct other factors leave an odd edge. For SU(2), uniform unit quaternions give $E X^2=1/4,E X^4=1/8$. Hence $u/(mz)=1-z^2/24+O(z^3)$, and $\mathrm{Var}_{\mu_z}(2X_p)=1-z^2/8+O(z^3)$. For U(1), the moments are $1/2,3/8$, so the respective factor is $1-z^2/8+O(z^3)$ and the mean variance of the two probes is $1-z^2/4+O(z^3)$ since their squares sum to two. Only the trace of the quadratic perturbation of the identity enters the power. This gives relative corrections $n(-4/24-1/8)$ and $n(-4/8-1/4)$. Double the four directions successively with $n=D,\ V=2^iD^3$ and weights $2^{3-i}$ for $0\le i<4$.

CITED cross-check. The separate thermal expansion [Langelage, Münster and Philipsen, Eqs. (29)–(30)](https://arxiv.org/pdf/0805.1163#page=10) has the factor $u^{4n}(1-2nu^2+\cdots)$ through this order for SU(2), consistent after changing variable. This does not establish the fixed-spatial-coupling formula.

## Limits

CHECKED kernel scope. In this batch, work/Jet.lean proves the abstract product reduction, the trace of an identity plus square-zero perturbation with a rational-valued additive functional (apply to coefficient extraction), the rational substitutions and layer arithmetic. It does not formalize Haar integration, analytic series, spatial geometry or the spectral conclusions. The earlier library's minor proof is retained here as a hand argument. No claim of a uniform Taylor radius. A four-site period also permits straight four-cycles.

CHECKED consequence retained from the library. If $D\ge5,\ p(0)=0,\ p$ is holomorphic on the unit disc with $\Re p>-B,\ B>0$, and both composed partition functions are nonvanishing, each analytic log per site has real part at most $12B$ and vanishes at zero. The Carathéodory coefficient bound (CITED) bounds each coefficient of their difference by $48B$. Compare degree $4D$ after division by $16D^4$. Thus $|p'(0)|\le4(4BD)^{1/(4D)}$ for SU(2), or $2(2BD)^{1/(4D)}$ for the circle. Taking $p(z)=Lz,\ B=L$ gives an upper bound on some zero of the product in modulus, respectively $4(16D)^{1/(4D-1)}$ or $2(4D)^{1/(4D-1)}$. This does not exclude a thin domain along the real axis.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Worked at fixed volume through relative order two only. The first comparison to try is to control the **discarded paired operator relative to the full trace normalization** along a calibrated family. The quickest failure test is to extrapolate the first two terms alone. Their ratio in magnitude grows as $7D\beta^2/24$ for SU(2) and $3D\beta^2/4$ for U(1). Truncation already loses its sign. CHECKED by hand in [plaquette-packing](plaquette-packing.md). Even the exact first spatial covariance term captures a vanishing fraction of the paired numerator on the indicated large boxes. No crossover is established.
- Finite-size corrections in lattice gauge theory (2026-12-26). ARGUED. Test matter couplings for a surviving open path before applying any girth estimate.
