---
name: A finite heat interval for distinguishing gauge laws
does: Capture at least 187/191 of a binary contrast by dissipation up to a logarithmic time on a graph of girth at least four.
use_when: A purity estimate involves two smooth gauge-invariant laws on a full slice and a linkwise bound loses a volume factor.
kind: decay-and-gaps
field: Gauge probability and heat semigroups
status: conditional
checked: Codex derived the heat and graph estimates by hand. Lean checked the overlap and scalar implications in work/Overlap.lean and work/Checks.lean. No Wilson dissipation bound.
source: https://arxiv.org/pdf/2612.41089v1 §4, (4.3) for the two-flow idea only. Original adaptation here using LIBRARY slice-affinity.md and mask-core.md.
found: 2026-12-26
---

## Statement

CHECKED by hand, new derivation here. The cited paper treats the circle. Let $G$ be a finite simple graph with $N\ge1$ vertices, maximum degree at most six and no triangles. Choose one orientation per edge. On $X=\mathrm{SU}(2)^{E(G)}$ with product Haar probability $\lambda$ let $p,q$ be smooth strictly positive probability densities invariant under $x_{ij}\mapsto g_i x_{ij}g_j^{-1}$ for arbitrary vertex gauges. Apply independent heat on the links, with generator $\mathcal L=\sum_e\Delta_{S^3,e}/3$ on unit quaternions, Laplacian nonpositive. Write $p_t,q_t$ for the flows and define
\[
 m_t=(p_t+q_t)/2,\quad h_t=(p_t-q_t)/(p_t+q_t),\quad
 V_t=\int m_t h_t^2\,d\lambda,\quad \tau=\tfrac12\log(720N^{1/4}).
\]
For the integrated contrast energy
\[
 J=\frac23\int_0^\tau\int m_t \sum_e|\nabla_e h_t|^2\,d\lambda\,dt
\]
one has $J=V_0-V_\tau$ and $V_\tau\le (4/191)V_0$. In particular if $A=\int\sqrt{pq}\,d\lambda$, then
\[
 J\le 1-A^2\le (382/187)J .
\]
The constants have no dependence on the oscillations or minimum of either density.

## Why it works

**1. CHECKED. Differentiate the contrast.** Both $m_t$ and $m_th_t$ solve the heat equation. Differentiating $V_t$ gives $\int(2h_t\mathcal L(m_th_t)-h_t^2\mathcal Lm_t)$, which integrates by parts to the negative integrand of $J$. Also $A=\int m_0\sqrt{1-h_0^2}$, so $1-V_0\le A\le\sqrt{1-V_0}$.

**2. CHECKED. Average an entire gauge orbit before taking a norm.** Let $k_x$ denote the time-$\tau$ density starting from a uniform vertex gauge transform of fixed $x$. Write $H_s$ for the one-link heat kernel at the identity. By symmetry and the semigroup law,
\[
 \|k_x-1\|_2^2+1
 =\mathbb E_{g,g'}\prod_{e}\ H_{2\tau}\big((gx)_e^{-1}(g'x)_e\big)
\]
with independent Haar vertex arrays. Put $z=e^{-2\tau}$. The unit sphere harmonics in four real coordinates have multiplicity $(l+1)^2$ and rate $l(l+2)/3$ (CITED, [Canzani §5.4](https://canzani.web.unc.edu/wp-content/uploads/sites/12623/2016/08/Laplacian.pdf#page=56)). To check, the radial Laplacian on $r^l Y$ gives $l(l+2)$, and the dimension is $\binom{l+3}3-\binom{l+1}3$ since the polynomial Laplacian is adjoint to multiplication by $|x|^2$ under factorial monomial weights. Restrictions span densely by polynomial approximation. Each projection kernel has constant diagonal equal to its rank, bounding off-diagonal entries by Cauchy–Schwarz. Thus
\[
 \|H_{2\tau}-1\|_\infty\le\sum_{l\ge1}(l+1)^2z^l
 =z(4-3z+z^2)/(1-z)^3\le5z\quad(z\le1/16).
\]

Expand the product into edge sets using $H-1$. A vertex of degree one kills a term by Haar averaging its gauge. Each surviving nonempty connected component therefore has at least four edges. At most $N6^{2k}$ connected $k$-edge sets exist, since doubling every edge gives an Euler tour of length $2k$ whose vertex walk determines the set. Bound each term absolutely **after** deleting leaves. Dropping disjointness and summing unordered distinct components gives
\[
 \sup_x\|k_x-1\|_2^2\le e^b-1,\quad
 b=N\sum_{k\ge4}(180z)^k\le1/192.
\]
Indeed $r=180z\le1/4$ and $Nr^4=1/256$. Hence the squared norm is at most $d=1/191$ by the geometric majorant for the exponential.

**3. CHECKED. Compare two independent orbits.** Let $\mu=m_0\lambda$. Gauge invariance gives $m_\tau(y)=\int k_x(y)\,d\mu(x)$ and $m_\tau(y)h_\tau(y)=\int h_0(x)k_x(y)\,d\mu(x)$. For $x,x'$ define
\[
 L(x,x')=\int k_x k_{x'}/m_\tau\,d\lambda .
\]
For numbers $a,b\ge0$, $m>0$, one has
\[
 \frac{ab}{m}\ge2\sqrt{ab}-m
 =a+b-m-(\sqrt a-\sqrt b)^2
 \ge a+b-m-2[(a-1)^2+(b-1)^2].
\]
Use $(\sqrt a-1)^2\le(a-1)^2$. Substitute $a=k_x$, $b=k_{x'}$, $m=m_\tau$ and integrate. The three linear terms give one, so $L\ge1-4d$. No estimate of the reciprocal of the smallest density enters.

For independent $X,X'\sim\mu$ put $W=(h_0(X)-h_0(X'))^2$. Then $\mathbb E W=2V_0$ by centering. At each $y$, expanding the square shows
\[
 \mathbb E[W k_X(y)k_{X'}(y)]
 =2 m_\tau(y)\left[\int h_0(x)^2 k_x(y)\,d\mu(x)-m_\tau(y)h_\tau(y)^2\right].
\]
Divide by $m_\tau(y)$ and integrate. Thus $2J=\mathbb E[WL]\ge 2(1-4d)V_0$, as required. This part works for any probability transition with these relative $L^2$ bounds against one common reference law.

CHECKED by a different estimate as well. Cauchy–Schwarz gives $\|m_\tau h_\tau\|_2^2\le dV_0$ by subtracting one from $k_x$. Above $m_\tau=1/2$ this costs at most $2dV_0$ in $V_\tau$. The complementary set $B$ has measure at most $4d$ since $\|m_\tau-1\|_2^2\le d$. Thus each $\int_B k_x\,d\lambda\le4d+\sqrt{4d^2}=6d$. Conditional Jensen bounds the integral on $B$ by $6dV_0$. This gives the weaker tail $8dV_0$ independently of the pair identity.

## Limits

**CHECKED. A fixed time cannot work uniformly.** On $m$ disjoint squares let $\chi_i$ be the trace of the ordered holonomy, using inverses when traversed backwards. Use $p_\pm=\prod_i(1\pm\epsilon\chi_i)$ for fixed $0<\epsilon<1/2$. Each trace under Haar has mean zero and second moment one by uniformity on the unit three-sphere. Each factor is linear in each of its four quaternion variables, so at time $t$ the amplitude becomes $\epsilon e^{-4t}$. Under the two laws the empirical mean has opposite means of this magnitude and variance at most $4/m$. The sign test has vanishing error whenever $me^{-8t}\to\infty$. Since $h_t$ is the posterior mean of the fair sign, its mean squared error $1-V_t$ is at most four times the sign error. Thus $V_t\to1$ even then. With $N=4m$ this forces the coefficient $1/8$ in front of $\log N$ for a general bound of this type. This example is about arbitrary invariant laws.

CHECKED. [Overlap.lean](../work/2026-12-25/b14/Overlap.lean) proves the pointwise bound, its integration for a positive normalized linear expectation, the double-expectation expansion, the remaining tail given the integrated identities, and the numerical and observable implications below. The expectation on all functions applies directly to finite spaces. The proof for Haar integrals, Fubini, heat expansion and graph count above is by hand. [Checks.lean](../work/2026-12-25/b14/Checks.lean) also checks the scalar graph bounds and the weaker split estimate. No bound on $J$ for an interacting model is supplied.

## Tried on

- Yang–Mills mass gap (2026-12-26) — CHECKED reduction, open input. On each of the four rectangular doublings at an even initial side $D\ge4$, take the symmetric positive kernel $K=T^{D/2}$ across the direction being doubled. The opposite-slice joint density is $K(x,y)^2/\int K^2$ by integrating the two half-circles. Take two independent starting slices from its marginal and use their conditional laws on the other slice for $p,q$. Independent vertex gauges at the latter slice preserve both laws. The graph has degree six and girth at least four. Squaring affinity and averaging gives $\mathbb E A^2=\operatorname{Tr}K^4/(\operatorname{Tr}K^2)^2$ by cancellation of the two row normalizers. This is the doubled partition function divided by the square of the short one. At equal coupling let $U$ be a starting slice, $Y$ its opposite under the short law and let $U'$ be an independent copy of $U$. With $\mathbb E J\le1/3100$ on each rectangle the purity loss is at most $191/289850<1/1501$. Since $-\log(1-x)\le x/(1-x)$, each doubling costs at most $1/1500$. The repeated substitutions for the four doublings have weights $8,4,2,1$, so the total cost is at most $1/100$.

**CHECKED one-observable rejection test.** Take any fixed real $|f|\le1$ on the observed slice, for example half the trace of a winding holonomy. Set $g(u)=\mathbb E[f(Y)\mid U=u]$. Then $(g(U)-g(U'))^2=4(\int m_0 h_0 f)^2\le4V_0$. Consequently
\[
 \tfrac12\operatorname{Var}g(U)\le\mathbb E V_0\le
 \min\{(191/187)\mathbb E J,\,1-\mathbb E A^2\}.
\]
A variance above $191/289850$ rules out the proposed energy budget on that rectangle. To compute it, sample two opposite slices independently conditional on the same start and subtract the independent-start product from the same-start product in expectation. An even cheaper lower bound is $\operatorname{Cov}(b(U),f(Y))^2/\operatorname{Var} b(U)$ for any nonconstant square-integrable test $b$. A variance above $2/(100w)$ for the rectangle of weight $w$ rules out the actual $1/100$ box inequality there. Passing one test gives no upper bound.

**ARGUED.** The missing Wilson input is a bound on the difference of the two conditional forces throughout the interval. In fact
\[
 J=\tfrac16\int_0^\tau\int m_t(1-h_t^2)^2
 \sum_e|\nabla_e\log p_t-\nabla_e\log q_t|^2\,d\lambda\,dt .
\]
Separate force bounds lose the exact cancellation at $p=q$. On SU(2), $\mathcal L$ is also the sum per link of $\frac1{12}\sum_{a<b}X_{[a,b]}^2$ for left-invariant fields from imaginary quaternion units $a,b=i,j,k$. Each bracket is twice a signed unit. For U(1) that generator is zero, but ordinary heat would again smooth gauge laws. The Lie bracket notation alone supplies no selective bound on the Wilson input. The two-sided comparison gives a diagnostic. The [short-cycle calculation](plaquette-entropy.md) removes a terminal part of this interval under a growth condition. Uniform control of the earlier part remains open.
