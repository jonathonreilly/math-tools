---
name: Reserving one factor for integrability in a Fock product
does: Obtain exponential exterior decay and a uniform Hermite remainder using an average norm bound on the conditional factors.
use_when: A product has a small mean deviation from Gaussian factors but a few individual factors are too large for pointwise contraction.
kind: bound
field: Probability
status: proved
checked: Codex checked the omitted-factor estimate, constants in the exponential envelope and the Gaussian change of scale.
source: https://arxiv.org/pdf/2612.37508v1 Theorem 3, p. 5, §4.4, pp. 18–20, and Supplement §S.4
found: 2026-12-31
---

## Statement

PROVED. Let $X_1,\dots,X_n$ be real, $n\ge2$, independent conditionally on any sigma algebra, each conditionally centered with variance one. Almost surely require $n^{-1}\sum v_j\le a$ where $v_j$ is the $L^2(\gamma)$ norm of the conditional density ratio minus one relative to standard normal $\gamma$. Put $c=4/\sqrt{15}$, or $3/4$ when all conditional laws are symmetric. Assume $ca<1$.

With $S=n^{-1/2}\sum X_j$, $H_k$ the probabilists' Hermite polynomials and fixed integer $q\ge1$,
$$\chi^2(S,\gamma)=\sum_{k=3}^{3q}\frac{(EH_k(S))^2}{k!}+O_{a,q}(n^{-q-1}).$$
The expectations are unconditional. For $F_j(w)=E[e^{wX_j-w^2/2}\mid\mathcal E]$ and every $\epsilon>0$, with $\rho=ca+(1-ca)e^{-\epsilon^2/2}$,
$$\frac1\pi\int_{|z|\ge\epsilon\sqrt n}\left|\prod_j F_j(z/\sqrt n)\right|^2e^{-|z|^2}\,dA(z)
\le n(1+n^2a^2)\rho^{2(n-1)}.$$

## Why it works

PROVED. Hermite Cauchy–Schwarz bounds $|F_j(w)-1|$ by $v_j$ times the square root of $e^x-1-x-x^2/2$ at $x=|w|^2$, replacing $e^x-x$ by $\cosh x$ under symmetry. This square root is at most $c(e^{x/2}-1)$.

CHECKED. In the general case the difference $(e^{x/2}-1)^2-(15/16)(e^x-1-x-x^2/2)$ through degree six is $x^2((x^2-60)^2+60(x-6)^2)/23040$ with nonnegative subsequent coefficients. In the even case put $t=e^{-x/2}$ and use $-\log t\ge2(1-t)/(1+t)$ to bound the squared ratio by $(1+t)^2/2-8t^2/(1+t)^2\le9/16$.

Reserve an index maximizing $v_j$. The rest still average at most $a$, so AM–GM applied to $e^{-x/2}+cv_j(1-e^{-x/2})$ gives $\rho^{n-1}$ outside. Integrate the reserved factor in its exact Fock norm squared $1+v_j^2$, with area Jacobian $n$. The paper uses a local cubic Taylor estimate inside and Jensen on the conditional Hermite tail.

## Limits

The bound on the conditional average holds almost surely with deterministic slack. Averaging over environments first is insufficient for this proof. I did not audit every coefficient of the central remainder. Unlike the real tail test, this is sufficient only.

## Tried on

- Yang–Mills (2026-12-31). ARGUED, untested for sums of separated local marks given their exterior. Kill if conditional standardization varies with that exterior in a way that changes the target sum. A Gaussian local sum by itself would not distinguish U(1).
