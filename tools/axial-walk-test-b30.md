---
name: Axial gauge walk and locked layers
does: Bounds the link diffusion gap from above even with a positive transverse coupling by testing a replicated loop average.
use_when: Large couplings share a direction and one can pass to a stack of almost identical sections.
kind: counterexample
field: Lattice gauge theory and Markov processes
status: proved
checked: CHECKED by Codex by hand including an alternative conditional variance bound below. No replay of cited trial estimates.
source: https://doi.org/10.5281/zenodo.25644014 §8.2 pp. 39–40, Lemma 8.2 and Proposition 8.3, coefficient (4)
found: 2026-12-28
---

## Statement

**PROVED.** Use vertices $\prod_{i=1}^3\{0,\ldots,L_i\}$ with $L_i\ge1$, free boundary, normalized Haar SU(2) links tilted by $\exp(\sum_p2b_p\operatorname{Tr}U_p)$ with one coupling per orientation. Use the ordinary trace, orthonormal $i\sigma_j/2$ and form $\mathcal E=\frac12\sum_e E|\nabla_e F|^2$. Write $g$ for the gap restricted to gauge invariants, $L=L_2$, $N=L+1$, $c(b)=I_2(4b)/I_1(4b)$ (modified Bessel functions).

* If $b_{13}=0$ and $b_{12},b_{23}>0$, then $g\le3[c(b_{12})c(b_{23})]^{-2L}/(2N)$. If both are at least $L$, then $g\le4.1/N$.
* If $b_{13}=\epsilon>0$, $B=\epsilon N\ge1$, $L_1,L_3\ge5\sqrt B$, then at $b_{12}=b_{23}=b$ the paper obtains $\limsup_{b\to\infty}g\le16e^{16}/(0.787N)$. The trial estimates underlying this constant are **CITED**. More generally for any smooth invariant section test $f$ of positive variance under the free two-dimensional law at $B$, the upper bound is its section Rayleigh quotient divided by $N$.

## Why it works

**CHECKED.** Gauge away direction 2 by transport from level zero. At zero transverse coupling each remaining link runs an independent stationary right walk with mean increment $c(b)I$. For one translated transverse square the covariance of the two traces at separation $h$ is $[c(b_{12})c(b_{23})]^{2h}$ by conditioning its four links. Haar trace variance is one. The level average costs $3/(2N)$ by disjoint support. Bound the covariance by its minimum or use Jensen with mean distance $L(L+2)/(3N)$ and **CITED** $c(b)\ge e^{-1/(2b)}$.

At fixed box the walks converge to constant paths. The continuous bounded reweighting by the missing plaquettes then gives exactly the section law at $B$. Average $f$ in the original links. Its variance tends to the section variance and its energy tends to the section energy divided by $N$.

**CHECKED.** An alternative to the cited trial estimate uses a common core. Put $m=\lfloor\sqrt B\rfloor$, $k=\lceil2\sqrt B\rceil$. Average the ordinary trace over all rectangles extending a $k$-square independently by $0,\ldots,m-1$ rows or columns at each edge. Write $d=k+2(m-1)\le4\sqrt B$. Each link occurs with frequency at most $1/m$, so the energy is at most $d(d+1)/m^2\le80$. Conditional on the core links, each trace has mean the core trace times $c(B)^{A-k^2}$ for rectangle area $A$. Peel boundary faces from outside in, integrating a fresh boundary link at each step. Free boundary gives the same marginal on every subrectangle. Since $A-k^2\le12B$, the multiplier is at least $e^{-6}$. The core trace has mean $2c(B)^{k^2}$ and second moment at least one by the nonnegative adjoint character coefficient (expand the exponential of the fundamental character in tensor powers). Integrating the derivative of $\sin^3\theta\,e^{4B\cos\theta}$ gives $3c=4B E\sin^2\theta\le8B(1-c)$. Thus $4c^{2k^2}\le4(8/11)^8<1/2$ by the bound $(1+3/(8B))^B\ge11/8$ from Bernoulli's inequality. Variance of the conditional mean alone gives at least $e^{-12}/2$, hence $160e^{12}/N$ suffices by hand.

## Limits

**CHECKED.** The positive-tilt limit takes $b$ to infinity at each fixed box. No uniform rate for simultaneous growth follows. A periodic axis retains a holonomy.

## Tried on

- Yang–Mills (2026-12-28). **ARGUED, failed for unrestricted stacks.** Two strong orientations sharing an axis already defeat a volume-uniform sampler bound even at fixed positive transverse coupling. To test another action, check whether tilting locked layers still gives a section trial quotient $o(N)$. The isotropic periodic physical transfer problem stays open.
