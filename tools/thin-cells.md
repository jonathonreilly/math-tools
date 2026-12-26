---
name: Tightness on rough domains by splitting thin cells
does: Logarithmic moment losses for small-area averages still yield norm convergence in an intrinsic Sobolev dual.
use_when: Boundary cells have arbitrarily small volume fractions and extending a test function outside the domain is unavailable.
kind: local-to-global
field: Random distributions
status: proved
checked: Codex, checked the two exponents and the endpoint with conjugate exponent infinity
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Gaussian-free-field-limit-of-the-balanced-six-vertex-model-with-variance-multiplier-1-over-arcsin-c-over-2-September-23-2026/The-Gaussian-free-field-limit-of-the-balanced-six-vertex-model-with-variance-multiplier-1-over-arcsin-c-over-2-September-23-2026.pdf §7 · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Gaussian-free-field-limit-of-the-balanced-six-vertex-model-with-variance-multiplier-1-over-arcsin-c-over-2-September-23-2026/build/sections/07-probabilistic-endgame.tex#L866
found: 2026-12-22
---

## Statement

**PROVED** (tightness implication). Fix bounded open \(U\subset\mathbb R^2,\ 0<s<1,\ 1\le p<\infty,\ q=p'\). Use the intrinsic \(W^{s,q}(U)\) norm, with difference kernel \(|x-y|^{-2-sq}\) on \(U^2\), or essential \(s\)-Hölder norm for \(q=\infty\). Let random \(X_n\in L^p(U)\) have joint convergence in law of every finite list of dyadic cell averages over \(A=Q\cap U\) of positive area. Assume uniformly, for side \(\ell_j\asymp 2^{-j}\) and \(t_Q=|A|/|Q|\),
\[
 \|\operatorname{avg}_A X_n\|_{L^p(\mathrm{prob})}\le C(1+j+|\log t_Q|).
\]
Then the induced functionals converge in law with norm tightness in \((W^{s,q}(U))^*\), in the separable closed span of cell integration functionals. Their limit is the limit of the corresponding finite-level functionals built from the joint limiting averages.

## Why it works

**CHECKED.** With \(Z_j=P_jX_n\) the cell averages, pair \(Z_{j+1}-Z_j\) against \(\phi\) by pairing \(Z_{j+1}\) against \(\phi-P_j\phi\). For \(p>1\) choose \(0<\zeta<sq\). On parents \(t_Q\ge\ell_j^\zeta\), Jensen and the difference kernel bound the latter \(L^q\) norm by \(C\ell_j^{s-\zeta/q}\|\phi\|_{W^{s,q}}\). On other parents use \(2\|\phi\|_q\). Their children have fractions \(\le4\ell_j^\zeta\), and \(t(A+\log(1/t))^p\le C_p A^p t^{1/2}\) for \(A\ge1\). Thus the mean dual increment costs
\[
 C(1+j)(\ell_j^{s-\zeta/q}+\ell_j^{\zeta/(2p)}).
\]
At \(p=1\) use the Hölder difference directly, costing \(C(1+j)\ell_j^s\). Sum the uniform tails. For each fixed \(n\) the averages recover \(X_n\) in \(L^p(U)\). Lower semicontinuity transfers the estimates to the finite-level limits, yielding convergence by finite approximation.

## Limits

The logarithmic area cost needs proof. The source compares a line mass \(m\) of density at most \(M/R\) on length \(O(R)\) with a smooth spread, starting dyadic flattening at \(\max(1,Rm/M)\) up to constants. This costs \(O(m(1+\log_+(M/m)))\), then Jensen controls the other coordinate. I did not verify every source moment bound. Identifying a particular limiting field on all intrinsic tests requires its own continuity argument.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), no immediate gap application.** A possible use is tightness of integrated observables on irregular regions. Check their scaling first. Power divergence of local averages beyond available Sobolev smoothing defeats the logarithmic hypothesis. It says nothing about the mass spectrum.
