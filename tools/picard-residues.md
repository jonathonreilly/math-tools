---
name: Picard specialization of Bott-shifted point classes
does: Detect supported degree-five classes by retaining the special-fiber locations of their valuations.
use_when: Scalar residues cancel after base change but a quotient of the Picard group kills the omitted points.
kind: counterexample
field: Algebraic K-theory
status: proved
checked: Codex checked the two different boundaries, the residue-degree factor and the signed four-point orbit.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-Integral-Counterexample-to-Gerstens-Conjecture-September-25-2026/An-Integral-Counterexample-to-Gerstens-Conjecture-September-25-2026.pdf §4 Picard specialization, §§5–7 orbit and application
found: 2026-12-28
---

## Statement

**PROVED.** Let \(L/\mathbb Q_5\) be finite containing a primitive fifth root \(\zeta\), \(R\) its valuation ring, and \(\mathcal X/R\) smooth projective of relative dimension one with geometrically integral fibers \(C,D\) (generic, special). Write \(r(q)\) for specialization of a closed point of \(C\). Let \(U\) be the spectrum of a localization of the coordinate ring of a nonempty affine open of \(C\), retaining every closed point specializing outside a finite set \(Z\subset D\) of closed points. Fix a homomorphism \(\psi:\operatorname{Pic}(D)\to B\) with \(5B=0\), killing the divisor classes of \(Z\).

Use mod-five Moore coefficients. Choose \(\beta\in K_2(L;\mathbb Z/5)\) with coefficient boundary \([\zeta]\), and let \(b\) be multiplication by its restriction, using the paper's coefficient product. For distinct \(L\)-rational points \(p_i\in U\), \(a_i\in L^\times,e_i\in\mathbb F_5\), and normalized valuation \(v_L\),
\[
 \sum_i e_i v_L(a_i)\psi([r(p_i)])\ne0
 \ \Longrightarrow\
 \sum_i (p_i)_*(e_i b^2[a_i]_5)\ne0\quad\text{in }G_5(U;\mathbb Z/5).
\]
Here \([a]_5\) denotes reduction of \(K_1\), and \(G\) uses coherent sheaves.

## Why it works

If zero, localization gives a preimage in \(K_6(L(C);\mathbb Z/5)\). The field comparison in §2 makes \(b^2\) surjective from degree two there and injective from degree one over each retained point. Untwist the localization residues. The resulting degree-two class may still have a nonzero *coefficient* boundary. It is a multiple of \([\zeta]\), so subtract the same multiple of the constant \(\beta\), which has zero *localization* residues on \(U\). Lift to \(z\in K_2(L(C))\).

**CITED.** Quillen's coniveau differential squares to zero. Thus the divisor
\(\sum_q [k_q:\kappa(r(q))]v_q(\partial_q z)(r(q))\)
is principal, canceled by the vertical tame symbol. Here \(k_q\) is the residue field of the valuation on \(\kappa(q)\). Normalizing the horizontal closure and pushing forward the closed point gives the residue degree exactly once. Applying \(\psi\) kills omitted points. At all other unmarked points the symbols are fifth powers. The remaining sum contradicts the hypothesis.

**CHECKED.** In the paper's orbit \(a\in\mathbb F_5^\times\), the coefficients \(a^2\) sum to zero. The elliptic quotient maps the points to \(Q,-Q,-Q,Q\) respectively. Thus each weighted image contributes \(Q\) modulo five, leaving \(4Q\). Nondivisibility persists over a quadratic extension by tracing a proposed fifth multiple back to \(2Q\).

## Limits

This detects a coefficient reduction. To deduce an integral kernel element one must already have a compatible lift. The paper separately kills \(K_4(\mathbb Z[\zeta,1/5])[5]\) and lifts over a DVR. I did not rebuild that arithmetic argument, the Moore product or the motivic comparison inputs. No Gersten exactness on the surface is required.

## Tried on

- **Yang–Mills (2026-12-28), no use seen.** A torsion-valued test can retain positions after cancellation, but has no order compatible with a real pressure upper bound. Test any proposed analogue against unrelated weights with the same orbit sums.
