---
name: Two-field calibration with a Hardy remainder
does: Convert a first-order factorization and two divergence tests into quantitative minimality against competitors with moving support.
use_when: A singular potential is a square and the natural unit normal only matches the minimizer to leading order.
kind: bound
field: Free boundary problems
status: proved
checked: Codex expanded the square, verified the concavity sign on both phases and checked integrability at the origin. Cone ODE estimates not independently verified.
source: https://arxiv.org/pdf/2612.37435v1 §4, Lemma 4.1 and Proposition 4.2, PDF pp. 14–17, application §§5–6 p. 25
found: 2026-12-29
---

## Statement

PROVED · On \(\mathbb R^8\) take \(-2<\gamma<0\), \(m=1+\gamma/2\), \(\beta=2/(2-\gamma)\), \(\rho=|x|\), \(g(t)=t^{\gamma/2}\) for \(t>0\), \(g(0)=0\). Write \(J(v,B)=\int_B(|\nabla v|^2+g(v)^2)\). Let \(u\ge0\) be locally \(H^1\) of locally finite energy. Use bounded measurable vector fields \(N,D\) on **both** phases with \(|N|=1\) a.e. and distributional divergences represented by functions with \(|\operatorname{div}N|\le C/\rho,\ |\operatorname{div}(D/\rho)|\le C/\rho^2\). Define
\[
Y(t)=g(t)N+\beta t D/\rho,\quad
K=-\rho^2\operatorname{div}(D/\rho)-\beta|D|^2,\quad
J_*=\rho\operatorname{div}N+\beta m N\cdot D.
\]
Assume a.e. \(K\ge\kappa>0,\ \nabla u=Y(u)\), \(J_*=\beta u^{2-m}K/\rho\) on \(\{u>0\}\), \(J_*\le0\) elsewhere. For every ball and nonnegative finite-energy \(v\) with \(v-u\in H_0^1(B)\),
\[
J(v,B)-J(u,B)\ge\int_B|\nabla v-Y(v)|^2+\beta\kappa\int_B |v-u|^2/\rho^2 .
\]

## Why it works

CHECKED · Expanding the square leaves the divergence of \(2v^mN/m+\beta v^2D/\rho\) plus \(R(v)=\beta K v^2/\rho^2-2J_*v^m/(m\rho)\). Extend \(v\) by \(u\) outside the ball. CITED · Hardy gives \(v/\rho\in L^2_{\rm loc}\). The other singular factor \(g(v)\) is locally square integrable by energy. Their product controls \(v^m/\rho\), allowing a cutoff at zero. Regularizing \(v^m\) by \((v+\tau)^m-\tau^m\) justifies its derivative. Integrated divergences cancel. On the positive phase \(t^m-u^m\le m u^{m-1}(t-u)\) makes \(R(t)-R(u)\ge\beta K(t-u)^2/\rho^2\). On the other phase the lower power has favorable sign.

## Limits

PROVED · The paper gets \(\kappa=1/3072\) for its specific cones when \(\gamma\) is sufficiently close to −2. It selects the opening by cancelling the finite part of the boundary energy difference and uses a second-order boundary expansion to extend \(D\). A jump in normal flux would add a surface term. The energy bound above says nothing about existence of the fields in a different geometry.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) — Try a weighted divergence on the coupled replicas to remove a seam term under Haar integration. Compare the remainder at a flat connection and after integration over a gauge orbit. A certificate that ignores winding sectors or accumulates a cost per microscopic plaquette fails. See the transfer test in coverage.md. Outcome open.
- ARGUED · Critical dimension of singular Alt–Phillips minimizers away from the endpoint (2026-12-29) — the first test is the sign of \(K\) for the continued angular profile.
