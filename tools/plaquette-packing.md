---
name: A neutral product test for truncating the Wilson transfer operator
does: Use disjoint plaquette products to show that the first winding kernel has exponentially small relative norm at large spatial volume.
use_when: A low-order expansion is exact near zero and one wants to retain just its leading paired kernel at weak coupling.
kind: counterexample
field: Lattice gauge theory
status: claimed
checked: Codex hand derivation. Lean kernel checked rational product Cauchy–Schwarz, packing arithmetic and the chord constant in work/Packing.lean. Operator comparison is by hand.
source: https://arxiv.org/pdf/2612.35971v1 App. A.1–A.2 poses the winding versus resummation issue. Local derivation following winding-minors, not an assertion of the paper.
found: 2026-12-26
---

## Statement

CHECKED by hand, proposed transfer test. Use SU(2) or U(1), probability Haar and $X=\mathrm{tr}/2$ or $\cos\theta$, respectively. On a periodic spatial three-torus of periods at least five and volume $V$, let $d\mu_b\propto\exp(b\sum_p X(U_p))\,dU$. Put
$$
w_t=e^{tX}/\int e^{tX},\quad u=\int X w_t,\quad
T(U,U')=\int\prod_{e=xy}w_t(U_e h_y (U'_e)^{-1}h_x^{-1})\,dh .
$$
Both unmarked group integrals use Haar. Let $T$ act on $L^2(\mu_b)$, either on the full space or on its gauge-invariant electrically neutral subspace (invariant also under central sheet flips). Let $L$ be $T\otimes T$ restricted to antisymmetric tensors, equivalently the half-determinant kernel. For each spatial plaquette use $f_p=2X_p$ for SU(2), or both $\sqrt2\cos\theta_p,\sqrt2\sin\theta_p$ for U(1). Define $g_p(U,U')=(f_p(U)-f_p(U'))/\sqrt2$, $A=\sum_p |g_p\rangle\langle g_p|$ including both channels where appropriate.

Write $h$ for Haar mass within Euclidean chord distance $1/8$ of the identity in the unit quaternion or unit circle realization. If $b,t\ge8\log(1/h)$, then for every integer $n\ge2$, in Schatten norm,
$$
0\le u^4 A\le L,\qquad
\frac{\|u^4 A\|_n}{\|L\|_n}
\le 24V e^{8b}(25/26)^{2V/9}.
$$
In particular this tends to zero exponentially in $V$ for $b=o(V)$. It excludes a leading-term approximation of this **unnormalized operator in relative norm**, including on neutral states.

**Support cutoff.** More generally expand the two copies in the paired kernel using $w_t=1+(w_t-1)$. Keep any collection of terms with at most $m$ selected crossing links across the two copies, counting the copies separately, with the original coefficients. For $b=o(V)$ and $m\log(2+t)=o(V)$, the retained part again has exponentially small relative Schatten norm, uniformly for $n\ge2$. This includes all representation labels on those supports.

## Why it works

**Positivity and modes.** Under spatial product Haar the bare convolution is positive. Each factor is a positive multiple of $\exp(t\,x\cdot y)$ on a unit sphere, a sum of positive tensor-power kernels. Temporal integration is the orthogonal projection onto the gauge invariants, commuting with convolution by simultaneous gauge invariance. A product of probes on edge-disjoint squares is a unit Haar eigenfunction of eigenvalue $u^{4j}$ for $j$ squares. Integrating separately on its links multiplies each matrix by $u$, and the vertex gauges cancel. Different subsets are orthogonal under Haar. The constant and the individual probes therefore contribute positive summands of $T$. Every such kernel lower bound persists for $\mu_b$ by inserting its density into both test functions. Expanding the tensor square in positive summands and projecting onto antisymmetric tensors gives $L\ge u^4 A$. Also $\|A\|_n\le\operatorname{Tr}A=\sum_p\operatorname{Var}_{\mu_b}f_p\le12V$.

**Many occupied squares.** Restrict all $3V$ links to the identity ball. The plaquette chord distance is at most $1/2$, hence $X_p\ge7/8$. Convexity of log partition as a function of $b$, using the secant from zero, gives average $E_{\mu_b}X_p\ge7/8+\log(h)/b\ge3/4$. Similarly $u\ge1/2$. Select a plane orientation attaining this average. By translation invariance every square of that orientation qualifies. Use the real cosine probe in the circle case, giving $E f_p\ge1,\ |f_p|\le2$ for both groups.

Take this orientation to be 12. In each layer place disjoint squares starting at every other coordinate, taking $\lfloor D_1/2\rfloor\lfloor D_2/2\rfloor$ squares. Leave the same one out in every layer. There are $k\ge V/9$ retained squares. Set
$$
B=\prod_{p\ {\rm retained}}(1+c f_p),\quad c=1/32,\qquad
r=(f_{p_0}-f_{p_1})/\sqrt2
$$
using two omitted squares in different layers. $B$ is invariant under shifts along axis three, so $\langle B,rB\rangle_{\mu_b}=0$. Both vectors are neutral. The products indexed by retained subsets $S$, and the same products times $r$, are jointly orthonormal under Haar with respective eigenvalues $u^{4|S|}$ and $u^{4|S|+4}$.

**Sum before compression.** Cauchy–Schwarz in those two families gives the quadratic form bound
$$
T\ \ge\ (1+c^2/u^4)^{-k}
\left(|B\rangle\langle B|+u^4 |rB\rangle\langle rB|\right)
$$
also for $\mu_b$. Indeed the squared dual cost of the first product is $\sum_S c^{2|S|}u^{-4|S|}$. No independence under the interacting measure is used. The secant lower bound for $\log(1+cx)$ on $[-2,2]$ and Jensen give
$$
E B^2\ge[(15/16)^{1/2}(17/16)^{3/2}]^k,
\qquad (1+c^2/u^4)^{-k} E B^2\ge(26/25)^k .
$$
The denominator per square is at most $65/64$. Condition on everything except a link unique to $p_0$ and absent from $B,p_1$. Four spatial plaquettes involve it, so its conditional density is at least $e^{-8b}$ against Haar. The conditional Haar average of $r^2$ is $(1+f_{p_1}^2)/2$. Thus $E[(rB)^2]\ge e^{-8b}E[B^2]/2$. On the unit antisymmetric product of the two orthogonal vectors the Rayleigh quotient of $L$ is at least
$$
\tfrac12u^4e^{-8b}(26/25)^{2k}.
$$
Combining with the trace bound on $A$ proves the comparison. The same lower bound rules out any replacement whose unnormalized Schatten norm grows only subexponentially in $V$ when $b=o(V)$.

**CHECKED support bound.** The Haar mass of a chord ball of radius $s\le1$ on the circle or the three-sphere is at least $c_0 s^3$ for a universal $c_0>0$. For example parametrize a cap by $(\sqrt{1-|y|^2},y)$ with $|y|\le s/2$. Its surface Jacobian is at least one. Take $s=(1+t)^{-1/2}$. Throughout the cap $tX\ge t-1/2$, so $\|w_t-1\|_\infty\le C(1+t)^{3/2}$ for a fixed $C\ge1$. Each selected factor costs at most this much before temporal integration. With $6V$ available links, for $1\le m\le3V$ the retained kernel has supremum norm at most
$$
\sum_{j=0}^m\binom{6V}{j}[C(1+t)^{3/2}]^j
\le(m+1)\left(\frac{6eV C(1+t)^{3/2}}{m}\right)^m .
$$
The half-difference of the two orderings satisfies the same bound. This controls the Hilbert–Schmidt norm on a probability space, hence all the stated Schatten norms and any orthogonal compression. Its logarithm is $o(V)$ because $m/V\to0$ and $x\log(1/x)\to0$. The empty support is immediate. Compare with the preceding exponential lower bound. At $t$ of order $\log D$ this excludes any such cutoff $m=o(V/\log\log D)$.

## Limits

This is a lower bound in the normalization shown. Vacuum factors may be exponentially large too. It gives no lower bound on the normalized pressure defect. In particular it does not exclude a small number of **dressed** vectors with exponentially large normalization or a linked expansion performed after cancellation. The test also works for U(1). The library's link-band entry restricts Fourier modes on one raw link. Here all modes on a selected crossing link are allowed, and the restriction is on the total number of selected links. To pass from norms to traces one must track the time period.

CHECKED. For $R=L-u^4A$ and the displayed ratio bound $\eta<1$, the triangle inequality and eigenvalue monotonicity give
$$
(1-\eta)^n\le\operatorname{Tr}R^n/\operatorname{Tr}L^n\le1 .
$$
Thus when $n\eta\to0$ the discarded part alone recovers asymptotically all the paired numerator. The resulting ratio involves the full period pair with the **same sector** throughout. The powers are trace class since the finite-box kernels are bounded. No uniform complex-domain claim is used.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Failed for the bare leading winding truncation along $D\to\infty,\ V\asymp D^3,\ n\asymp D,\ b=t\to\infty,\ b=o(V)$. Retaining spatial covariance exactly still discards asymptotically all of the paired numerator. Test any proposed repair first on the two neutral products above. A bound blind to the extensive factor cannot justify dropping their contribution. The normalized trace comparison needed for a gap remains open.
