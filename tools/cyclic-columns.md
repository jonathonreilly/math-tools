---
name: Bound a trace by rotating closed block paths
does: Converts weighted column inequalities on normed blocks into a trace bound that retains the entire multiplicity profile.
use_when: A one-step estimate is in a sum of coefficient norms and a spectral floor loses too much information about excited states.
kind: decay-and-gaps
field: Operator theory and lattice gauge theory
status: conditional
checked: Codex derived the trace comparison and truncation argument. Lean checked the dyadic averaging step in work/Cyclic.lean. No interacting weak-coupling input is proved.
source: https://doi.org/10.5281/zenodo.25643468 §§2.2–2.4, pp. 6–7, (2.4)–(2.7) supply the motivating column bounds. The trace theorem below is a new deduction here.
found: 2026-12-28
---

## Statement

**CHECKED here.** On a finite direct sum of real or complex normed spaces $X_i$ of dimensions $m_i$, write $T=(T_{ji})$. Suppose $w_i>0$, $q_i\ge0$ and for every $v\in X_i$
$$
\sum_j w_j\|T_{ji}v\|_j\le q_i w_i\|v\|_i .
$$
For every integer $n\ge1$,
$$
\boxed{\quad |\operatorname{Tr}T^n|\le\sum_i|\operatorname{tr}(T^n)_{ii}|
\le\sum_i m_i q_i^n .\quad}
$$
One needs only the sum **after** applying the maps to the same vector. The result holds for arbitrary internal norms, and equality occurs for scalar diagonal blocks.

**CHECKED heat version.** Let $D$ act as $d_i I$ on $X_i$, $d_i>0$. Suppose $V$ has the displayed column bound with $s_i\ge0$ in place of $q_i$. For $t>0$,
$$
\sum_i|\operatorname{tr}(e^{-t(D+V)})_{ii}|\le\sum_i m_i e^{-t(d_i-s_i)} .
$$

## Why it works

**CHECKED.** Absorb the weights into the block norms. Divide each input column by $q_i$ to obtain $C$, taking a zero column when $q_i=0$. For fixed $i$ and a unit vector there, the sum of the norms of its images along all paths of length $n$ starting at $i$ is at most one by induction. Restrict to paths returning to $i$. Choose a unit basis with dual functionals of norm one by maximizing absolute determinant over tuples of unit vectors. Replacing a column proves the dual claim. Expanding trace in this basis bounds the sum of absolute traces of all these returning $C$-words by $m_i$.

For a closed path with successive input indices $i_0,\dots,i_{n-1}$ multiply its absolute $C$-trace by $\prod_k q_{i_k}$. Bound this product by $n^{-1}\sum_k q_{i_k}^n$. **Rotate the root** in the sum over all ordered closed paths. The absolute trace is unchanged by cyclic permutation even across rectangular maps. Each position therefore contributes the same rooted sum. Periodic words cause no divisibility issue since rotation is a bijection on tuples. Apply the preceding $m_i$ bound. [Lean](../work/2026-12-26/b31/Cyclic.lean) checks the dyadic version of the averaging inequality for any positive additive functional invariant under the indicated rotations. The invariant weight on paths and the general arithmetic-geometric mean argument are by hand.

For heat use $T=I-t(D+V)/n$ with $n\ge t\max_i d_i$. Its column bounds are $1-t(d_i-s_i)/n$. Take $n\to\infty$ at fixed finite dimension.

## Limits

**CHECKED.** For countably many finite-dimensional blocks one needs identification of the limiting diagonal traces. It suffices that finite compressions of the generator give convergence of each fixed heat block and that the true heat trace equals the diagonal sum. Apply the finite estimate and Fatou. A [sufficient approximation argument](../work/2026-12-26/b31/trace.md) uses uniform tails of the differentiated heat orbit on polynomial data. Without such an argument there is no automatic passage from formal infinite matrices.

**CHECKED.** A bound on each individual output with no summation is insufficient. The all-ones matrix has entries bounded by one but the trace of its square is the square of the dimension. A bad choice of blocks can also make the right side enormous even for a small true trace.

## Tried on

- **CHECKED / ARGUED · Yang–Mills (2026-12-28), worked conditionally on the Hamiltonian bounds, open for Wilson.** With the [shared return](shared-return.md) norm one can charge the lowest band at rate $(1-\delta)E$ and all higher labels at $2(1-\delta)d_i/3$. See the [calculation](../work/2026-12-26/b31/trace.md). For the normalized Wilson transfer modulo the vacuum on each rectangle, $\sum_i m_i q_i^D\le1/3000$ suffices at even $D$. Test first whether a diverging number of local blocks have $q_i^D$ bounded below. That alone kills this certificate. A simultaneous norm estimate and a summable profile at fixed physical resolution are still needed.
- **ARGUED · Transfer operators beyond gauge theory.** Try a sector decomposition when a global operator norm bound cannot see rapidly decaying high sectors. A signed cancellation across paths will be lost.
