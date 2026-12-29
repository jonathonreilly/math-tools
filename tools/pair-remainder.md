---
name: Positive remainder for bosonic pair correlations
does: Isolate a single square-root covariance in a normal-ordered lower bound and put the inverse weight on one leg.
use_when: A positive number term can absorb most anomalous correlations, but two inverse energy weights diverge.
kind: bound
field: Quantum field theory
status: proved
checked: CHECKED by Codex for the two by two residual eigenvalues, ordering and trace estimate
source: https://hexagonmath.org/2612.07462v1 §4, finite-dimensional remainder and ordered traces, §5 for the continuum application
found: 2026-12-28
---

## Statement

PROVED. On a finite set of canonical bosonic modes in a real basis, take a normalized state with finite second moments and $[a_i,a_j^*]=\delta_{ij}$, $[a_i,a_j]=0$. Write $\gamma_{ij}=\langle a_j^*a_i\rangle$, $\alpha_{ij}=\langle a_i a_j\rangle$. There are $0\le\gamma_0\le\gamma$ and unitary $K_0$ such that $\alpha_v=K_0\bar\gamma_0^{1/2}$ is symmetric and
\[
 \begin{pmatrix}\gamma&\alpha-\alpha_v\\
 (\alpha-\alpha_v)^*&\bar\gamma\end{pmatrix}\ge0 .
\]
Consequently for every complex column $b$,
\[
 b^*\gamma b+\Re(b^*\alpha\bar b)\ge\Re(b^*\alpha_v\bar b).
\]
This adds with any nonnegative weights. For a symmetric complex kernel $L$ and real strictly positive diagonal weight $D$, choose $L_>$ retaining entries with $D_{ii}>D_{jj}$, half at ties, zero elsewhere. Then
\[
 |\operatorname{Tr}(L\alpha_v)|\le
 2\|D^{-1}L_>\|_{\rm HS}\sqrt{\operatorname{Tr}(D^2\gamma)}.
\]

## Why it works

CITED Williamson and Takagi factorizations. The uncentered symmetrized quadrature moment $V$ satisfies $V+\mathrm i\Omega/2\ge0$ for the canonical symplectic form. Replace every symplectic eigenvalue by $1/2$ to obtain a pure covariance $V_0\le V$. In their difference the vacuum offsets cancel. Purity gives $\alpha_0\alpha_0^*=\gamma_0(1+\gamma_0)$. Thus $\gamma_0=U\operatorname{diag}(n)U^*$ and $\alpha_0=U\operatorname{diag}(\sqrt{n(1+n)})U^T$. Use $\sqrt n$ in place of the latter diagonal, so $K_0=UU^T$.

CHECKED. The remaining blocks have eigenvalues $n\pm(\sqrt{n(1+n)}-\sqrt n)$, nonnegative since $(n+\sqrt n)^2\ge n(1+n)$. Add the positive difference from $V-V_0$ and test on $(b,\bar b)$. Symmetry doubles the ordered trace. Cycle it as $\operatorname{Tr}[(D^{-1}L_>K_0)(\bar\gamma_0^{1/2}D)]$. Hilbert–Schmidt Cauchy gives the bound with no commutation of a covariance and a weight.

## Limits

Keep the entire number Gram matrix through the first step, including mixed low and high entries. The moment budget is that of the original state. This construction gives no higher-moment identity for a Gaussian replacement. I did not check the infinite-dimensional passage, sharp constants for the field observable or admissibility of the optimizing trials.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, untested. A quadratic fluctuation estimate might admit the one-sided weight after an exact positive compression. Require actual canonical modes and a sum of squares on the physical space. Gauss constraints or loss of the mixed number terms can end the argument immediately. No identification of interacting Wilson modes is known here.
