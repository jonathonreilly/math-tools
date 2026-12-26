# Cost of interpolating across a torus seam

**ARGUED · 2026-12-26 · hand derivation by the scan author.** This is a test prompted by [Patel, Campbell and Bouchard-Côté, §4](https://arxiv.org/pdf/2612.40430v1#page=19). The paper does not treat Wilson seams. Only the two algebraic identities below have a Lean check. No claim about the mass gap follows.

## Experiment and claim

Take integer $D\ge3$, $\beta>0$, and a common set of positively directed SU(2) links on $[0,2D)^4\cap\mathbb Z^4$, with product Haar probability. Write $A_0,A_1$ for the sums of $\frac12\mathrm{Re}\operatorname{tr}U_p$ over geometric plaquettes, respectively using shifts modulo $D$ within the sixteen subcubes and modulo $2D$ globally. A link is indexed by origin and direction, even when its destination changes. The two actions have the same constant term. At $0\le t\le1$ use density proportional to
\[
 \exp\{\beta[(1-t)A_0+tA_1]\},\qquad S=\beta(A_1-A_0).
\]
The log normalizer ratio from zero to one is $-\Phi_2(D)$. For this particular path I obtain, uniformly in $t$,
\[
 \mathrm{Var}_t S\ \ge\ B
 :=D\lfloor D/2\rfloor^2\,{2\beta^2\sin^4 h\over9e},
 \qquad h={1\over12(1+\beta)}.
\]

## Expose two links at a time

Select pairs of direction-2 links based at $(D-1,y,z,w)$ and $(D,y,z,w)$, for $0\le y<D$ and $z,w\in\{0,2,\ldots,2\lfloor D/2\rfloor-2\}$. A plaquette meeting two selected links must use them as opposite parallel sides. Their second coordinates coincide and they differ by a single transverse step. The spacing avoids wraparound adjacency in directions 3 and 4 in either geometry. Thus no plaquette meets distinct pairs. Within one pair there is exactly one common plaquette in the large torus and none in the small ones.

Condition on all unselected links. The pairs become independent and the score is a constant plus a sum of functions, one per pair. Identifying SU(2) with unit quaternions, each such function has the form
\[
 f(u,v)=\beta\langle u,Rv\rangle+g(u)+k(v)
\]
with $R$ orthogonal, since multiplication by fixed unit quaternions and inversion preserve the real norm. The single-link terms may be arbitrary.

## A uniform conditional variance bound

Let $e_i$ run over the three imaginary quaternion units. Replace $u,v$ by $u_\pm=(\cos h\pm e_i\sin h)u$ and $v_\pm=(\cos h\pm e_j\sin h)v$. The alternating four-corner sum of $f$ eliminates both single-link terms and equals $4\beta\sin^2 h\,\langle e_i u,R(e_jv)\rangle$. The matrix of inner products is a $3\times3$ submatrix of an orthogonal four-by-four matrix. Its sum of squared entries is $4-1-1+\langle u,Rv\rangle^2\ge2$. Hence the nine squared differences sum to at least $32\beta^2\sin^4 h$ pointwise.

Each translation preserves Haar measure. Each link occurs in six plaquettes per action. A translation changes its quaternion by at most $h$ in norm, so the change in log density for both links is at most $12\beta h\le1$ by telescoping, also for inverse occurrences. The two geometries have convex weights summing to one. Thus each translated squared deviation from the original conditional mean has expectation at most $e\,\mathrm{Var}(f\mid\mathrm{outside})$. By Cauchy each squared alternating sum costs at most four times the sum of the four squared deviations. The nine terms cost at most $144e\,\mathrm{Var}(f\mid\mathrm{outside})$. Dividing gives the stated per-pair bound. Add over independent pairs and use total variance.

**CHECKED.** [Lean source](../../../work/2026-12-25/b08/Seam.lean) and receipt check the deleted-row/column identity and the four-corner polynomial sum of squares over commutative rings. They do not encode the lattice, Haar comparison, inequalities or probabilistic argument. Lean 4.37.1, one thread, 700 MB allocation limit.

## Consequence and limits

For any deterministic schedule from 0 to 1 with $T$ increments and independent exact draws at their left endpoints, the log estimator equals $\sum_i\Delta t_i S_i$. Thus its variance is at least $B\sum_i(\Delta t_i)^2\ge B/T$ even before taking a central limit. With $\beta$ comparable to $\log D$, $B$ grows at least as a constant times $D^3/(\log D)^2$. The best asymptotic variance coefficient in the paper has the same lower bound for independent transitions.

This excludes bounded variance at fixed sample count for that raw estimator on that path. It leaves analytic integration of the links, other paths, correlated estimators, control variates and the true pressure difference open. In particular it sets no lower bound on the mean and provides no U(1) discriminator.
