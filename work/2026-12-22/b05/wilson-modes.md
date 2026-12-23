# A finite boundary test with a fixed error budget

**CHECKED by hand.** This is a Wilson-specific application of the factorial Taylor estimate behind [frequency-patch continuation](../../../tools/arcsine-moments.md), with a change to a *relative* error before integration. It proves a bound for omitted boundary modes at each cutoff. It leaves the low modes, including their multiplicities, uncontrolled. I make no novelty claim. The test uses the [same rectangular transfer representation](../../../work/2026-12-22/b05/trace-test.md#1-when-one-trial-state-rejects-a-box) and even $D\ge4$. It requires no extrapolation in $\beta$.

## Statement

On one axis write $A=T^{D/2}/\sqrt{\mathrm{Tr}\,T^D}$ in the symmetric Wilson split. For the spatial slice with $V$ vertices use $N=2V+1$ rooted tree chords, each a unit quaternion. Let $Q$ project on the right boundary onto restrictions to $(S^3)^N$ of polynomials of degree at most $L$ **in each chord**, with the tree variables removed. Use product Haar. All directions of the quaternion are included. The space is finite dimensional. Set
$$
G=Q A^*A Q,\qquad r=1-\mathrm{Tr}\,G,\qquad
P_L=\frac{\mathrm{Tr}\,G^2}{(\mathrm{Tr}\,G)^2},\qquad
P=\mathrm{Tr}\,(A^*A)^2.
$$
The constant function gives a strictly positive trace. In $P_L$ the normalization of $A$ cancels. One can use the compressed matrix of $T^D$ itself.

For $\beta\ge0$ choose any nonnegative integer $L$ such that
$$
(L+1)\log 2\ \ge\ 6\beta+\tfrac12\log(30001 N).
\tag{8}
$$
Then
$$
r\le N e^{12\beta}4^{-(L+1)}\le 1/30001,\qquad
(1-r)^2P_L\le P\le (1-r)^2P_L+2r-r^2.
\tag{9}
$$
Thus it suffices to show on the four corresponding finite matrices, with their own $N,L$,
$$
\sum_{i=0}^3 2^{3-i}(-\log P_{L_i})\le 9/1000.
\tag{10}
$$
Indeed each cost increases by at most $-2\log(1-r)\le 2r/(1-r)\le 1/15000$. The total increase is at most $15/15000=1/1000$. The other side of (9) also gives a rejection bound. For instance $P_L+2/30001\le 1-1/(100w_i)$ rejects the box from that axis since $-\log P>1-P$ for $0<P<1$.

## Why the tail bound is relative

**CHECKED.** Keep the slab interior and all other boundary links fixed. A variable spatial link at the final slice lies in four spatial plaquettes of weight one half and one temporal plaquette of weight one. There is only one time direction into this slab. All other plaquettes have no dependence on the link. Each incident term $\tfrac12\operatorname{Re\,tr} U_p$ is a real linear function of the quaternion, of coefficient norm one. Left and right products and inversion are orthogonal maps of the quaternion coordinates. The same is true of the change from a single chord to its rooted holonomy when the tree links are fixed. An endpoint gauge average, if present, can be included among the integrals. Hence the dependence is a positive mixture of
$$
e^{v\cdot u},\qquad |v|\le3\beta,\quad u\in S^3.
$$
There is no dependence of the mixing weights on this $u$. The usual action constants are absorbed in the weights. Boundary gauge invariance makes the tree coordinates unnecessary after integration.

Put $s=3\beta+v\cdot u\in[0,6\beta]$ and approximate by $e^{-3\beta}\sum_{j=0}^L s^j/j!$. The relative error is nonnegative and at most
$$
e^{-s}\sum_{j>L}\frac{s^j}{j!}
\le 2^{-(L+1)}e^{-s}\sum_{j\ge0}\frac{(2s)^j}{j!}
\le 2^{-(L+1)}e^{6\beta}=:\delta .
$$
Positivity preserves this relative estimate through every hidden integral. Orthogonal projection $Q_j$ in just this coordinate minimizes squared error, so $\|A(I-Q_j)\|_{\rm HS}^2\le\delta^2\|A\|_{\rm HS}^2=\delta^2$. The projections commute. Decompose their joint eigenspaces, or telescope their product, to obtain $I-Q\le\sum_j(I-Q_j)$ on tree-independent functions. It follows that $r=\|A(I-Q)\|_{\rm HS}^2\le N\delta^2$. No positivity of the projected kernel is needed.

**CHECKED.** In the split $Q\oplus(I-Q)$ the positive matrix $A^*A$ has diagonal blocks $G,H$ of traces $1-r,r$ and off-diagonal block $C$. Thus $P=\mathrm{Tr}\,G^2+2\|C\|_{\rm HS}^2+\mathrm{Tr}\,H^2$. Cauchy applied to the columns of $A$ in adapted orthonormal bases gives $\|C\|_{\rm HS}^2\le(1-r)r$. Also $\mathrm{Tr}\,H^2\le r^2$. This proves (9). The kernel checks in [ModeBudget.lean](../../../work/2026-12-22/b05/ModeBudget.lean) cover the scaled block arithmetic, total error allowance and numerical comparison below. See output. The Hilbert space and Wilson arguments are by hand.

## A failure already in degree one

**CHECKED comparison outside the Wilson family.** Independent conjugation of every loop is too aggressive. Write $u=(u_0,\mathbf u)$ and $v=(v_0,\mathbf v)$ for two independent Haar quaternions. The function
$$
f(u,v)=\frac4{\sqrt3}\mathbf u\cdot\mathbf v
$$
is invariant under simultaneous conjugation and has mean zero under separate conjugation. Its squared norm is one since each imaginary component has second moment $1/4$ and distinct components are orthogonal. It is a polynomial of degree one in each chord. The kernel $1+\tfrac18 f(x)f(y)$ on pairs of such loops is positive semidefinite and pointwise at least $1/3$. Normalize by its Hilbert–Schmidt norm. Projection onto functions only of the two individual traces gives normalized purity one. Full purity is $(64^2+1)/65^2$, with loss $128/4225>1/100$. The direction missed here is measurable from the additional trace of $uv$, since $\operatorname{Re}(uv)=u_0v_0-\mathbf u\cdot\mathbf v$.

**ARGUED next test.** A proposed projected potential should first distinguish two configurations with the same individual traces but different $\operatorname{Re}(uv)$. Test it on the two-dimensional span of $1,f$ before using it on Wilson data. For actual Wilson data one may sum principal two-by-two minors. For an orthonormal basis of the retained space,
$$
1-P_L=\frac{2\sum_{a<b}(G_{aa}G_{bb}-|G_{ab}|^2)}{(\mathrm{Tr}\,G)^2}.
$$
**CHECKED.** This is the expansion of the difference of the two traces in the definition of $P_L$. Each summand is a nonnegative Gram determinant, the squared area of the corresponding pair of columns of $A$. A partial sum gives a lower bound only with the full trace denominator or an upper bound on it. The example defeats separate class projection as a general principle. It supplies no lower bound on this particular direction for Wilson data.

**ARGUED limits.** The error allowance in (9) is uniform, but the retained degree grows as $O(\beta+\log N)$ and the matrix may still have exponentially many rows. Interior integrals remain to be bounded. An abelian model with the same linear single-link dependence has the same tail argument. Nonabelian information has to enter (10). No claim here establishes (10), a continuum limit, or a mass gap.
