---
name: Second Hasse derivatives after a dyadic correction
does: Forces an ordinary derivative to be constant from two residual identities even when the second correction survives.
use_when: Reduction at 2 loses all ordinary second derivatives and a rescaled auxiliary polynomial supplies an extra equation.
kind: rigidity
field: Valued polynomial equations
status: proved
checked: Codex checked the Hasse product rule, elimination and primitive-factor argument by hand.
source: https://doi.org/10.5281/zenodo.25647710 §§5–7, especially Lemma 6.1, pp. 4–6.
found: 2026-12-26
---

## Statement

PROVED. Over any characteristic-two field take scalars \(x\ne0,u,q\), polynomials \(P,Z\), \(T=P'\), \(K=PT\). Write \(F^{[2]}=[h^2]F(X+h)\). If
\[
 P^2 Z'=xT^2(u+xT^2),\qquad
 Z^2+xuZ'=q(uK+uXT^2+xP^2K^{[2]}),
\]
then \(T\) is constant and either zero or \(xT^2=u\).

## Why it works

CHECKED. Write \(D=T^2,\ J=Z',\ N=J^{[2]}\). Taking second Hasse derivatives uses \(D'=D^{[2]}=0\) and \((K^{[2]})^{[2]}=6K^{[4]}=0\). Obtain \(P^2N+DJ=0,\ J^2+xuN=q(u+xD)K^{[2]}\). Eliminate \(N,J\) by multiplying twice by \(P^2\), giving
\((u+xD)(x^3T^6-qP^4K^{[2]})=0\).
If \(T\ne0\), put \(G=\gcd(P,T)\), \(P=GA,T=GC\). Differentiating Bézout gives \(G\mid G'\), so \(G'=0\). Hence \(K^{[2]}=G^2(AC)^{[2]}\). Vanishing of the second factor forces \(A^4\mid C^6\), impossible since \(A,C\) are coprime and \(\deg P>\deg T\).

## Limits

At the critical radius \(q\) need not vanish. PROVED in §5 by retaining terms modulo the ideal (2) before passing to the residue field, dividing an integral correction in the valuation ring. I did not replay that full lift or the reported formalization. Only odd coefficients above degree one are killed.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen for the real thermal measure.
- Plane Jacobian conjecture (2026-12-26) — PROVED in this shear setting for the odd-degree obstruction. ARGUED, open more generally. A reduced cluster polynomial of even degree need not contradict the lemma.
