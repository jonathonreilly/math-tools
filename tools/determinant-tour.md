---
name: Summing mixed log determinants by closed tours
does: Bounds all order-k mixed differences meeting one region by a geometric series with a tour weight.
use_when: Many separated changes affect the same determinant and counting their permutations would cost a factorial.
kind: multiscale
field: Constructive field theory
status: proved
checked: Codex checked the path-length split, rooted summation and explicit constant against the formal statement and proof. No kernel replay.
source: https://github.com/marikgoldstein/qed3-mass-gap/blob/ae798153b56caf21b5efdfac843fa8aeece07744/paper/mass_gap_abelian_higgs_3d.pdf Lemma 8.3 p. 34. https://github.com/marikgoldstein/qed3-mass-gap/blob/ae798153b56caf21b5efdfac843fa8aeece07744/lean/Paper/PaperS63.lean#L47 and https://github.com/marikgoldstein/qed3-mass-gap/blob/ae798153b56caf21b5efdfac843fa8aeece07744/lean/Paper/PaperLemma63.lean#L797.
found: 2026-12-22
---

## Statement

**PROVED** Let $V$ be a finite pseudometric space. Let the nonempty sets $R_i\subset V$, $i\in I$ finite, be pairwise disjoint and mutually at distance at least $d_0\ge0$. Suppose $a,c>0$, $B\ge0$, $\sup_x\sum_y e^{-a d(x,y)/4}\le S$. For all $z\in[0,1]^I$ suppose
\[
 M(z)=M_0+\sum_i z_i E_i=M(z)^T\ge cI,\quad
 |M(z)^{-1}_{xy}|\le(2/c)e^{-a d(x,y)},\quad
 |(E_i)_{xy}|\le B e^{-a[d(x,y)+d(x,R_i)+d(y,R_i)]}.
\]
Write $\Delta_J=\sum_{K\subset J}(-1)^{|J|-|K|}\log\det M(1_K)$, and let $t(J)$ be the minimum length of a closed walk in the complete metric graph visiting each $R_j$, $j\in J$. For any fixed $i$ and integer $k\ge2$,
\[
 \sum_{J\ni i,\ |J|=k}e^{a t(J)/2}|\Delta_J|
 \le |R_i|\left[\frac{2B}{c}\max(1,S)^3\right]^k
 e^{-a d_0(k-1)/4}.
\]

## Why it works

**CHECKED** Integrate the mixed derivative on the unit cube. It is $(-1)^{k-1}$ times a sum over cyclic orderings of traces of products $M^{-1}E_{i_1}\cdots M^{-1}E_{i_k}$, each rooted at $i$. For each perturbation entry choose a nearest point of its region to the closer endpoint. Detouring via this point has length at most the entry's three-distance cost, by $2\min(u,v)\le u+v$. Each trace therefore pays for a closed tour with three edges per insertion. Use half the exponent for the tour and a quarter for $k-1$ jumps between distinct regions. Sum the remaining quarter over walks starting at any point of $R_i$, dropping the return requirement. Each next vertex costs at most $S$. Region visits determine their indices by disjointness, absorbing the permutations in this same sum.

## Limits

**CHECKED** The estimate is for affine changes with uniform control throughout interpolation. It gives no suppression for a change of global boundary condition by itself. A principal-block deletion or nonlinear background needs a separate argument. The README lists the affine result as unused by the formal main proof. I did not verify the broader variants in the prose.

## Tried on

- **ARGUED · Pure SU(2) Yang–Mills (2026-12-22), open.** After constraining block averages, try this on a positive fluctuation Hessian with separated local changes. First test a two-region interpolation around a flat connection. Stop if gauge zeros remain, inverse decay deteriorates in block units, or $(2B/c)\max(1,S)^3 e^{-a d_0/4}\ge1$ for all allowed separations. A tour need not wind. Compare lifts before claiming cancellation in the torus difference.
- **ARGUED · Constructive four-dimensional Yang–Mills existence (2026-12-22), untested.** A multiscale determinant bound for the ultraviolet part is a separate use from generating a gap.
- Yang-Mills mass gap (2026-12-29), row 2756, gpt-6.3-astra max, four sessions, author only, not checked. Worked out on the Wilson field, one trial. Commuted the true diffusion through separated derivative slots and paid the spare derivative outside their supports. Outcome: PROVED (92)–(96). This handles all orders and arbitrarily large conditional blocks. Additive dependence can survive every mixed upper bound. Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-toolkit-chains.md).
