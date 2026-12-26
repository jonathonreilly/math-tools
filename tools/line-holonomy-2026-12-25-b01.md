---
name: Summing spins on a line at the linear mixing scale
does: Give uniform density bounds for SU(2) products even under separated alternating tests and bound the cost of Gauss projection.
use_when: The cutoff changes the concentration of independent conditional increments and every representation must be summed.
kind: decay-and-gaps
field: Compact group harmonic analysis and lattice gauge theory
status: conditional
checked: CHECKED by hand including the blocked product, matching lower scale, transfer comparison and failure tests. Lean checks scalar ingredients only.
source: https://arxiv.org/pdf/2612.39852v1 §3.2 Lemma 3.5 (polynomial only). Develops LIBRARY line-holonomy, 2026-12-22, using staple-commutator and crossed-blocks here.
found: 2026-12-26
---

## Statement

**CHECKED here.** Assume conditionally independent SU(2) links $g_i$ given an exterior. Each law is a fixed left and right translate of
$$d\mu_{\kappa_i}(g)=Z_{\kappa_i}^{-1}e^{-\kappa_i(1-x(g))}\,dg,\quad x(g)=\mathrm{tr}(g)/2,\quad 0\le\kappa_i\le K-4,\quad K\ge4,$$
with Haar probability $dg$. Inversion is harmless. Use conditional expectations and norms throughout. Write $H=g_1\cdots g_n$,
$$B=(3\pi e/4)K^{3/2},\qquad p=1-3/(2K),\qquad r=1-1/(75K^2).$$

1. If $n\ge4$ the density of $H$ satisfies $\|f_H-1\|_\infty\le\delta_n$. One may use $\delta_n=B^2p^{n-4}$. **New bound.** For $n\ge4+K$ take the smaller of this and $2\cdot10^8 p^{n-4-K}$. In particular, with $L=4+\lceil16K\rceil$, $\delta_L\le1/10$.
2. For $n=2m$, $m\ge4$, let $a$ read all even links and $b$ all odd links, with arbitrary scalar complex $L^2$ weights. The pushforward to $H$ of $ab$ times the original probability has continuous density $F$. Then
$$\|F-\mathbb E[a]\mathbb E[b]\|_\infty\le E_m\|a\|_2\|b\|_2.$$
One may use $E_m=B^4 r^{m-4}$. **New bound.** For $J=\lfloor m/(2L)\rfloor\ge4$, also take the minimum with
$$ (11/10)^4(11/20)^{J-4}. \tag{1}$$
Thus $m/K\to\infty$ suffices even for separated alternating tests. No factor growing with $K$ remains in (1).
3. On a four-dimensional periodic rectangular SU(2) Wilson lattice, use Haar links and weights $\exp(\beta x(U_p))$, $\beta\ge0$. Take $K=4+6\beta$, time period $n\ge4$, other periods at least three with product $M$. Write $Z_n^0$ for the integral with **all temporal links set to identity**, $Z_n$ for the ordinary integral. Then
$$0\le\log Z_n^0-\log Z_n\le M\log(1+\delta_n)\le M\delta_n. \tag{2}$$
The error of making this replacement in each of four successive rectangular doublings of a side-$D$ box, always taking time along the side being doubled, totals at most $240D^3\delta_D$ with the telescoping weights. It tends to zero for $\beta=O(\log D)$, more generally for $D/K-2\log D\to+\infty$.

## Why it works

**CHECKED spin sum.** CITED Peter–Weyl and Schur orthogonality. SU(2) has one irreducible $\rho_d$ per positive integer dimension $d$. A measure $\eta$ has a continuous density within
$$\sum_{d\ge2}d^2\left\|\int \rho_d\,d\eta\right\|_{\mathrm{op}}$$
of its total mass if this series converges. This follows by absolute uniform Fourier inversion and uniqueness on matrix coefficients. The constant term in part 2 factors by independence.

By [staple-commutator](staple-commutator.md), one unweighted link has mean matrix of norm at most
$$p_d=\min\{p,\sqrt B/d,1-\min(d^2/K,1)/120\}.$$
Translation acts by unitary matrices. Multiply the bounds by independence. Spending four factors on the tail $\sqrt B/d$ and using $\sum_{d\ge2}1/d^2\le1$ gives the earlier $\delta_n$. For the improvement reserve $n-4-K$ powers for $p$. For $d^2\le K$ use the next $K$ powers for $e^{-d^2/120}$ and bound the four leftover factors by one. For $d^2>K$ use $e^{-K/120}$ and spend four on the tail. Splitting a nonnegative power this way also works for real $K$. The remaining sum is bounded by
$$\sum_{d\ge2}d^2 e^{-d^2/120}+49K^3e^{-K/120}
\le 120\cdot241\cdot121+49(360/e)^3<2\cdot10^8.$$
Use the geometric second moment at $120/121$ and maximize $u^3e^{-u/120}$. At $L$ the reserved part costs at most $e^{-45/2}$ and $(8/3)^{22}>2\cdot10^9$.

**CHECKED alternating lists.** For $v_i=g_{2i-1},u_i=g_{2i}$ the crossed bound from the same companion gives the matrix coefficient estimate $\min(r,B/d)^m\|a\|_2\|b\|_2$. Take arbitrary unit vectors times the scalar weights to test the operator norm. Four pairs suffice for the earlier sum. For the improved estimate freeze the $u$'s in the first $L$ pairs and the $v$'s in the next $L$, repeatedly. Freeze all leftovers. Each remaining half is a product of $L$ independently translated increments with density at most $11/10$ by part 1. [Crossed blocks](crossed-blocks.md) therefore bounds the coefficient by $(11/(10d))^J\|a\|_2\|b\|_2$. Spend four blocks on summability and bound $d\ge2$ in the rest. This proves (1).

**CHECKED formal scope.** With $A=11/10,\ z=11/20,\ k=J-4$, the [Lean finite sum](../work/Blocks.lean) checks $\sum_{d=2}^{N+1}d^2 q_d^{k+4}\le A^4 z^k$ for $0\le q_d\le z,\ d q_d\le A$, using the reciprocal sequence $1,1/2,1/3,\ldots$ as input. It checks the two integer constants above as well. See the [kernel log](../work/Blocks.log). Conditional independence, Fourier analysis and passage to a continuous density are hand arguments.

**CHECKED transfer comparison.** No temporal plaquette meets the same straight temporal line twice. Given all other links, the links in the line are independent with the six-staple laws above. Test any nonnegative function of the $M$ holonomies. Replacing one conditional law by Haar costs at most $1+\delta_n$ and removes that line from the test. Iteration bounds the joint density by $(1+\delta_n)^M$ without assuming independence between lines. The density is continuous since changing the last link on each line to the product has unit Haar Jacobian. Thus the bound holds at the identity tuple.

Gauge-transform by successive partial temporal products at each site, starting at identity. This fixes the first $n-1$ links and puts the product on the seam. For fixed temporal variables this changes the spatial links by Haar-preserving translations. The joint density at identity is precisely $Z_n^0/Z_n$. To check its sign use spatial configurations $X,Y$ and one-slice spatial weight $w$. The transfer
$$T(X,Y)=\sqrt{w(X)w(Y)}\prod_e e^{\beta x(X_eY_e^{-1})}$$
is positive semidefinite by the exponential series of the quaternion dot product, a sum of tensor-power Gram kernels. It is Hilbert–Schmidt and commutes with spatial gauge averaging $P$, an orthogonal projection. The seam gives $Z_n=\mathrm{Tr}(PT^n)$ and $Z_n^0=\mathrm{Tr}(T^n)$ by cyclic integration of Hilbert–Schmidt factors. The omitted trace is nonnegative. This proves (2). The normalized plaquette weight $e^{\beta(x-1)}$ gives the same ratio.

At a doubling the absolute error is $|2e_D-e_{2D}|\le2M\delta_D$ for $e_n=\log(Z_n^0/Z_n)$ by monotonicity of the bounds. Use $M\le8D^3$ and weights $8,4,2,1$. Since $p^{D-4-K}\le\exp[-3(D-4-K)/(2K)]$, the stated regime follows.

## Limits

**CHECKED scale by a different argument.** Take all increments central with $\kappa=K-4>0$. In $t=1-x$ their density is proportional to $t^{1/2}e^{-\kappa t}\sqrt{(2-t)_+}$. The last factor decreases, hence reduces the mean of the gamma law, by the sign of the covariance of two oppositely monotone functions. Thus $1-\mathbb E x\le3/(2\kappa)$. For large $K$ independence gives
$$\|f_H-1\|_\infty\ge|\mathbb E x(H)|=(\mathbb E x)^n\ge (1-3/(2\kappa))^n.$$
Here $|x|\le1$ and its Haar mean is zero. Even the tests $a=b=1$ preclude uniform convergence when $n/K$ stays bounded as $K\to\infty$. This checks the length scale. The constants are coarse. For products of independent **commutators** the scale differs. The one-pair mean of $x$ is $1-\tfrac43(\mathbb E(1-x^2))^2\ge1-12/\kappa^2$ by the axes computation, so the same obstruction there lasts to order $K^2$.

**CHECKED failure for a matching character.** For $C(u,v)=\chi_d(v_1u_1\cdots v_m u_m)$ set $J_*(C)=\inf\sum_i\|a_i\|_2\|b_i\|_2$ over separate-product expansions converging in $L^2$. The kernel has finite rank by expanding the trace. The infimum is its sum of singular values, by the singular decomposition and pairing with the partial isometry matching singular bases. By part 1, $\|C\|_{HS}^2\ge1-\delta_{2m}$. Taking a trace in the crossed operator bound costs at most $d$. For $d\ge2$ this gives
$$J_*(C)\ \ge\ \frac{1-\delta_{2m}}{d\min\{r^m,(11/(10d))^J\}}.$$
Indeed the squared singular values sum to at most their maximum singular value times their sum. At Haar both lists of cyclic matrix entries in the trace expansion are orthonormal after scaling by $d^{m/2}$ on each side. They pair by a permutation. All $d^{2m}$ singular values equal $d^{-m}$, so $J_*(C)=d^m$ exactly cancels the per-pair Haar contraction. In U(1) separate weights can cancel the character on each list with norm one.

**CHECKED failure of a gap inference.** Tensor a transfer with a gauge-trivial independent two-state system of eigenvalues $1,s$ for $0<s<1$. The ratio in (2) is unchanged. The doubling defect increases by $\log[(1+s^n)^2/(1+s^{2n})]$, tending to $\log2$ when $n(1-s)\to0$. This tests the inference, leaving the Wilson claim intact.

## Tried on

- Yang–Mills mass gap (2026-12-26) — CHECKED. The projection cost vanishes on the proposed scaling. The comparison still leaves the invariant states. Even the adjoint loop ($d=3$) defeats inexpensive separation by the calculation above. ARGUED, open. Test a genuine seam observable after volume subtraction for a decomposition whose norm sum grows more slowly than $(20/11)^J$. A surviving matching character with no compensating coefficient or cancellation kills this route.
