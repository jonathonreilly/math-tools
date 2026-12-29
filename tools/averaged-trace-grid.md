---
name: Rounding a positive kernel using a lower Hessian bound
does: Control the loss in a normalized fourth trace by mean square slopes even when the largest slopes give an unusable mesh.
use_when: A positive integral kernel has a one-coordinate lower bound on the Hessian of its logarithm and a product reference measure.
kind: bound
field: Analysis of integral kernels and Wilson gauge theory
status: conditional
checked: Codex derived the analytic bounds by hand. Lean 4.33.1 checked the cell algebra, moment implication, fourth powers, sign identity and constants. The finite Wilson estimate remains open.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/bullock-przytycki-sikora.html §§4–5, CA 2.45–46 and 3.28 for the trace coordinates only. This independent refinement of pinned-trace-grid is derived here.
found: 2026-12-28
---

## Statement

**CHECKED — rounding lemma.** The two endpoint spaces are finite products of connected compact Riemannian manifolds without boundary, with product normalized volume. Let \(K>0\) be a real \(C^2\) kernel between them. Partition each coordinate into finitely many measurable sets of ambient geodesic diameter at most \(t_l\), using product cells \(i,j\) on the two sides. Omit null cells. In coordinate \(l\), of dimension \(d_l\), assume
\[
 \operatorname{Hess}_l\log K\ \ge -L_l\,g_l,\qquad L_l\ge0
\]
everywhere, where \(g_l\) is its metric tensor. Normalize \(F=K/\|K\|_{\rm HS}\). Define
\[
 B_{ij}=\Big(\int_{i\times j} F^2\Big)^{1/2},\quad
 Q=\mathrm{tr}((BB^t)^2),\qquad R=\mathrm{Tr}((FF^*)^2).
\]
Then
\[
 0\le Q-R\le4\varepsilon,\quad
 \varepsilon=\sum_l\left(t_l[d_l(d_l+2)]^{1/4}\sqrt{L_l/2}
                 + L_l t_l^2/2\right)^2 .
\]
Sum over both endpoints. The bound uses no derivatives of the cell boundaries and no upper Hessian bound.

**CHECKED — conditional Wilson application.** Keep the two exact pins, Haar convention, size condition \(\delta\le10^{-6}\), half-period kernel and boxes of [pinned-trace-grid](pinned-trace-grid.md). In each of the four quaternion trace coordinates per free holonomy use width at most
\[
 h=\frac{1}{2500\sqrt{b\max(1,\beta)}} ,
\]
where \(b=|E|-|V|-1\) per face. Now \(R\) is the **pinned** ratio. For the original single-axis ratio,
\[
 e^{-e_0}(Q-1/25000)\le Z_{2D}/Z_D^2\le e^{e_0}Q,\qquad e_0=8\log\frac{1+\delta}{1-\delta}.
\]
Again \(Q\ge1699/1700\) at all four doublings suffices for a total cost at most \(1/100\).

## Why it works

**CHECKED — average over the larger value.** Write \(G_l=\nabla_l\log F\), \(g=|G_l|\) for one coordinate and suppress its subscripts. Join two values in that coordinate by a shortest geodesic. From the larger kernel value \(F(x)\) toward \(F(y)\), integration of the Hessian bound and \(1-e^{-u}\le u\) give
\[
 0\le F(x)-F(y)\le F(x)(t g(x)+Lt^2/2).
\]
The geodesic may leave the cell. In a cell resample one coordinate independently from its conditional volume. Half the expected squared difference equals the expected square of the positive part by exchangeability. Thus the large value alone pays the cost. Expose independent coordinates successively, applying Jensen to each martingale difference to bound the cell variance by the sum of the resampling variances. With \(S=\sum_l(t_l|G_l|+L_lt_l^2/2)^2\), the normalized indicator compression \(C_{ij}=(\mathrm{vol}(i)\mathrm{vol}(j))^{-1/2}\int_{i\times j}F\) satisfies, cell by cell,
\[
 0\le B^2-C^2\le W=\int_{i\times j} F^2S,\quad
 W^2\le B^2\int_{i\times j} F^2 S^2 .
\]
Here \(B,C\) in this display denote individual entries. Divide by \(B+C\ge B\) and sum to get \(\|B-C\|_{\rm HS}\le\|S\|_{L^2(F^2)}\). Keeping the squared budget inside the integral is what avoids a square-root loss.

**CHECKED — moment control.** Take expectation under \(F^2\) times product volume. In one coordinate integrate the divergences of \(F^2G\) and \(F^2g^2G\). The trace of the log Hessian is at least \(-dL\), and the derivative of \(g^2\) in direction \(G\) is at least \(-2Lg^2\). Consequently
\[
 2E g^2\le dL,\qquad 2E g^4\le (d+2)L E g^2 .
\]
The triangle inequalities in \(L^2\) for the sum and \(L^4\) for its square roots yield \(\|S\|_2\le\varepsilon\). Both \(B,C\) have Schatten fourth norm at most one, and their norms differ by at most \(\varepsilon\). Compression gives \(\|C\|_4^4\le R\). Expanding \(R\) by the four cells and bounding each product by the four Hilbert–Schmidt norms gives \(R\le Q\). This proves the lemma.

**CHECKED — Wilson constants.** Holding all other links fixed, an endpoint link on the unit three-sphere enters the exponent through a linear function of norm at most \(3\beta\) by four half-weight and one full-weight plaquettes. Its second derivative along unit great circles is minus that linear function. After integrating the interior, the second derivative of the log integral is its tilted mean second derivative plus a nonnegative variance. Differentiation is valid on these finite compact spaces. Thus \(d=3,L=3\beta\) work and \(\|g\|_4\le(135/4)^{1/4}\sqrt\beta <(5/2)\sqrt\beta\) for positive coupling. At zero all slopes vanish. A trace bin has chord diameter at most \(2h\) so \(t\le2\arcsin h\le 2h/\sqrt{1-h^2}\le21h/10\). It follows that
\[
 \varepsilon\le2b(21h\sqrt\beta/4+7\beta h^2)^2
 \le 2(21/(4\cdot2500)+7/2500^2)^2<10^{-5}.
\]
The stated premise costs at most \(267/424733+16/999999<1/1500\) per axis by \(-\log(1-u)\le u/(1-u)\) and the pinning comparison. The weights are \(8,4,2,1\).

## Limits

**CHECKED.** The width improves on the worst-case mesh when \(\beta>25/4\). The state count still grows exponentially in the number of links at fixed precision. Lower curvature in this lemma is a coordinate estimate on \(\log K\), not a spectral gap. It works for abelian kernels too. Compactness without boundary and the product volume justify the two integrations and the resampling argument. A constrained or correlated reference measure requires new estimates. The [Lean file](../work/Averaged.lean) and [log](../work/Averaged.log) cover the scalar parts only.

## Tried on

- **ARGUED — Yang–Mills (2026-12-28), open.** Choose the larger of the two certified bin widths and recompute the pinned joint law for that grid. For unbiased sign functions of the two binned faces with correlation \(\rho\), the coarsened sum is \(1-\rho^2/2\) by expanding its two-by-two matrix. It bounds \(Q\) from above. A single \(|\rho|\ge1/25\) rules out the proposed threshold in that box. No estimate of the full \(Q\) on a cofinal family is known here.
