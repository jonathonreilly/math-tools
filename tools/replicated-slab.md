---
name: Even Schatten bounds for deleting bad paths in a Wilson slab
does: Bounds the full singular-value cost of marking mixed plaquette sets by reflecting the same event around a periodic time circle.
use_when: A local cutoff need not preserve operator positivity and the error must allow many excited states.
kind: decay-and-gaps
field: Lattice gauge theory
status: claimed
checked: CHECKED by Codex — hand proof via repeated reflection and four directional traces, finite moment inequality and threshold arithmetic in Lean 4.36.0
source: https://github.com/marikgoldstein/qed3-mass-gap/blob/ae798153b56caf21b5efdfac843fa8aeece07744/paper/mass_gap_abelian_higgs_3d.pdf §2 (2.4), §10.1 and Appendix B motivate the question only. Derived here using library entries plaquette-moments and slab-purity. See also marked-transfer-window.
found: 2026-12-26
---

## Statement

ARGUED here. On a periodic spatial rectangle of three integer lengths at least 3 use SU(2) Wilson transfer $T$ on gauge-invariant boundary functions with Haar probability. The factor per geometric face $f$ is $e^{-\beta d_f}$, $\beta>0$, $d_f=1-\operatorname{Re}\operatorname{tr}(U_f)/2$. Each step has half the spatial action on either boundary. Write $Z_n=\operatorname{Tr} T^n$ at time length $n$. Let $K=T^\ell$ for an integer $\ell\ge1$.

Take a nonempty set $S$ of distinct faces in the slab, allowing temporal faces and spatial faces on **interior** slices. Let $A$ be the same path kernel with a measurable gauge-invariant multiplier of modulus at most one supported on $\sum_{f\in S}\beta d_f\ge u |S|$, $u>0$. For every even integer $p\ge2$ with $p\ell\ge3$ and $0<\theta<1/2$,
$$
\frac{\|A\|_{S_p}}{\|K\|_{S_p}}\le
\left[e^{-\theta u}(1-2\theta)^{-3/4}\right]^{|S|},
\qquad \|K\|_{S_p}^p=Z_{p\ell}.
$$
Here $\|A\|_{S_p}=(\sum_i s_i(A)^p)^{1/p}$ uses all singular values with multiplicities. Taking even $p\to\infty$ gives the operator norm version. This estimate is independent of the three spatial sizes.

## Why it works

CHECKED by hand. Write $\|A\|_{S_p}^p=\operatorname{Tr}(A^*A)^{p/2}$ and integrate the kernels cyclically. These integrals are absolutely convergent on the compact group. The adjoint reverses a slab and conjugates its multiplier. The unmarked weights glue to the periodic Wilson law because each end contributes half a spatial weight. The marked faces on the $p$ copies are **all distinct**. Taking absolute values therefore bounds the trace divided by $Z_{p\ell}$ by the probability that all $p$ tests pass. No independence is asserted. A bound for just one failed slab would lose a factor $p$ in the exponent after taking the root.

Here is the needed rectangular version of the plaquette-moments argument. For a set of faces all containing direction $j$, take $j$ as time of period $n$. Insert $e^{b\beta d_f}$ on those faces with $0<b<1$. A modified step $L_t$ with $h_t$ such faces has
$$0\le L_t\le(1-b)^{-3h_t/2}T_j$$
by the SU(2) convolution comparison proved in [marked-transfer-window](marked-transfer-window.md), tensoring within one step, gauge projection and the spatial half-weights. CITED Schatten Hölder and eigenvalue min–max give
$$|\operatorname{Tr}\prod_t L_t|\le\prod_t(\operatorname{Tr}L_t^n)^{1/n}
\le (1-b)^{-3\sum_t h_t/2} Z_{p\ell}.$$
The unchanged partition integral is the same in every choice of time. For general faces, use $b=2\theta$ in each of four directions. Every face is counted twice. Hölder with four exponents 4 gives a moment cost $(1-2\theta)^{-3/4}$ per face. The combined threshold supplies $e^{-\theta u p|S|}$. Take the $p$th root. At $p=2$ the calculation also follows by first fixing the two ends and squaring the conditional marked expectation under their law with density $K^2/Z_{2\ell}$.

**CHECKED uniform deletion rule.** Let $M$ count the eligible faces, with adjacency by a common link. Exclude a path if any connected set of at least $j\ge1$ eligible faces has mean $\beta d_f\ge32$. Call the retained kernel $B$. If $128^j\ge M$, then
$$
\|K-B\|_{S_p}\le\delta\|K\|_{S_p},\qquad
\delta=\frac{M}{400}\frac{128}{127}128^{-j}\le\frac1{60}.
$$
Indeed at $\theta=7/16$ the factor is $8^{3/4}e^{-14}\le5(2/5)^{14}\le1/(400\cdot128)$. There are at most $M\,400^{i-1}$ sets of size $i$ by a traversal of a spanning tree in a graph of maximum degree $4\cdot5=20$. Assign a path to the first witnessing set in a fixed order, apply the bound to each disjoint part and sum the geometric series. This pays for every possible root. Increasing $j$ by $k$ gives another $128^{-k}$. Also $\|B\|_{S_p}\le\|K\|_{S_p}$, directly from the cyclic integral with indicators.

## Limits

The restricted kernel need not be positive semidefinite, or even symmetric. The argument gives a norm comparison, never an inequality for every relative quadratic form. A mark on an end spatial slice could be counted twice at a seam. Move that slice inside the window first. The action threshold and minimum size are both essential to the stated cost. Small defects, seams and slowly varying near-flat fields remain. The hand proof uses the character expansion, trace identities and standard Hilbert space theorems. Lean covers only the algebra described below.

## Tried on

- **Yang–Mills (2026-12-26) · ARGUED, open.** For each of the four successive rectangular doublings from side $D\ge16$ to $2D$, take the axis about to be doubled as time and $\ell=\lfloor D/16\rfloor$. Use the deletion rule at $p=16$. A sufficient test on each retained kernel is
$$
\inf_{\operatorname{rank} R\le1}\|B-R\|_{S_{16}}\le (7/12)\|B\|_{S_{16}}.
$$
For example, writing $s_1\ge s_2\ge\cdots$ for its singular values, it suffices that $s_2\le(9/20)s_1$ and $\sum_{i>1}s_i^2\le4s_1^2$. Then $\sum_{i>1}s_i^{16}\le4(9/20)^{14}s_1^{16}\le(7/12)^{16}s_1^{16}$. A large Hilbert–Schmidt tail can still pass the original test.

CHECKED. By the triangle inequality, $K$ has relative rank-one error at most $7/12+1/60=3/5$ in $S_{16}$. By singular-value min–max (adding a rank-one map displaces each index by at most one), at most $r=(3/5)^{16}\le1/3001$ of $Z_{16\ell}$ lies outside the largest eigenvalue contribution. For $D\ge16\ell$ the fraction cannot increase, since every ratio to the largest eigenvalue decreases under further powers. Thus
$$
 2\log Z_D-\log Z_{2D}\le-2\log(1-r)\le2r/(1-r)\le1/1500 .
$$
Each $Z$ in this display holds the three transverse lengths fixed. Summing these four bounds with weights $8,4,2,1$ gives $1/100$ for the cubic defect, including odd $D$. [Replicas.lean](../work/2026-12-23/b01/Replicas.lean) checks the moment inequality for arbitrary finite lists, the powered loss, rational constants and weighted sum. The infinite-list version follows by monotone partial sums.

CHECKED abelian control. Replace the half-trace by $\cos t$ on U(1). Convolution eigenvalues are $e^{-b}I_{|k|}(b)$, and the adjacent quotient proof works starting at index zero. Put $r=I_1/I_0$. Differentiation under the integral and integration of $(\sin t\,e^{b\cos t})'$ give $r'=1-r^2-r/b$. Then $r>1-1/b$ for $b>0$. For $b\le1$ this follows by positivity, and at a first contact above 1 the derivative would be $1/b>1/b^2$, impossible for a crossing from above. Thus $b e^{-b}I_0(b)$ increases. The one-link comparison costs a power 1 instead of $3/2$, giving the even better factor $(1-2\theta)^{-1/2}e^{-\theta u}$. This proves that the deletion rule itself has no nonabelian selectivity.

ARGUED. First try to falsify the retained test. Two singular values with $s_2/s_1\ge3/5$ already fail it, since the tail fraction is at least $(3/5)^{16}/(1+(3/5)^{16})>(7/12)^{16}$. A two-dimensional test subspace gives a lower bound on $s_2$ but needs an upper bound on $s_1$. The trace comparison itself survives an abelian analogue. A genuinely selective estimate must enter at the retained kernel. No such estimate, strict weakening of the original open problem, or gap is claimed.
