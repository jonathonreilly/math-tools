---
name: Hiding winding parity by an erasure coupling
does: Bound winding recovery by erasures and determine the leading logarithmic cost of an unbiased binary-spin readout.
use_when: Two link labels have a common observation law with high probability and admissible configurations include every even subgraph.
kind: counterexample
field: Gauge theory and probabilistic combinatorics
status: conditional
checked: Codex derived the coupling, geometry and matching powers by hand. Lean checked the graph potential lemma, square parity and selected algebra.
source: https://arxiv.org/pdf/2612.37284 §4.1, pp. 35–36 motivates the count multiplier only. New argument here using the distinction between hidden and observed labels in https://arxiv.org/pdf/2612.37215 §4.3 and a dual winding test.
found: 2026-12-29
---

## Statement

CHECKED by hand, new comparison. On a cubic periodic lattice of side $D\ge3$ take binary labels on unoriented edges, with even incidence at each vertex. Let $P_+,P_-$ be uniform on such subgraphs conditioned on even or odd crossing parity through a fixed seam perpendicular to axis 1. Observe **all** edges independently given the labels, via laws $q_0,q_1$ on a countable alphabet with $\epsilon=\|q_0-q_1\|_{\rm TV}$. Write $Q_\pm$ for the resulting laws. Then
\[
 \|Q_+-Q_-\|_{\rm TV}\le
 \eta=\min\left\{1,\left[\frac43 D^2(3\epsilon)^D\right]^D\right\}.
\]
A statistic with respective means $+1,-1$ must have average second moment at least $1/\eta$ if $\eta>0$ and cannot exist if $\eta=0$. The same lower bound applies if it is required to work on every admissible labeling.

For SU(2) assign spin 0 or $1/2$. Each labeling supports an invariant tensor at each vertex by pairing the fundamental factors into singlets. For the [shifted counts](count-readout.md) at $c=1$, one can use $\epsilon\le3/(2\beta)$. A stronger conclusion holds for $\beta\ge9$. Let $R(D,\beta)$ be the infimum, over all estimators from the full array unbiased for winding sign on **each binary even labeling**, of the worst second moment over those labelings. Then
\[
 \left[(4D^2/3)^D\left(\frac{162}{25\beta^3}\right)^{D^2}\right]^{-1}
 \le R(D,\beta)\le (C\beta^3)^{D^2}.
\]
Here $C$ is absolute, specified below. Thus $D^{-2}\log R=3\log\beta+O(1)$ uniformly in $D\ge3$. This comparison concerns a restricted family of spin preparations. Only the lower bound extends to a demand for unbiasedness on all gauge-admissible spins.

## Why it works

**Common mass.** Split off $\min(q_0,q_1)$ independently on each edge. An enhanced observer sees the true bit with probability $\epsilon$ and an erasure otherwise, and can reproduce the original channel by sampling its residual or common part. Fix the reveal mask. If erased edges carry any closed walk crossing the seam oddly, toggle the edges traversed an odd number of times. This involution exchanges the two uniform ensembles while keeping all revealed bits. The output distance is at most the probability that no such walk exists.

**Area exponent.** In one axis-1,2 plane mark seam edges by a binary cochain $a$. If the erased subgraph has no odd walk, integrate $a$ from a root in each erased component. Path independence gives a vertex potential $f$ with $a=df$ on erased edges. Then $a+df$ is supported on revealed edges, has even sum around each square and odd sum along a horizontal row. In the planar dual it decomposes into cycles, one with odd intersection with that row. Such a simple cycle lifts to a path of vertical displacement an odd multiple of $D$, so its first $D$ edges are distinct. At most $4D^2 3^{D-1}$ nonbacktracking starts of length $D$ exist, each prescribed distinct-edge start costing $\epsilon^D$. Only these distinct-edge starts enter the union bound. All $D$ parallel planes use disjoint edge masks. Failure in the full lattice requires failure in every plane.

**Cost.** Remove the common mass of the output laws. If its contribution to the mean is $c_0$, the two residual contributions are $1-c_0,-1-c_0$. Their squared sum is at least two. Cauchy on residuals of mass at most $\eta$ gives the claim.

**SU(2) constant.** Write $q_1(l)=q_0(l)b(l)/\bar b$ with $b(l)=l/(l+3)$ and $\bar b=E_{q_0}b=\int xw/\int w>0$. Then $q_0\ge\bar b q_1$ and $\epsilon\le1-\bar b$. The tilted gamma comparison in [the entropy calculation](bernstein-seam.md) gives $\beta(1-\bar b)\le3/2$.

**A sharper comparison for squared error.** Take equal prior probabilities for the two sectors and denote winding sign by $W$. Let $M=E[W\mid\text{observations}]$. Any estimator $H$ with the two required sector means has $E[HM]=1$, so $E[H^2]\ge1/E[M^2]$. Assume $q_1\ll q_0$. To upper-bound $E[M^2]$, replace channels one at a time by perfect reveals with probability
\[
 r=\min\left(1,\chi^2(q_1\|q_0)\right),\qquad
 \chi^2(q_1\|q_0)=\sum_{q_0(l)>0}\frac{(q_1(l)-q_0(l))^2}{q_0(l)} .
\]
Indeed, condition on all other outputs, including previous replacements. Write $\theta$ for the conditional chance of a one on this edge. Its conditional mean of $W$ given the bit is affine in the bit. For $0<\theta<1$ the variance of the posterior mean of the bit, divided by $\theta(1-\theta)$, equals
\[
 \theta(1-\theta)\sum_l\frac{(q_1(l)-q_0(l))^2}{(1-\theta)q_0(l)+\theta q_1(l)}
 \le \theta\chi^2(q_1\|q_0).
\]
The ratio is also at most one by total variance. A reveal with chance $r$ attains ratio $r$, and a deterministic bit adds no variance. This proves the comparison after averaging, without assuming independent hidden bits. For the reveal experiment $M=0$ whenever an odd erased walk exists. Apply the plane bound with $r$ in place of $\epsilon$ to bound $E[M^2]$.

**CHECKED · Channel variance.** Set $\mu=2\beta$ and take expectations under $q_0$. The beta moment ratio gives
\[
 \frac{q_0(l+1)}{q_0(l)}=\frac{\mu(l+3/2)}{(l+1)(l+3)},\qquad
 \mu E\frac{f(L)}{L+3}=E\frac{L f(L-1)}{L+1/2}
\]
with zero term at $L=0$. Taking $f(l)=(l+3)/(l+1/2)$ and using $j(j+2)/(j+1/2)^2\le4/3$ gives $E[1/(L+1/2)]\le4/(3\mu)$. Now $f=1$ gives $E[1/(L+3)]\ge(1-2/(3\mu))/\mu$. Taking $f(l)=1/(l+3)$ gives
\[
 \mu E[(L+3)^{-2}]=E\frac{L}{(L+1/2)(L+2)}
 \le E\frac1{L+5/2}\le\frac1\mu.
\]
The last step uses $f(l)=(l+3)/(l+5/2)$ and $j(j+2)\le(j+1/2)(j+3/2)$. Subtracting the squared mean yields $\operatorname{Var}(b)\le12/\mu^3$. Hence $r\le12/(\mu^3\bar b^2)\le54/(25\beta^3)$, as $\bar b\ge5/6$. This proves the lower bound.

**Matching estimator.** Under $q_0$, $Y=\beta(1-x)$ has the tilted gamma law above, and $L$ given $Y$ is Poisson with mean $\mu-Y$. Thus $\operatorname{Var}_0 L\le\mu+15/4\le3\beta$. The multiplier for spin $1/2$ inserts $x$ in the Haar integral, giving
\[
 \Delta=E_1 L-E_0 L=\operatorname{Cov}(x,\mu-Y)/\bar b
 =\operatorname{Var}(Y)/(\beta\bar b).
\]
For $G$ of shape $3/2$ and rate one set $c_*=(5/6)\Pr(G\in[1/2,1])\Pr(G\in[2,3])>0$. On these intervals the tilting factor is at least $\sqrt{5/6}$, with normalizer at most one. The independent-copy variance formula gives $\operatorname{Var}Y\ge c_*$. Now $H(l)=1-2(l-E_0L)/\Delta$ has means $1,-1$. Its second moment under $q_0$ is at most $1+12\beta^3/c_*^2$ and under $q_1$ at most $6/5$ times that. Multiply over the $D^2$ fixed seam edges and take $C=(6/5)(1+12/c_*^2)$. Independence given the labeling gives the upper bound.

## Limits

[Lean](../work/2026-12-23/b18/Flux.lean) proves that every erasure graph without a charged closed walk admits the required potential, and checks the square parity, count factor and finite rational second-moment algebra. Log. A [second file](../work/2026-12-23/b18/Readout.lean) checks the finite innovation inequality, three shifted ratios, variance and channel constants, covariance identity and estimator algebra over rationals. Log. The planar dual step, probability estimates and spin realization are hand arguments. The ensembles are adversarial admissible diagonal mixtures. The proof does not identify them with Wilson thermal weights. Conditional independence is essential. See [the unrestricted-spin result](flux-minimax.md) for the full minimax comparison.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. Worked as a limit on universal readout. Even access to all shifted counts need not recover the electric center flux on the gauge-invariant subspace. To evade this obstruction use a property of the actual transfer weights excluding the uniform-cycle mixtures or change the observation. The unshifted readout sees parity exactly. An abelian analogue orients each Eulerian component, giving divergence-free integer currents with identical observation laws for the two orientations when using cosine powers. This is a test of information loss, with no mass estimate.
