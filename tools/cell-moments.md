---
name: Sharp control of cell moments by cell masses
does: Control first moments at two intercept choices without estimating the inverse graph Laplacian of the partition.
use_when: Nearly empty cells or thin faces spoil spectral bounds, but the observable is paired with the mass response.
kind: comparison
field: Optimal transport
status: proved
checked: Codex derived the finite inequality with sharp constant one and its log-concave variant. Lean checked the weighted cell cancellation and finite summation. The midpoint and differentiation arguments are by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Sharp-One-Third-Stability-of-Brenier-Maps-September-25-2026/article.pdf §§3–6, especially §4 midpoint coupling and §5 face duality. Sharp finite inequality derived here.
found: 2026-12-26
---

## Statement

**PROVED** The manuscript treats uniform probability \(\rho\) on a compact convex \(K\subseteq\overline B(0,R)\subset\mathbb R^d\) with interior, \(d\ge2\). For finitely many distinct \(y_i\) let \(P_i(c)\) be the cells where \(x\cdot y_i+c_i\) is maximal. Write \(M_i(c)=\rho(P_i(c))\) and \(B_i(c)=\int_{P_i(c)}x\,d\rho\). With all \(M_i>0\) and sites fixed the paper proves
\[
 \sum_i |D_c B_i q|^2/M_i\le 162 R^2\sum_i |D_c M_i q|^2/M_i .
\]

**CHECKED** The following stronger finite version is my derivation. Take two intercepts \(c^-,c^+\), with \(a_i=M_i(c^-)>0,\ b_i=M_i(c^+)>0,\ \gamma_i=\sqrt{a_i b_i}\). With superscripts denoting endpoint values,
\[
 \boxed{\ \sum_i\frac{|B_i^--B_i^+|^2}{\gamma_i}
       \le R^2\sum_i\frac{(a_i-b_i)^2}{\gamma_i}\ } .
\]
It holds also for probability with a continuous bounded log-concave density on \(K\) positive on its interior and zero outside. Continuity here is relative to \(K\). At differentiability points take \(c^\pm=c\pm hq\), divide by \(4h^2\) and pass to the limit. This gives **one** in place of 162.

## Why it works

**PROVED** Couple the conditional laws of \(X_i\in P_i^-\) and \(Z_i\in P_i^+\) by successive conditional quantiles using shared independent uniforms. Their midpoint lies in the corresponding cell at the average intercept, by adding the affine comparisons. For uniform density, products of diagonal quantile derivatives are the two cell volumes. Coordinatewise arithmetic–geometric mean and substitution in reverse coordinate order give
\[
 \gamma_i\,\operatorname{Law}((X_i+Z_i)/2)\le
 \rho|_{P_i((c^-+c^+)/2)}.
\]
**CHECKED** For density \(w\), the two products telescope instead to \(a_i/w(X_i)\) and \(b_i/w(Z_i)\). Each conditional density is positive continuous in the interior of its interval by bounded convergence on slices of convex cells. Boundary slices have zero relative volume for interior prefixes. The product for the midpoint is therefore at least \(\gamma_i/w((X_i+Z_i)/2)\) by log concavity. Integrate against nonnegative tests times \(w\), substituting in the last variable first. The same domination follows.

**CHECKED** Put \(\phi(x)=R^2-|x|^2\). Keep the endpoint masses inside the square. For each pair, dropping the index,
\[
 \frac{|aX-bZ|^2}{\gamma} =
 R^2\frac{(a-b)^2}{\gamma}
 +4\gamma\phi((X+Z)/2)
 -\frac{a+b}{\gamma}\,[a\phi(X)+b\phi(Z)] .
\]
This is the weighted parallelogram identity using \(\gamma^2=ab\). In expectation summed over all cells, the middle term is at most \(4\int\phi\,d\rho\). The subtracted amount is at least that much because \(a+b\ge2\gamma\) and **each** endpoint partition integrates \(\phi\) exactly. Jensen gives the boxed inequality. [Lean](../work/openai/b25/Checks.lean) checks this step in Trial.cell and Trial.aggregate under the moment, Jensen and domination premises.

**PROVED** For uniform \(\rho\), \(G=D_c M\) is a connected graph Laplacian with weights equal to shared face area divided by \(|K||y_i-y_j|\). For site velocities \(v_i\) and intercept velocities \(r_i\) at fixed masses normalized by \(\sum M_i r_i=0\), face symmetry gives
\(r\cdot Gq=-\sum_i v_i\cdot D_c B_i q\). Solve \(Gq=(M_i r_i)_i\). **CHECKED** With the improved bound, Cauchy–Schwarz gives \(\sum M_i r_i^2\le R^2\sum M_i|v_i|^2\) without estimating \(q\). Along an optimal coupling of finite targets the paper's potential argument thus gives \(\|u_1-u_0\|_{L^2(\rho)}\le2R W_2\) for suitably normalized potentials. Distinct endpoint pairs remain distinct at interior times by two-point monotonicity.

## Limits

**CHECKED** For uniform probability on the radius-\(R\) ball use the two scores \(0,x_1-h\), \(0<h<R\). On their common face the mean is \(he_1\). Each moment derivative in \(h\) equals its mass derivative times \(he_1\). The ratio of the two derivative sums is \(h^2\to R^2\). This proves sharpness for the moment estimate only. The [thin strip](tilted-strip.md) still obstructs a better map exponent. The paper's full regularity and approximation arguments have not been independently certified.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), open only in a local chart. For coarse sector weights, first test log concavity of the conditional density including its Jacobian and convexity of the decision cells. Global Wilson plaquette weights already fail log concavity along full circular subgroups. A fixed excess factor in midpoint domination spoils the derivative limit. No group-sensitive contraction follows from this lemma alone.
