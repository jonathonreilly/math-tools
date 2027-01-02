---
name: Graded pole cancellation for Krylov blocks
does: Recovers directions lost in a singular small-parameter limit by placing zeros at old spectral values with graded multiplicities.
use_when: Each perturbation insertion can reach only one more level of a filtered space.
kind: algebraic
field: Mathematical physics
status: proved
checked: Codex checked cancellation by successive annihilators without the paper’s resolvent expansion
source: https://arxiv.org/pdf/2612.37370 §§3.2–3.3 PDF pp. 15–18, (3.11)–(3.15), Appendix B.1 p. 45
found: 2026-12-29
---

## Statement

PROVED in the quartic case. CHECKED abstract form. Let \(F_0\subset F_1\subset\cdots\) be finite dimensional complex spaces preserved by \(L_0\), with \(L_0|_{F_j}\) diagonalizable and spectrum contained in \(\bigcup_{i\le j}\Lambda_i\) for finite disjoint sets \(\Lambda_i\). Suppose \(V F_j\subseteq F_{j+1}\), \(x\in F_0,\ L_g=L_0+gV\). Define
\[
P_k(z)=\prod_{i<k}\prod_{\lambda\in\Lambda_i}(z-\lambda)^{k-i}.
\]
Then \(P_k(L_g)x\) is divisible by \(g^k\) as a vector polynomial. For the paper take odd Weyl polynomials of degree at most \(2j+1\), \(\Lambda_i=\{\pm(4i+2)\}\). The block begins at degree \(N_k=k(k+1)\).

## Why it works

CHECKED. Factor \(P_k=\prod_{j<k}Q_j\), \(Q_j=\prod_{i\le j,\lambda\in\Lambda_i}(z-\lambda)\). After the first \(j\) factors all coefficients of order \(r\) belong to \(F_r\) by insertion count, and orders below \(j\) vanish by induction. The next factor kills order \(j\) by \(Q_j(L_0)|_{F_j}=0\).

For \(N_j=\deg P_j\), the vectors \(g^{-j}L_g^mP_j(L_g)x\), \(0\le m<N_{j+1}-N_j\), preserve every ordered span for \(g\ne0\) by monicity. Suppose for each \(j\) the coefficient of \(g^j\) in \(P_j(L_g)x\), viewed in \(F_j/F_{j-1}\), has a nonzero projection at **every** frequency of \(\bigcup_{i\le j}\Lambda_i\), including the older ones. Their number is \(N_{j+1}-N_j\). Vandermonde independence in each quotient, then descent from the highest level, gives independence of all the limits. Use \(F_{-1}=0\).

## Limits

ARGUED. Pole cancellation does not guarantee a nonzero leading seed or a nondegenerate limiting inner product. The source computes these separately. I did not verify the thermal asymptotics, numerical precision or interchange any infinite-index limit.

## Tried on

- ARGUED · Yang–Mills (2026-12-29), no direct gap test. Evaluate whether higher representations enter at increasing perturbative orders with uniform remainders. A single cyclic Krylov space can miss an orthogonal light state regardless of precision.
