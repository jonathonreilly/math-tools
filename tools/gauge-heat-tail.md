---
name: Heat smoothing of gauge orbits by counting supports without leaves
does: Bound the squared distance to product Haar of an arbitrary smoothed gauge law by connected supports of at least the girth.
use_when: A count over all single-link modes loses a power of the volume and the unsmoothed law may be singular.
kind: bound
field: Lattice gauge theory and harmonic analysis
status: claimed
checked: CHECKED by Codex using a per-degree projection bound and a matching lower example on disjoint cycles. Numerical tail constants kernel-checked in work/Checks.lean.
source: Local proof here and ../pressure.md §3, extending the observation experiment inspired by https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-free-uniform-spanning-forest-is-a-factor-of-IID-September-25-2026/The-free-uniform-spanning-forest-is-a-factor-of-IID-September-25-2026.pdf §4. The paper makes no gauge claim.
found: 2026-12-26
---

## Statement

CHECKED by hand. Let a finite simple graph have $n\ge1$ edges, one orientation per edge, no cycle shorter than $g\ge3$, and line graph of maximum degree at most $L\ge1$. Let $\mu$ be any probability law of SU(2) links invariant under all vertex transformations $U_{xy}\mapsto h_x U_{xy} h_y^{-1}$. Smooth each link independently for time $s>0$ by the heat semigroup on the unit round $S^3$, generator $\Delta$. Call the density against product probability Haar $p_s$. Put
$$
 a(s)=\sum_{\ell\ge1}(\ell+1)^2 e^{-2\ell(\ell+2)s},\qquad
 C=\frac{n L^{2(g-1)}a(s)^g}{1-L^2 a(s)} .
$$
If $L^2a(s)<1$ then $\int(p_s-1)^2\le e^C-1$. When $C<1$ the bound $C/(1-C)$ also works. For forests the left side is zero.

## Why it works

CITED elementary spherical harmonics on $S^3$. Degree $\ell$ has eigenvalue $-\ell(\ell+2)$ by radial separation in four dimensions. The dimension is $\binom{\ell+3}3-\binom{\ell+1}3=(\ell+1)^2$ by harmonic decomposition. For an orthonormal basis the sum of squared moduli at a point is constant by rotations and equals the dimension by integration. For a fixed list of edge degrees, Jensen applied to the vector of all tensor-basis evaluations under $\mu$ bounds its squared coefficient norm by the product of dimensions. Heat contributes the displayed exponential weights after squaring.

Any set of nonzero degrees with a leaf gives zero. Averaging the gauge there Haar-averages just one nonconstant harmonic. Thus every nonempty connected component of the support contains a cycle and has at least $g$ edges. Summing over all positive degrees costs at most $a$ per edge. There are at most $nL^{2(k-1)}$ connected sets of $k$ edges, since a depth-first tree traversal in the line graph has $2(k-1)$ steps and records the visited set. Their total weight for $k\ge g$ is at most $C$. Dropping incompatibility among distinct components bounds the nonempty families by $\prod_B(1+a^{|B|})-1\le e^C-1$. For $C<1$ use the geometric series. This proves the claim by Parseval even for a singular initial measure.

For a three-dimensional periodic cubic graph of sides at least four take $L=10,\ g=4$. If $s\ge\log(10000 n^{1/4})/6$ then $q=e^{-6s}\le1/(10000n^{1/4})$. Bound each exponential by $q^\ell$. The ratio of successive majorants is at most $9q/4<1/2$, so $a\le8q\le1/(1000 n^{1/4})$. Consequently $C\le1/900000$ and $\int(p_s-1)^2\le1/899999$.

## Limits

This endpoint allows the noise time to grow with volume. CHECKED the order cannot improve for arbitrary invariant laws. Use $N$ disjoint $g$-cycles and the gauge orbit of the identity obtained with independent Haar vertex gauges. On each cycle the real part of the quaternion holonomy is one before smoothing and has expectation $e^{-3gs}$ afterwards. Its Haar squared norm is $1/4$, and distinct such tests are orthogonal. Bessel gives $\int(p_s-1)^2\ge4Ne^{-6gs}$. This argument also applies to edge-disjoint cycles in a larger graph. It lower bounds distance to Haar, which can be large even for identical conditional rows.

## Tried on

- Yang–Mills (2026-12-26). CHECKED every opposite-slice conditional law is gauge invariant on the observed slice, including after fixing the first slice. The large-time tail costs under $10^{-5}$ in log purity for each rectangle. The same support cancellation works on the circle with its own spectrum. It cannot decide the weak-coupling comparison.
- Cutoff for product noise on gauge orbits (2026-12-26). CHECKED on bounded-degree graphs with linearly many edge-disjoint shortest cycles, the upper and lower bounds locate the squared-distance transition to order-one accuracy in time for fixed girth. No total-variation profile asserted.
