---
name: Fourier capture by a single support vertex
does: Convert a conditional degree bound into a higher global cutoff by freeing edges incident to a random block.
use_when: The exposed exterior kills most symmetries but leaves large orbits on every free coordinate.
kind: bound
field: Boolean analysis
status: proved
checked: CHECKED by Codex by counting isolated block hits and deriving the bias cancellation. No Lean replay of the theorem.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-uniform-influence-bound-for-hypergraph-properties-October-5-2026/hypergraph-influences.pdf §§2–4, restriction and completion | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Sharp-Threshold-Bound-for-Monotone-Graph-Properties-September-25-2026/paper.pdf §§2–4, especially §3 Lemmas 3.1 and 3.3
found: 2026-12-22
---

## Statement

PROVED. On all $r$-subsets of $[n]$ put independent Bernoulli($p$) bits, $0<p<1$. Let $f$ be a vertex-permutation invariant indicator. Write $I$ for the sum over bits of the probabilities that forcing 0 versus 1 changes $f$. Use orthonormal products of $(x-p)/\sigma$, $\sigma^2=p(1-p)$. Take integers $2\le r<m\le n$, $k=\sigma\log(m)/64$, $L=(k/r)^{r/(r-1)}$. If $rL(m-1)/(n-1)\le1/2$, then
$$\sum_{1\le |S|\le L}\widehat f(S)^2\le 2r m^{-1/4} I,\qquad
\operatorname{Var}f\le(2r m^{-1/4}+\sigma^2/L)I.$$
For $r=2$ use $L=k^2/2$ under the same size condition. In particular for each fixed $r$ there is a finite $C_r$ giving $\operatorname{Var} f\le C_r I/(\log n)^{r/(r-1)}$ for all $n\ge r$. The graph paper gives $C_2=2^{17}$. For increasing nonconstant $f$, integrate the derivative of log odds to get width at levels $\varepsilon,1-\varepsilon$ at most $2 C_r\log((1-\varepsilon)/\varepsilon)/(\log n)^{r/(r-1)}$ for $0<\varepsilon<1/2$.

## Why it works

Freeze edges disjoint from a uniform $m$-set $B$. Each remaining orbit has size $\binom mj\ge m$ with $1\le j\le r$. Thus every conditional pivotal probability is at most $I_{\rm cond}/m$. PROVED in §2, noise multiplier $(\sigma/4)^{|S|}$ contracts $L^2$ to $L^4$. By duality on each difference the low mass through $k$ costs at most $\sigma^2(4/\sigma)^{2k}\sum I_i^{3/2}\le m^{-1/4}I_{\rm cond}$ when $I_{\rm cond}\le m^{1/4}$, and otherwise variance suffices. Exterior Parseval counts each original square with multiplicity one if its surviving degree lies in $[1,k]$. Expected free influence is at most $rm I/n$.

CHECKED. A support of $s$ edges on $v$ active vertices has a vertex of degree at most $rs/v\le r s^{1-1/r}$ (graphs, $\le\sqrt{2s}$). For that particular vertex the isolated-hit probability is $\binom{n-v}{m-1}/\binom nm\ge(m/n)(1-(v-1)(m-1)/(n-1))$. Divide the averaged bound by $m/(2n)$ separately per support. The tail uses $\sum |S|\widehat f(S)^2=\sigma^2 I$. For $m=\lfloor\sqrt n\rfloor$ the size condition holds eventually, and the residual power $\sigma^{2-r/(r-1)}$ is bounded even as $p\to0$.

## Limits

No monotonicity needed before the width step. Keeping only internal edges destroys the orbit argument after freezing crossing edges. Small $L<1$ simply leaves the tail. I did not optimize the constants.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Failed at the hypotheses for Wilson links. Freeze the exterior of two separated stars. Generic staples distinguish their conditional laws, so interchanging vertices does not preserve the law. Gauge rotations do not permute those links. No cutoff-uniform estimate follows.
- Graph property evasiveness (2026-12-22) · ARGUED · Open as a transfer. Ask if an adaptive query tree must continue to leave such orbits. Conditioning on a few asymmetrically placed queried edges already defeats a naive iteration.
