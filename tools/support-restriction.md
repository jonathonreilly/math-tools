---
name: Hyperplane averaging with a second bias
does: Contract an optimal odd test by bounding small and large supports in different ways.
use_when: A product field restricts to smaller copies on subspaces and a common shift survives every restriction.
kind: concentration
field: Discrete probability and information theory
status: proved
checked: CHECKED by Codex. Checked the pairing, the rank probability, both bias multipliers and the endpoints of the degree split.
source: https://hexagonmath.org/2612.09654v1 §2, test, restriction and fixed-bias contraction lemmas.
found: 2026-12-28
---

## Statement

PROVED for all squarefree monomials of degree at most a fixed $r$ evaluated at binary points, including the constant. CHECKED under the following abstract hypotheses. In dimensions $m=d-1,d$, $d\ge1$, give each $x\in\mathbb F_2^m$ a column $h_x^{(m)}$ in a finite binary vector space $G_m$, with $e_m=h_0^{(m)}\ne0$. Every linear hyperplane $S$ in dimension $d$ must admit linear coordinates in which the restricted columns are the dimension $d-1$ columns mapped by one linear injection into $G_d$.

For independent bits of bias $v$ put $Y_m=\sum_{x\ne0}h_x^{(m)} X_x$. Take
\[
a_m(v)=\sup_{f(y+e_m)=-f(y)} (E f(Y_m))^2/E[f(Y_m)^2]
\]
over real tests of positive second moment. For $0<u<v<1/2$, $a=a_{d-1}(v)$ and any integer $D\ge0$,
\[
a_d(v)\le \min\left\{\frac{a+a^2}{2},\
a\left(\rho^{-2D}a_{d-1}(u)+\frac{1}{D+2}\right)\right\},
\qquad \rho^2=\frac{(v-u)(1-u-v)}{v(1-v)} .
\]

## Why it works

CHECKED. For the smaller law $p$, take $A(y)=(p(y)-p(y+e))/(p(y)+p(y+e))$, zero on null pairs. Pairing gives $E fA=E f$ for every odd test, so $EA=EA^2=a$ by Cauchy–Schwarz and equality at $A$ when nonzero. Condition on the bits outside $S$. The larger test becomes an odd smaller one, so its expectation is unchanged upon multiplying by the corresponding $A_S$ on the inside. Average the multiplier over uniform $S$ before Cauchy–Schwarz to get $a_d(v)\le\|E_S A_S\|_2^2$.

Expand in products of standardized bits. For support $I$ of rank $b$, the squared averaged coefficient is bounded by the averaged square times the containment probability $(2^{d-b}-1)/(2^d-1)\le2^{-b}$. The constant contributes $a^2$, every nonconstant pays at least a factor $1/2$, and $|I|>D$ costs at most $1/(D+2)$ since the span includes zero.

For small supports write $X=B+Z$ modulo two with independent product biases $u$ and $\theta=(v-u)/(1-2u)$. At fixed $Z$ the test remains odd, so $\|E_B A_S\|_2^2\le a_{d-1}(u)a$. Conditional averaging sends each standardized bit to $\rho$ times the standardized $Z$ bit because $E_B(X-v)=(1-2u)(Z-\theta)$. Orthogonality bounds the mass through degree $D$ by $\rho^{-2D}a_{d-1}(u)a$. Add the large-support estimate. For monomial columns the restriction hypothesis follows by extending smaller polynomials along a projection, giving equal row spaces and full smaller row rank.

## Limits

CHECKED. The first bound can stall at one. The second needs a sufficiently small test at the lower bias to pay for $\rho^{-2D}$. A restriction that changes the distinguished shift can destroy the common multiplier identity. I did not check the asymptotic parameter optimization.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, failed as a direct transfer. Conditional Haar variables on a sparse set of links can be independent given a background, but a common smaller law and odd test must survive every restriction. A single plaquette coupling two retained links already spoils a product expansion with the stated multipliers. Nothing here separates an abelian theory.
