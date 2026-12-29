---
name: Shared conjugation in an integrated Wilson seam
does: Measure the cost of imposing two holonomy matches with one common vertex rotation.
use_when: A proposed effective action adds independent cycle costs after integrating a boundary.
kind: counterexample
field: Lattice gauge theory
status: claimed
checked: CHECKED by Codex by geodesic subdivision, Gaussian limit and spin expansion by hand. Lean 4.37.1 checked the cycle cancellation and quaternion coefficients.
source: https://arxiv.org/pdf/2612.40690 §3.1, Lemmas 3.1–3.2 for minimum extension only. The seam computation is a local derivation. Related library entry quaternion-tree.
found: 2026-12-26
---

## Statement

**CHECKED · Local synthesis.** Take two oriented simple cycles of length $\ell\ge3$ meeting in just their base vertex. Keep only these edges. For lower and upper SU(2) edge data $X,Y$ integrate independent Haar probabilities at the vertices,
$$K(X,Y)=\int\exp\left(-\beta\sum_{e:i\to j} c(X_e g_jY_e^{-1}g_i^{-1})\right)\prod_v dg_v,\qquad c(h)=1-\operatorname{Re}\operatorname{tr}(h)/2.$$
Write $X_i,Y_i$ now for the ordered cycle products ($i=1,2$), $K_i$ for each cycle alone, $R=K/(K_1K_2)$. The denominator integrates two independent base variables. With $d$ the unit three-sphere distance, put $\theta_i(g)=d(X_i,gY_i g^{-1})$, $f(t)=\ell(1-\cos(t/\ell))$. For fixed data,
$$\lim_{\beta\to\infty}-\beta^{-1}\log R=
\min_g\sum_i f(\theta_i(g))-\sum_i\min_g f(\theta_i(g)).$$
If $u$ is a pure unit quaternion, $X=(u,u)$ and $Y=(u,-u)$, both individual minima vanish but the difference is $2f(\pi/2)$.

**CHECKED · Weak-field test.** Keep $\ell$ fixed, $t=a/\sqrt\beta$ with $a>0$, $A=\exp(tu)$, $\lambda=a^2/\ell$, $B_+=(A,A)$, $B_-=(A,A^{-1})$. For these cycle data,
$$R(B_+,B_+),R(B_-,B_-)\longrightarrow\lambda\coth\lambda,\qquad
R(B_+,B_-),R(B_-,B_+)\longrightarrow(\lambda/\sinh\lambda)^2.$$
For U(1) using $c(h)=1-\operatorname{Re}h$ the ratio is exactly one for all data and all $\beta$.

**CHECKED · Full spatial graph, uniform remainder.** Let $G$ be any finite graph containing the two cycles above, in particular a periodic spatial lattice. Orient the marked edges along their cycles. Realize each $A^{\pm1}$ by putting $\exp(\pm tu/\ell)$ on every edge of that cycle and identity elsewhere. Use these arrays in the same vertex integral with **all** edges of $G$. Let $K_0$ denote the all-identity integral. With $\sigma,\tau\in\{-1,1\}$,
$$
\frac{K_G(B_\sigma,B_\tau)}{K_0}
=e^{-2\lambda}
\begin{cases}
\sinh(2\lambda)/(2\lambda)&\sigma=\tau,\\
1&\sigma\ne\tau
\end{cases}
\cdot(1+O_{a,\ell}(\beta^{-1/2})).
$$
The constant is independent of $G$. A single marked cycle with every other edge left at identity gives $e^{-\lambda}\sinh(\lambda)/\lambda$ up to the same relative error, for either relative sign.

## Why it works

**CHECKED.** Condition on the common $g$. Along one cycle change intermediate variables to $h_j=X_{1:j}g_jY_{1:j}^{-1}$ using ordered partial products. Haar measure is unchanged. The endpoints are $g,X_i gY_i^{-1}$ and the cost is the sum of $1-\cos$ of successive distances. The lengths sum to at least $\theta_i$. Shorten them to sum to $\theta_i\le\pi$ and average two at a time. For $p+q\le\pi$, $\cos p+\cos q\le2\cos((p+q)/2)$. Among minimizing lists choose one with least sum of squares. All lengths are equal, attainable on a minimizing geodesic. Compactness and positive measure of open sets give the log limit. For the fixed example the angles are $\theta,\pi-\theta$, so convexity of $f$ and an orthogonal axis give the stated minimum. In an abelian group the conditional integral never depends on the base variable.

**CHECKED.** Let $F_\beta(\theta)$ be the single conditional integral. Translate the first endpoint to the identity. If the last endpoint is $\exp(v/\sqrt\beta)$ for bounded imaginary $v$, then
$$F_\beta(|v|/\sqrt\beta)/F_\beta(0)=\exp(-|v|^2/(2\ell))+o(1)$$
uniformly. In a fixed small normal ball write the intermediate points as $\exp(z_j/\sqrt\beta)$. The rescaled cost tends to $\sum|z_j-z_{j-1}|^2/2$, with endpoints $0,v$. The Haar densities after removing the common scaling tend to the same positive constant. The bound $1-\cos s\ge2s^2/\pi^2$ and the triangle inequality control $\sum_{j<\ell}|z_j|^2$ by a fixed multiple of the rescaled cost. Leaving the ball costs a fixed positive amount before rescaling. Gaussian domination and convergence on bounded sets give uniformity. Subtract $jv/\ell$ from the path to obtain the ratio.

For Haar $g$, $x=u\cdot(gug^{-1})$ is uniform on $[-1,1]$ by rotation invariance. The two possible cosines of the endpoint angle are $\cos^2 t\pm x\sin^2 t$. The limiting factors are $e^{-\lambda(1\mp x)}$. Average the product with the same $x$ and divide by the two separate averages, each $e^{-\lambda}\sinh(\lambda)/\lambda$.

**CHECKED · Independent proof allowing extra edges.** Under the normalized all-identity integral, the unit quaternions form an O(4) ferromagnet since $\operatorname{Re}(g_j\bar g_i)=g_i\cdot g_j$. Write $g$ for the common base spin and $H=\sum_{\rm marked}(1-g_i\cdot g_j)$. By [bond-tail](bond-tail.md), $E[e^{\beta H/(4\ell)}\mid g]$ is bounded uniformly. On both cycles $|g_i-g|\le\sqrt{2\ell H}$ by the path inequality.

For a marked edge write its two data as $e^{\epsilon U},e^{\epsilon V}$ with $\epsilon=\beta^{-1/2}$ and fixed imaginary $U,V$ constant along each cycle. Expand $\operatorname{Re}(e^{\epsilon U}g_j e^{-\epsilon V}\bar g_i)$ at zero. Its linear coefficient is the alternating real bilinear form
$$L(g_j,g_i)=\operatorname{Re}(U g_j\bar g_i-g_j V\bar g_i).$$
Indeed $L(q,q)=0$ for all quaternions. In the sum around a cycle the terms linear in $g_i-g$ cancel exactly. The remaining sum of $L(g_j-g,g_i-g)$ is $O_{a,\ell}(H)$. The quadratic coefficient at $(g,g)$ equals $-|U-gV\bar g|^2/2$ and changes by $O_{a,\ell}(\sqrt H)$ at the actual spins. The third derivative is uniformly bounded. After multiplying by $\beta$, the log weight change is therefore
$$-\tfrac12\sum_{\rm marked}|U-gV\bar g|^2+E_*,\qquad
|E_*|\le C_{a,\ell}(\sqrt\beta H+\sqrt H+\beta^{-1/2})
\le C'_{a,\ell}(1+\beta H)/\sqrt\beta.$$
For large enough $\beta$, $|e^{E_*}-1|\le |E_*|e^{|E_*|}\le C''_{a,\ell}\beta^{-1/2}\exp(\beta H/(4\ell))$. Condition on $g$ and then average it. The leading exponent is $-2\lambda+\lambda(1+\sigma\tau)x$. This gives the full-graph formula and the same ratios on the two-cycle graph.

## Limits

**ARGUED.** The fixed-angle minimum formula uses just the two cycles. The weak-field estimate includes all spatial edges with prescribed identity data off the cycles. It says nothing about the weight of this exterior under the Wilson law or about growing $\ell$. The library's quaternion-tree concerns simultaneous reduction of one family. Here even two individually commuting families can fail to be jointly matched. The cited transport paper supplies the variational question, no gauge estimate.

## Tried on

- Yang–Mills (2026-12-26) **CHECKED · Independent cycle costs fail pointwise.** Put $B_+, B_-$ on both sides of a two-replica seam. All separate cycle integrals are the same by conjugacy. Uniformly in the spatial volume, the ratio of swapped to straight weights tends to $(2\lambda/\sinh(2\lambda))^2$, already below $1/2$ at $\lambda=1$. Interchanging the upper replicas reverses the log difference. ARGUED · Test a proposed coarse comparison on this pair before averaging. It must retain relative axis information or prove an averaged cancellation. Open for Wilson-distributed exteriors.
