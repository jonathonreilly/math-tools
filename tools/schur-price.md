---
name: Signed Gram corrections to a marginal bound
does: Upper-bound pair energy by combining a marginal price with a sign-changing positive-semidefinite kernel before taking a positive part.
use_when: A pointwise positive envelope wastes cancellation and the pair density has a Gram factorization.
kind: bound
field: Density functional theory
status: proved
checked: CHECKED by Codex for the sign of the correction, two-sided pricing and the change of scale.
source: https://doi.org/10.5281/zenodo.25652388 §§3.1–3.3, equations (3.1)–(3.8), and §7.2
found: 2026-12-26
---

## Statement

**PROVED.** On a measure space let $\rho\ge0$ and let a symmetric pair density $P$ obey $0\le P(x,y)\le\rho(x)\rho(y)$ and $\int P(x,y)\,dy\le\rho(x)$. For real symmetric $K,F$, nonnegative $\lambda$, and $\iint FP\ge-B$, with displayed integrals well defined and finite,
\[
\iint KP\le B+\int\lambda\rho+
\iint\rho(x)\rho(y)\,[K+F-(\lambda(x)+\lambda(y))/2]_+ .
\]
For the three-dimensional Coulomb kernel $K=1/(2|x-y|)$ set $a=\rho(x)^{1/3}, b=\rho(y)^{1/3}$, $\lambda=\alpha a$, $\alpha\ge0$. Take $F=F(a,b,|x-y|)$ symmetric with $F(sa,sb,r/s)=sF(a,b,r)$. If $B=c_0\int\rho^{4/3}$ and a nonnegative $H$ with finite second radial moment satisfies, for $0<t\le1,u>0$,
\[
2t^3[1/(2u)+F(1,t,u)-\alpha(1+t)/2]\le H(u)+t^7H(tu),
\]
the resulting constant multiplying $\int\rho^{4/3}$ is $\alpha+c_0+4\pi\int_0^\infty u^2 H(u)\,du$.

## Why it works

**CHECKED.** Add $F$ at cost $B$, charge the price using both marginals and only then take the positive part. For $P=|\gamma(x,y)|^2$ and $0\le\gamma\le I$ of finite rank, the Schur product gives positivity, Cauchy gives the pointwise cap and $\gamma^2\le\gamma$ gives the marginal. A real Gram correction can take negative values while pairing nonnegatively. For $a\ge b>0$ use $t=b/a,u=a|x-y|$. The envelope becomes $(a^7H(ar)+b^7H(br))/2$. Integration in the partner variable costs $a^{-3}$ and leaves $a^4$.

## Limits

For singular kernels the pairing must be justified on truncations before passing to a limit. The contact cost cannot be dropped. I did not verify the degree-512 tables, sharp numerical bounds or infinite-rank formalization.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Direct upper pricing failed. For a positive trace-one transfer power $A$, $|A(x,y)|^2$ integrates to the purity, which needs a lower bound. The [retained slice](retained-slice.md) argument uses the sign successfully on a different pair density. Open for macroscopic cuts. Reject any correction whose diagonal penalty grows with the cutoff, or whose conclusion would be identical for weak U(1).
- Sharp Lieb–Oxford inequality (2026-12-26) · ARGUED, open. General correlated holes need not be Schur squares. Test the sign of the proposed pairing first.
