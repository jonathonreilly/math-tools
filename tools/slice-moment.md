---
name: A tangential moment bound from growth of every slice
does: Forces a weighted first moment from a single growing zero slice and multiplicative closure.
use_when: A varying minimizer gives an upper first variation, while its initial exponents multiply across degrees.
kind: bound
field: Additive combinatorics and algebraic geometry
status: proved
checked: Reader derived the cube correction, the finite inequality with a half-unit correction and the order of limits. The isolation and lifting argument was not checked.
source: §5, uniform restriction estimate https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Fujitas-freeness-conjecture-September-23-2026/Fujitas-freeness-conjecture-September-23-2026.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Fujitas-freeness-conjecture-September-23-2026/build/sections/centers.tex#L25-L114) | §5, growth and limiting contradiction https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Fujitas-freeness-conjecture-September-23-2026/Fujitas-freeness-conjecture-September-23-2026.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Fujitas-freeness-conjecture-September-23-2026/build/sections/centers.tex#L247-L477)
found: 2026-12-26
---

## Statement

PROVED · The source uses the following estimate with a slightly larger additive error. CHECKED · For fixed \(d\ge1\), take finite sets \(\Gamma_j\subset\mathbb N^r\times\mathbb N^d\) with \(\Gamma_j+\Gamma_k\subset\Gamma_{j+k}\). Write \(G_p(j)=\{\beta:(p,\beta)\in\Gamma_j\}\), \(b_p(j)=(d!|G_p(j)|)^{1/d}\). Assume \(\{0,1\}^d\subset G_0(h_0)\) and \(b_0(h)\ge h-C\) for \(h\ge H\). Use the **same** nonnegative weights \(w_p\) at every degree up to \(m\), \(Q_j=\sum_p w_p|G_p(j)|\), \(Q_m>0\). For \(0<j_1<\cdots<j_l=m\) with \(h_i=j_{i+1}-j_i\ge h_0+\max(C,H)\),
\[
\frac{\sum_{(p,\beta)\in\Gamma_m} w_p|\beta|_1}{mQ_m}
+\frac{d}{2m}
\ \ge\ d\sum_{i<l}\frac{h_i-h_0-C}{m}\frac{Q_{j_i}}{Q_m}.
\]

## Why it works

CITED · Brunn–Minkowski on sets thickened by unit cubes adds their cardinality roots at the cost of \(\{0,1\}^d\). CHECKED · Spend \(h_0\) to absorb that cube, obtaining \(b_p(j+h)\ge b_p(j)+h-h_0-C\) on nonempty slices. Thus \(B_j=\sum_p w_p b_p(j)^{d+1}/d!\) increases by at least \((d+1)(h-h_0-C)Q_j\). In the positive orthant the simplex minimizes the integral of coordinate sum at fixed volume. Each thickened lattice point contributes \(|\beta|_1+d/2\). Hence the corrected numerator is at least \(dB_m/(d+1)\). Telescope.

PROVED · For restrictions of an ample \(L\) to any integral \(d\)-dimensional center over \(\mathbb C\), choose very ample \(kL\). Project the center finitely to \(\mathbb P^d\). Separate just \(k^d\) generic sheets by degree \(k^d\) forms, multiply by base monomials and fill residues modulo \(k\) by globally generated twists. The restriction image in degree \(qk\), \(q\ge k^d\), has dimension at least \(k^d{q-k^d+d\choose d}\). This yields \(C,H\) independent of the center.

## Limits

CHECKED · For moving data let \(m\to\infty\) at fixed partition before refining it. A lower ratio \(\liminf Q_{\lfloor sm\rfloor}/Q_m\ge s^n e^{a(1-s)}\) at rational \(0<s<1\), \(a>0\), forces a limiting lower moment at least \(d\int_0^1s^n e^{a(1-s)}ds>d/(n+1)\). A center-dependent unbounded \(C\) spoils this step.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, untested. In a representation expansion one would need an additive filtration whose surviving initial terms do not cancel and weights unchanged as degree varies. Test two fundamental SU(2) factors, whose product contains a singlet. A rule that simply adds spins in every channel already fails.
- Fujita very ampleness (2026-12-26) · ARGUED, test whether the zero slice keeps its uniform growth under length-two conditions.
