---
name: Certifying a tensor remainder by a small positive matrix
does: Convert a rational near-sum-of-squares decomposition into a strict lower bound by collecting contractions before taking magnitudes.
use_when: An equivariant polynomial has a good approximate Gram decomposition and a few homogeneous tensor types.
kind: computation-to-proof
field: Free boundary regularity and invariant polynomials
status: proved
checked: CHECKED by Codex for the projection bound and a new diagonal weighting of the printed matrix. The 1714-term expansion and Gram tables were not reproduced.
source: https://github.com/openai/math/blob/25d68c071b/preprints/The-critical-dimension-for-one-phase-Bernoulli-minimizers-September-24-2026/The-critical-dimension-for-one-phase-Bernoulli-minimizers-September-24-2026.pdf §6.2–6.6, graph bound, interior sums and boundary reduction
found: 2026-12-22
---

## Statement

**PROVED** Suppose $\mathcal I=\Gamma+\sum_i d_i y_i^2-\sum_t e_t M_t$, with $\Gamma\ge0$, $y_i\ge0$ and $|M_t|\le L_t y_{i(t)}y_{j(t)}$. Combine equal signed terms first. Round each $L_t$ upwards to $\widehat L_t$ and form symmetric $D$ by adding $|e_t|\widehat L_t$ to a diagonal position or half to each of two off-diagonal positions. For any symmetric entrywise upper bound $B\ge D$ and positive vector $\nu$,
\[
 \mathcal I\ \ge\ \sum_i [d_i-(B\nu)_i/\nu_i]y_i^2 .
\]
**CHECKED** In the paper $y=(|w|,|z|,|\ell|,|X|)$, $d=(2/25,2/25,1/4,1)$ and
\[
 10^5 B=\begin{pmatrix}
 2571&773&2358&3087\\773&2157&926&1002\\
 2358&926&4845&4948\\3087&1002&4948&8037
 \end{pmatrix}.
\]
Using $\nu=(2400,1400,500,140)$ gives **at least $1/25$ on every square** conditional on the published reduction, improving the quoted common margin $438907/12000000$.

## Why it works

**CHECKED** The difference between the diagonal majorant and $y^tBy$ is exactly $\sum_{i<j}B_{ij}\nu_i\nu_j(y_i/\nu_i-y_j/\nu_j)^2$. This gives a cheap certificate even when unweighted row sums fail.

**PROVED** For the contraction bounds take $A$ symmetric trace-free on $\mathbb R^5$, Frobenius norm one, $X$ symmetric trace-free of rank three, $g^2+|p|^2\le1$. After eliminating Kronecker symbols and zero traces, write each matrix chain as an edge $A^k$ and each closed chain as $\mathrm{tr}(A^k)$. With $\theta=4/5$ use these factors for $L_t^2$.

- Trace of power $k\ge2$ contributes $\theta^{k-2}$, improved to $9/20$ for $k=3$.
- An edge between distinct vertices contributes $\theta^k$. A self-edge on $X$ contributes $\theta^{k-1}$ for $k\ge2$ and $5/7$ for $k=1$.
- For $h$ powers of $g$ and $b$ endpoints $p$, both positive, multiply by $(h/(h+b))^h(b/(h+b))^b$, else by one.

**CHECKED** Cauchy on the four other eigenvalues gives $\|A\|_{\rm op}^2\le4/5$. For the self-edge, project $\mathrm{sym}(\zeta\otimes A)$ onto trace-free cubics. Subtract the symmetrized metric times its trace (sum of the three placements divided by seven). The squared norm left is $|\zeta|^2/3+10|A\zeta|^2/21\le5|\zeta|^2/7$. Dualize. At most two $X$ vertices occur by degree two in the four types. After contracting vector leaves use a tensor product operator norm on parallel edges. Round by the least integer $n$ with $n^2\ge10^{10}L_t^2$ and set $\widehat L_t=n/10^5$.

## Limits

A positive Gram decomposition and the signed collection of all like terms are separate obligations. The error method can fail by ignoring cancellation between unlike contractions. The paper's boundary calculation uses a different bound. On the unit trace constraint it homogenizes even and odd degrees separately, averages over permutations and charges eleven coefficient magnitudes. Neither list of coefficients has been derived here from the underlying tables.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open, worth testing.** For a proposed invariant block integration-by-parts inequality, group the signed remainder by scalar, traceless and commutator variables. Before any large computation, test the commuting slice and ask whether a positive weight vector survives after including all boundary terms. If a required diagonal is zero or the scaled margin vanishes with lattice spacing, stop. A U(1)-blind local inequality cannot supply the physical estimate on its own.
- **ARGUED · Stable minimal cones (2026-12-22), untested.** Look for a tensor multiplier for a near-critical stability inequality, first checking any known equality cones against a proposed positive margin.
