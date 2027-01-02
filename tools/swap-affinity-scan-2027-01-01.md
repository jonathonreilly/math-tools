---
name: Swap affinity under approximate reconstruction
does: Converts an approximate local decoder into a lower bound for thermal purity with a sharper error allowance in angle coordinates.
use_when: Two slices can be generated from cheaper records and a bound in total variation is available.
kind: comparison
field: Probability and transfer operators
status: conditional
checked: CHECKED the fourth-norm comparison, sharp leading loss for general laws, unequal-cut bound and old comparison by hand. The Wilson input remains open.
source: 24 December 2026 scan §§2,8. https://doi.org/10.5281/zenodo.25552433 Theorems 2–3, Corollary 5. https://github.com/arivero/ym-gap/blob/76f14297cc0a089842701e1cfdf0850ea1cd31e2/notes/stopped-purity.md §1. https://github.com/rgbeast/pc141-grid/blob/3e0409704717fda188f77dafdf4e04d67f883786/paper.pdf Corollary 2. https://arxiv.org/pdf/2612.45508#page=2 pp. 1–2 for generalized quadrangles. The angle bound is derived here.
found: 2027-01-01
---

## Statement

**CHECKED.** For a joint probability $J$ on standard Borel spaces, let $S(J)$ be the affinity of two independent copies with their image under interchange of the two second coordinates. On a finite table
$$ S(J)=\sum_{a,a',b,b'}\sqrt{J_{ab}J_{a'b'}J_{ab'}J_{a'b}}. $$
Let $Q$ be obtained from a record pair $p$ by separate Markov channels, with $\operatorname{TV}(J,Q)\le\varepsilon\le1$ in supremum convention. Then
$$
 \arccos(S(J)^{1/4})\le\arccos(S(p)^{1/4})+\arccos(1-\varepsilon).
$$
The older form $\sqrt{1-S(J)}\le\sqrt{1-S(p)}+2\sqrt{2\varepsilon}$ also holds.

For opposite slices on an even period $D$ with symmetric nonnegative transfer kernel $T$ and positive finite traces $Z_D,Z_{2D}$, $S(J)=Z_{2D}/Z_D^2$. For a bounded such kernel on a finite reference space, with any two distinct time slices at period $D\ge2$ and any conditioning event of probability $q>0$, one has $q^2 S(J_{\rm event})\le S(J)\le Z_{2D}/Z_D^2$.

## Why it works

**CHECKED.** The channel on two copies commutes with the swap. Cauchy–Schwarz gives $S(Q)\ge S(p)$. In a finite partition view $U=\sqrt Q,V=\sqrt J$ entrywise as unit Hilbert–Schmidt vectors. Their pairing $A$ is affinity and $a=\|U\|_4=S(Q)^{1/4}$ is a Schatten norm. Set $W=UU^*U/a^3$. Then $\|W\|_2^2=\sum\sigma_i(U)^6/a^6\le1$ and $\langle U,W\rangle=a$. Schatten Hölder and orthogonal decomposition along $U$ give
$$
 \|V\|_4\ge\langle V,W\rangle\ge Aa-\sqrt{1-A^2}\sqrt{1-a^2}.
$$
Use $A\ge1-\varepsilon$. The cosine formula gives the claim. On increasing finite product partitions generating the two spaces, affinities converge by conditional expectation of the two densities with respect to their sum, $L^1$ convergence and continuity of square roots in $L^2$. Apply this also to the doubled spaces and swapped measures. The older inequality follows by applying $I-\mathrm{swap}$ to $\sqrt{J^{\otimes2}}-\sqrt{Q^{\otimes2}}$ and bounding its norm by twice the original norm. Two successive conditional replacements costing $\delta$ each give $\varepsilon\le2\delta$.

At separation $j$ the slice density is the pointwise product of $T^j,T^{D-j}$ divided by $Z_D$. Put them alternately around the four-cycle and repeat with the other coloring. Cauchy–Schwarz bounds the integral of the geometric mean by $Z_{2D}$. At opposite times the colorings agree. The event estimate uses $J\ge qJ_{\rm event}$ in all four factors.

## Limits

**CHECKED.** Coarsening the record can reject a target but cannot certify it. A shared fair bit gives $S=1/2$. For independent records the new guarantee is $S(J)\ge(1-\varepsilon)^4$. Moving the diagonal of a uniform $m\times m$ table to one new cell in a new row and column has $\varepsilon=1/m$ and $S(J)=(1-1/m)^4+(m-1)/m^4+1/m^2$, sharp to first order for general laws. One can impose exact marginals and positive spectrum simultaneously as follows.

**CITED.** Swartz, pp. 1–2, recalls generalized quadrangles of order $(q,q^2)$ for prime powers $q$. **CHECKED.** In the point graph let $B$ be adjacency, $d=q(q^2+1)$ the degree and $v=1+d+q^4$ the number of points. Adjacent and nonadjacent pairs have respectively $q-1$ and $q^2+1$ common neighbors by projection to a line. Thus $B$ has nonconstant eigenvalues in $\{q-1,-(q^2+1)\}$ by counting two-step walks. From the independent uniform table delete the adjacent cells and move their mass in each row to that row's diagonal. Symmetry preserves both marginals. Total variation is $\varepsilon=d/v$, and the entrywise square root is
$$
 U=(\mathbf{1}\mathbf{1}^T-B+(\sqrt{d+1}-1)I)/v\succeq0.
$$
Its leading singular value is $s=1-\varepsilon+O(q^{-5/2})$. Since the remaining fourth powers sum to at most $(1-s^2)^2$, the swap value is $1-4\varepsilon+O(\varepsilon^2)$. Constant records with separate true marginal decoders produce the uniform law. Intermediate positive transfer kernels and locality are extra assumptions outside this example.

## Tried on

- Yang–Mills mass gap (2027-01-01) · **ARGUED · Open.** The December three-dimensional input for $q$ square cells at mesh $K$ and thickness $L$ costs $4q\exp(-c\lfloor L/K^6\rfloor)$. A shared unconditioned plaquette between cell interiors invalidates a factorization. The January four-dimensional candidate uses separated neighborhoods of opposite cuts with a joint law on sparse letters. The companion sparse-screening entry carries over the geometry to even rectangles using the local lemmas. Control of the record law remains open. With independent records the $15/16$ purity test now allows $\varepsilon\le1-(15/16)^{1/4}$.
