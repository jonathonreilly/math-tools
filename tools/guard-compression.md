---
name: Bracket transfer purity with two independent guard draws
does: Use short-period data to exclude a high purity or certify it with an explicit cost for unresolved conditional dependence.
use_when: Two endpoints are independent given separating observations and optimizing their coupling would change the experiment.
kind: decay-and-gaps
field: Information theory and transfer operators
status: claimed
checked: Codex derived the bracket and truncation rule by hand. Lean checked finite laws, polynomial identities and budget arithmetic in ../work/Bridge.lean and ../work/Guard.lean.
source: https://arxiv.org/pdf/2612.41194v1, §§III–IV, pp. 24–33 and 38–40, fixed versus variable channels. Transfer result derived here. Related library tools label-recovery, slice-affinity and return-direction.
found: 2026-12-26
---

## Statement

CHECKED by hand. On a probability space \((X,\mu)\) let a random guard \(G\) specify a measurable probability density \(f_G\). Sample endpoints independently from the same density given \(G\), so \(p(x,y)=\mathbb E f_G(x)f_G(y)\). Put \(A=\sqrt p\) pointwise. For a Hilbert–Schmidt kernel or matrix \(U\) define
\[
 \mathcal R(U)=\operatorname{Tr}[(UU^*)^2].
\]
Partition \(X\) into finitely many positive-measure cells \(E_i\), and choose probability densities \(r_i\) supported and positive almost everywhere on their cells. Set \(a_i(G)=\int_{E_i} f_G\,d\mu\). Let \(H\) be an independent copy of \(G\). For each ordered pair choose any measurable retention \(0\le h_{ij}(G)\le1\), possibly different in each cell. Define
\[
 \begin{split}
 C_{ij}&=(\mathbb E\, a_i(G)a_j(G))^{1/2},\qquad
 m_{ij}=\mathbb E\, h_{ij}(G)a_i(G)a_j(G),\\
 O_i(G,H)&=\int_{E_i} f_G f_H/r_i\,d\mu,\\
 Q_{ij}&=\mathbb E\,h_{ij}(G)h_{ij}(H)\,O_i(G,H)O_j(G,H),\qquad
 B_{ij}=m_{ij}^{3/2}/\sqrt{Q_{ij}} .
 \end{split}
\]
Use zero for \(B_{ij}\) when \(m_{ij}=0\) or \(Q_{ij}=\infty\), with zero integrands for deleted terms. Then
\[
 \boxed{\mathcal R(B)\ \le\ \mathcal R(A)\ \le\ \mathcal R(C).}
\]
The upper bound needs only the short-period table of endpoint labels. The lower bound uses two independent draws of the **physical** guards. Neither bound needs a partition function on the doubled period. Equality holds on both sides for full retention when the conditional endpoint pair in each occupied cell has density \(r_i r_j\) given the two labels.

CHECKED path deletion variant. On the lower side only, one may replace \(f_g\) by any measurable subdensity \(0\le v_g\le f_g\) in **both** the cell masses and overlaps. For a one-cell test without further deletion set \(w_g=\int v_g\,d\mu,\ m=\mathbb E w_G^2>0\). Tilt the guard law by \(w_g^2/m\) to obtain \(\widehat q\), put \(k_g=v_g/w_g\) on its support, and use \(r=\mathbb E_{\widehat q} k_g\) as the reference. Zero reference sets can be discarded from the lower compression. With two independent draws from \(\widehat q\) set
\[
 d=\mathbb E_{\widehat q\otimes\widehat q}
 \left(\int_{\{r>0\}}\frac{(k_G-r)(k_H-r)}{r}\,d\mu\right)^2 .
\]
Then \(\mathcal R(A)\ge m^2/(1+d)^2\). This uses a square of a centered overlap, allowing an occasional large row if its average squared overlap is small.

## Why it works

CHECKED upper bound. The four-cycle integral for \(\mathcal R(A)\) is the affinity of \(p(x,y)p(x',y')\) and \(p(x,y')p(x',y)\). Applying Cauchy on each four-label cell gives precisely the four-cycle for \(C\).

CHECKED lower bound. Compress \(A\) between orthonormal families \(\sqrt{r_i}\). The resulting matrix \(D\) has fourth Schatten norm no larger than that of \(A\) by the ideal property. On one cell let \(b(x,y)=\mathbb E\,h_{ij}(G)f_G(x)f_G(y)\) and \(z=b/(r_i r_j)\). Under product probability \(r_i r_j\) the first moment of \(z\) is \(m_{ij}\), and Tonelli gives the second moment \(Q_{ij}\) by introducing \(H\). Since \(b\le p\),
\[
 D_{ij}\ge\mathbb E_{r_i r_j}\sqrt z,\qquad
 \mathbb E z\le(\mathbb E\sqrt z)^{2/3}(\mathbb E z^2)^{1/3}.
\]
This is Hölder on \(z=(\sqrt z)^{2/3}(z^2)^{1/3}\). Thus \(D\ge B\) entrywise. Every four-cycle term is nonnegative. The scalar bound is sharp given just two moments, by taking \(z\) constant on its positive set.

For subdensities, \(b\le p\) still holds. Under the tilted guard law the uncentered overlap \(\int k_G k_H/r\) has mean one by independence. Subtracting one gives precisely the centered overlap. Hence \(Q=m^2(1+d)\). If some \(w_g=0\), that guard contributes zero. Restricting the compression vector to the support of \(r\) retains norm one.

CHECKED optimization. At fixed retained mass, minimize \(Q_{ij}\) as a convex quadratic in \(h_{ij}\). For finite guards with finite second moments, a candidate is optimal if it keeps all guards with score below some threshold and deletes all above it, with arbitrary fractions at equality. The score for \(a_i(g)a_j(g)>0\) is
\[
 \frac{\mathbb E_H\,h_{ij}(H) O_i(g,H)O_j(g,H)}{a_i(g)a_j(g)} .
\]
Indeed the derivative per unit mass is twice this score. The first variation towards any feasible retention is nonnegative by subtracting the threshold. The remaining quadratic is the squared \(L^2\) norm of the change in \(z\). This is a sufficient certificate for a proposed retention. Testing any feasible choice already gives a rigorous lower bound.

## Limits

CHECKED failure of the raw second moment. On \(n\) atoms take a guard that gives uniform endpoints with probability \(1-\epsilon\), and otherwise forces both to the same uniformly selected atom. With one cell and uniform reference the untrimmed \(Q=1+(n-1)\epsilon^2\) can diverge. Deleting the forcing guards gives \(m=1-\epsilon,\ Q=m^2\), hence \(\mathcal R(A)\ge(1-\epsilon)^2\), even if \(n\) grows arbitrarily fast. A lower bound with a poor reference or no deletion can therefore be inconclusive.

CHECKED refinement test. On a compact metric space with continuous strictly positive \(p\), take full retention, the normalized restriction of \(\mu\) on each cell, and partitions with maximal diameter tending to zero. On every occupied cell \(Q_{ij}/m_{ij}^2\) is bounded by the squared ratio of the maximum to minimum density there. These ratios tend uniformly to one by compactness. Thus \(B_{ij}/C_{ij}\to1\) uniformly and the two bounds converge together. This estimate has no uniform rate as the cutoff varies.

## Tried on

- Yang–Mills (2026-12-26) CHECKED reduction, open estimate. With a symmetric nonnegative transfer kernel and time length \(D\) divisible by four, set \(U=T^{D/4}\). The guard is the pair \((a,b)\) at the two intervening quarter times, with density \((U^2)(a,b)^2/Z_D\) where \(U^2\) is operator composition. Then \(f_{a,b}(x)=U(a,x)U(x,b)/(U^2)(a,b)\) on the nonzero rows, and \(p(x,y)=(U^2)(x,y)^2/Z_D\). Thus \(\mathcal R(A)=Z_{2D}/Z_D^2\) with unchanged spatial sides and coupling. Use just one cell first. Write \(\tau=1-m,\ d=Q/m^2-1\) for \(m>0\). The log loss is at most \(2\log((1+d)/(1-\tau))\le2(d+\tau)/(1-\tau)\). For each of four successive doublings, \(d+\tau\le1/3001\) suffices, since the log weights sum to 15. The bottleneck is the retained overlap at the physical scale. This comparison alone also holds for U(1).
- Fast rejection (2026-12-26) CHECKED. For a balanced sign at both ends, with correlation \(r\), the label table has entries \((1+rxy)/4\) for \(x,y=\pm1\). Then \(\det C=r/2\) and \(\mathcal R(C)=1-r^2/2\). In the first doubling \(|r|\ge1/20\) already rules out the box, by strictness of \(-\log(1-z)>z\) for \(z>0\). In [the finite example](../coverage/2026-12-25.md), the untrimmed one-cell uniform reference gives \((1681/1762)^2\le6562/6724\), while the sign gives equality in the upper bound. [Bridge](../work/2026-12-25/b15/Bridge.lean) checks the finite joint laws and [Guard](../work/2026-12-25/b15/Guard.lean) the cleared arithmetic. No Wilson overlap estimate is formalized.
- SU(2) boundary layers (2026-12-26) CHECKED conditional reduction. In each half between guards, keep its endpoint and only paths passing the local test of [staple-cube-tail](staple-cube-tail.md) in a collar of the endpoint. Integrating the retained paths gives \(v_g\). Use reflected marks in the two halves, so the probability that both pass is \(m\). On the scaling law specified in [coverage](../coverage/2026-12-25.md), \(1-m=o(D^{-1/20})\) even for collars of thickness \(\lfloor\sqrt D\rfloor\). ARGUED next test — find a normalized observable of the retained endpoint whose conditional mean given the guard has variance above \(1/\sqrt{3002}\). This forces \(d>1/3002\) by Cauchy on the centered pair density against the tensor square of the observable, killing this sufficient overlap target. Passing any one observable does not control the sum over all modes.
