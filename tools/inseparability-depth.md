---
name: Testing inseparability depth by two ramification counts
does: Two pole-divisibility tests certify that a function has at least the Frobenius depth of a chosen parameter.
use_when: One has existential access to pole orders modulo a prime but cannot name a place or define all constants.
kind: logic
field: Function fields
status: proved
checked: Codex checked both fibre counts and the depth contradiction by hand.
source: https://doi.org/10.5281/zenodo.25647953 §4, Lemma 4.1 and Proposition 4.2, pp. 7–9.
found: 2026-12-26
---

## Statement

PROVED (geometric part). Let \(K=\kappa(C)\) for a smooth projective integral curve of genus at most \(g\) over an algebraically closed field of characteristic \(p>0\). Fix nonconstant \(u\), and a predicate \(\Phi_u(b)\) true on \(\mathbb F_p[u]\) and implying \(\ell\mid v(b)\) at every pole of \(b\) where \(u\) is regular. Take prime \(\ell\ne p\) and integer \(0<\epsilon<\ell<p\epsilon\). Put \(H=4+4g,\ Q=p^s\ge10H+25,\ d=\max\{i:u\in K^{p^i}\}\).
Accept \(x\) if \(x^p=x\) or, for powers \(q,r,\Lambda\) of \(p\) with \(q\ge Q,r\ge p,\Lambda\ge1\), both
\[
 \Phi_u((u^q-u)^{\ell\Lambda}/(x^Q-x)),\qquad
 \Phi_u((x^r-x)^\ell/(u^q-u)^\epsilon)
\]
hold with defined fractions. All \(\mathbb F_p[u]\) pass and all passing \(x\) lie in \(K^{p^d}\).

## Why it works

CHECKED. For \(x=P(u)\) nonconstant, choose \(\mathbb F_q\) splitting \(P^Q-P\), take \(\Lambda\) large to cover multiplicities and \(r=q\). Conversely write \(x=x_0^{p^a},u=u_0^{p^d}\) with separable degrees \(D,E\) for \(x_0,u_0\). Constants are automatic. The first test forces all unramified preimages under \(x_0\) of \(\mathbb F_Q\) above \(u_0\)-values in \(\mathbb F_q\cup\{\infty\}\). Thus \((Q-H)D\le(q+1)E\). If \(a<d\), at an unramified preimage of \(\mathbb F_q\) for \(u_0\) the second test forces ramification for \(x_0\). At a simple zero before Frobenius the order would be \(\ell p^a-\epsilon p^d<0\) prime to \(\ell\). A nonzero finite numerator or a pole there would give an even smaller negative order with that same residue. Hence \((q-H)E\le(2+2g)D\), incompatible with the first count. Both use Riemann–Hurwitz, charging \(e\le2(e-1)\) for ramified fibres.

## Limits

This sandwich alone does not define the polynomial ring. CITED inputs to the paper include rational-field witnesses and integer coding. I did not audit all five predicate constructions, coding or undecidability consequences.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen. The inseparability test is specific to positive characteristic.
- Hilbert's tenth problem over the rationals (2026-12-26) — ARGUED, failed as a direct transfer. Neither arbitrarily large Frobenius fibres nor the curve ramification budget is available.
