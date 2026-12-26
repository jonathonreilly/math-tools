---
name: Two local tests for an additive index
does: Recover an integer index modulo a prime power without assuming that the index map respects multiplication.
use_when: A local approximation needs a unit denominator but the available coding is only additive.
kind: algebraic
field: Arithmetic geometry
status: proved
checked: Codex checked the additive substitution, relative truncation error and compatibility of the two congruences.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Hilberts-tenth-problem-over-the-rational-numbers-October-6-2026/main.pdf §2 local comparison, §5 formal parameters and §6 simultaneous integer tests
found: 2026-12-26
---

## Statement

**PROVED** Work over \(F=\mathbb Q(\sqrt2)\), conjugation \(\sigma\), \(E:y^2=x^3-d^2x,\ d=75-53\sqrt2\), and nontorsion \(P\in E(F)\). Take a characteristic-zero ring \(R\) embedded in an elementary extension of \(\mathbb Q\), with additive injection \(\eta:R\to{}^*\mathbb Z,\ \eta(1)=1\) and attached points \(T_a=\eta(a)P\). The assertions also apply to ordinary data. For standard \(K\ge1\), take an unramified place \(v\) above \(q>K+1\) with good integral reduction for both curves, \(v(q)=1\). Put \(z=-x/y,\ z(O)=0\), and let \(\ell_K\) be the truncation through degree \(K\) of the formal logarithm normalized with linear coefficient one.

Suppose fixed nonzero \(h,j\in R\) work for **every** \(a\). The pairs \(T_h,T_{ha}\) and \(T_j^\sigma,T_{(h-4)a}^\sigma\) each reduce to the identity at this same place. Denominators below are nonzero and
\[
 v(\ell_K(z(T_{ha}))/\ell_K(z(T_h))-a)\ge K,\qquad
 v(z(T_{(h-4)a}^\sigma)/z(T_j^\sigma))\ge K .
\]
Then \(a\) is \(q\)-integral and \(v_q(a-\eta(a))\ge K\) for all \(a\).

## Why it works

**CHECKED** In the ordinary formal kernel the full logarithm preserves valuation and carries ratios of parameters in valuation to ratios of indices. Its degree-\(t\) coefficient has valuation at least \(-v_q(t)\) by integration of the integral invariant differential. For \(t>K\), \(t-1-v_q(t)\ge K\) since \(q>K+1\). Thus truncation costs at least \(K\) beyond the parameter valuation. A ratio of integral index quotient is preserved modulo \(q^K\). Transfer just these finite consequences.

The conjugate test gives \(\eta(ha)-4\eta(a)\equiv0\bmod q^K\). Taking \(a=1\) makes \(\eta(h)\) a unit. The first quotient now reads \(\eta(ha)/\eta(h)\equiv\eta(a)\). For ordinary integer witnesses with reduction group orders \(d_1,d_2\), choose \(j=d_2\), \(h=0\bmod d_1,\ h=4\bmod d_2 q^K\). This works when \(\gcd(d_1,d_2)\mid4,\ q\nmid d_1d_2\).

## Limits

The formal parameter must be defined on the finite points used. The conjugate comparison has to precede division. I did not verify the rank computation or all prime-pattern inputs.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), no use seen. There is no discrete additive index with these two local reductions. For generalizations of Hilbert’s tenth problem the quick test is whether compatible reduction orders exist at enough places.
