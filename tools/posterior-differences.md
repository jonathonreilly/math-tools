---
name: Low-degree certificates by differencing subset posteriors
does: Bound masked prediction by squared mixed differences of conditional means under the actual observation law.
use_when: Structural zeros or dependence make normalized Gram recursions singular.
kind: bound
field: Planted inference
status: proved
checked: CHECKED by Codex by a separate proof using only independent reveal masks
source: https://hexagonmath.org/2612.07447v1 §§3–5, normalized certificate and Möbius closed form
found: 2026-12-28
---

## Statement

PROVED in the planted model. CHECKED the following general version. Let $Z$ be real centered in $L^2$, and $Y=(Y_i)_{i\in I}$ an arbitrary finite collection of observations, possibly dependent. Use independent Bernoulli masks $M_i$ with means $0<p_i<1$, independent of $(Z,Y)$. Let $m_C=E[Z\mid Y_C]$ and
\[
 g_B=\sum_{C\subseteq B}(-1)^{|B|-|C|}m_C .
\]
For any $f$ which is a finite sum of square-integrable functions of at most $D$ masked slots each, a slot reporting either missing or its value, and $E f^2>0$,
\[
 \frac{|E[Zf]|^2}{E[f^2]}\le
 \sum_{1\le |B|\le D}\left(\prod_{i\in B}\frac{p_i}{1-p_i}\right)E[g_B^2].
\]
It suffices that each summand have the indicated dependence. Neither a density nor independence among the $Y_i$ is needed. Means on null observation events can be arbitrary.

## Why it works

The paper projects the sign likelihood onto the desired gauge character. The projection of the residual on a subblock is the charged likelihood minus the ordinary likelihood times the conditional mean, zero even at impossible sign configurations. Inclusion–exclusion converts this into simultaneous normalized certificate equations.

CHECKED independent proof. Enlarge to the full probability space and set
\[
 W=\sum_{1\le |B|\le D}g_B\prod_{i\in B}\frac{M_i-p_i}{1-p_i}.
\]
The products are orthogonal conditional on the entire data, so $E W^2$ is the displayed sum. Expand a masked summand by its exact pattern of present and missing slots and expand the factors $1-M_i$. The resulting terms have form $f_A(Y_A)\prod_{i\in A}M_i$ for $|A|\le D$. In pairing one with $W$ only $B\subseteq A$ survive. Every survivor gets mask factor $\prod_{i\in A}p_i$ since $E[M_i(M_i-p_i)/(1-p_i)]=p_i$. Summing gives $m_A$ by inversion, so $E[fW]=E[fZ]$. Apply Cauchy. This proof works for any downward-closed class of supports with the sum restricted accordingly.

## Limits

The certificate can depend on data hidden from the estimator. This is allowed for an upper bound via duality. For unmasked data the factors diverge. The bound can exceed $E Z^2$ and requires a separate estimate of the mixed differences. I did not audit the paper's random hypergraph counts.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, open. In the two-history pairing experiment let $Z$ be the fair choice of pairing and $Y$ the observed labeled boundary variables. Thin the observations independently and price small subsets by this inequality. First test the information lost on thinning. CHECKED counterexample to any universal replacement of full information by fixed-rate thinning. If the observations are $n$ independent fair signs and $Z$ their product, all proper posteriors vanish. Full prediction is exact, thinned squared prediction is $p^n$. A Wilson-specific tail bound is necessary.
- Reconstruction below the Kesten–Stigum bound (2026-12-28) — ARGUED, try with sparse independent leaf reveals. Test whether the number of minimal subtrees overwhelms the mixed difference decay.
