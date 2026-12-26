---
name: Killing a lifting obstruction by its graph symbol and Euler action
does: Semiampleness on a reduced supported divisor forces positive Iitaka dimension by lifting every finite layer.
use_when: The boundary map exists only on the reduction and the obstruction may be concentrated on exceptional fibres.
kind: local-to-global
field: Complex geometry
status: proved
checked: CHECKED by Codex for the graph expansion, Euler sign, adjugate and layer count
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Lifting-sections-from-the-reduced-support-of-an-adjoint-September-27-2026/build/sections/introduction.tex#L11-L34 (projective supported theorem) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Lifting-sections-from-the-reduced-support-of-an-adjoint-September-27-2026/build/sections/covers.tex#L290-L419 (split residue) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Lifting-sections-from-the-reduced-support-of-an-adjoint-September-27-2026/build/sections/frames.tex#L169-L317 (frame action) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Lifting-sections-from-the-reduced-support-of-an-adjoint-September-27-2026/build/sections/lifting.tex#L32-L483 (derivation and descent) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Abundance-after-nonvanishing-for-compact-Kahler-fourfolds-September-27-2026/build/sections/introduction.tex#L202-L240 (compact Kähler theorem) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Abundance-after-nonvanishing-for-compact-Kahler-fourfolds-September-27-2026/build/sections/lifting.tex#L152-L404 (adjugate comparison)
found: 2026-12-26
---

## Statement

**PROVED, two versions.** Write \(A=K_V+C\) for a dlt pair with effective rational boundary and actual rational Cartier adjoint.

- Projective version. Over an algebraically closed field of characteristic zero let \(V\) be normal projective and \(\mathbb Q\)-factorial. Suppose \(G\ne0\) effective Cartier, \(G\sim qA\) with \(q\) a sufficiently divisible positive integer, \(\operatorname{Supp}G\subseteq\operatorname{Supp}\lfloor C\rfloor\), and \(\mathcal O(G)|_{G_{\rm red}}\) semiample.
- Analytic version. Let \(V\) be normal irreducible compact Kähler of positive dimension. Assume \(0\ne P\ge0\) rational \(\mathbb Q\)-Cartier, \(P\sim_{\mathbb Q} A\), \(\operatorname{Supp}P=\operatorname{Supp}\lfloor C\rfloor\), and \(A|_{\lfloor C\rfloor}\) semiample.

Then \(\kappa(V,A)\ge1\). Generation concerns the actual line on the whole reduction. Neither version assumes nefness separately.

## Why it works

**PROVED.** Take a generated restriction giving \(f:S\to\mathbb P^b\) and \(\mathcal O(G)|_S=f^*\mathcal O(1)\), after taking multiples. A root construction turns varying multiplicities into a reduced Cartier equation \(y=0\). In the projective proof pass to nonzero frames. A second root and resolution supply a positive-weight form with logarithmic poles, including the extra floor. The residue character is a split summand, injecting the obstruction cohomology into the lowest term of a filtered right differential module.

At the first unknown lift from order \(k\) to \(k+1\) the obstruction factors through the leading layer because the kernel of reduction already lifts by multiplication by \(y\). Divide by \(y^k\) to get a derivation \(\delta\). Local lifts of the coordinates \(t_i\) differ by \(y^k e_i\), with \(e_i\) representing \(\delta(t_i)\). Insert local lifts of **arbitrary** \(F\) in the residue fraction with denominator \(y^k\prod(t_i-\widetilde t_i)\). Overlap differences leave only linear terms because \(2k\ge k+1\). In the residue inclusion \(\iota\) the resulting identity is
\[
 \iota(\delta F)+\sum_i\iota(F e_i)\partial_{t_i}=0 .
\]
Set \(F=1\) and take the first symbol. Positive frame weight \(m=a+k\) would turn a nonzero horizontal part into a map from an ample line to the first symbol kernel, excluded by graded de Rham vanishing (CITED Saito). The vertical symbol alone says nothing. In the original identity the actual right action of the Euler field on \(u^m du/u\) is multiplication by \(-m\). Thus the vertical part vanishes as well. Return to arbitrary \(F\) and use injectivity.

**CHECKED.** Under finite chart change of Jacobian \(J\), right differentiation gives a sum with entries \(J_{ij}\) multiplying doubled denominators. Contract with \(\operatorname{adj}J\) on the right **after** differentiation. The identity \(J\operatorname{adj}J=(\det J)I\) gives the transformed zero symbol even at branch points. Choose the cover unbranched at the germ being tested. In 034.14, killing the obstruction on \(u^{-m}\) and \(F u^{-m}\) then kills it in every Laurent degree by Leibniz.

## Limits

**PROVED descent.** Choose \(r\) divisible by all multiplicities of \(G\). Invariant layers are \(J_j=\mathcal O(-\lceil jG/r\rceil)\) and \(Q_j=f_*(J_j/J_{j+1})\). Indeed over multiplicity \(d_i\), a downstairs order \(l\) qualifies exactly when \(rl/d_i\ge j\). Now \(Q_{j-r}=Q_j(1)\) and \(Q_0=f_*\mathcal O_S\ne0\). Lifting gives a finite additive filtration of the pushed quotient \(\mathcal O(NG)/\mathcal O\) with factors \(Q_j(l)\), \(0\le j<r,\ 1\le l\le N\). Higher cohomology is bounded by the finitely many early twists. Euler characteristic grows at least linearly even for a constant map. The loss to ambient sections is at most \(h^1(\mathcal O_V)\). No formal convergence is required.

I did not verify all equivariant resolutions, derived splitting or filtered strictness. The analytic argument needs support equality. The projective argument must keep all components of the root covers and localize along the extra boundary.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No use seen. A Ward identity on an invariant sector has zero weight, exactly where the Euler division fails.
- **PROVED · Abundance after nonvanishing (2026-12-26).** Excludes a nonempty supported model of Kodaira dimension zero once the boundary is generated. It does not construct the initial section.
