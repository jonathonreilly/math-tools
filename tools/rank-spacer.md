---
name: Moving equality into a fixed width of ordinal digits
does: Reduce equality of positive exponential constants to two leading rank prefixes of arbitrarily high common degree.
use_when: Positive integer germs admit a rank ladder and only an initial segment of coefficients is available.
kind: logic
field: Ordinal analysis
status: proved
checked: Reader checked growth and the order embedding. Dahn benchmark ranks and external transcendence claims not checked.
source: https://arxiv.org/pdf/2612.40058v1 §4, Theorem 4.1 and (3)–(4), pp. 8–9
found: 2026-12-26
---

## Statement

PROVED. Build constants from 1 by addition, multiplication, division and exp. Given s,t of exponential depth at most h and integer M≥2 construct positive Skolem terms F,G (from 1,x by addition, multiplication and exponentiation) below \(2^{2^x}\) eventually. Order the distinct functions by eventual order and let ρ count predecessors by ordinal order type. The leading Cantor exponent of each rank has degree \(j=2(h+M)\) as a polynomial in ω. Its first \(2h+3\) coefficients, including zeros, are lexicographically smaller for F exactly if s=t, strictly larger otherwise.

## Why it works

CITED. The order is a well-order and \(B_{2a}=x^{x^a}, B_{2a+1}=2^{x^{a+1}}\) have rank \(\omega^{\omega^i}\) at index i. CHECKED. Realize each input as a ratio N/D to error O(1/x), using ordinary fractions and replacing exp(A/B) by \(((xB+A)/(xB))^x\). Log sizes are \(O(x^h\log x)\). Put \(f=B_{2h}N_tD_s,\ g=B_{2h}N_sD_t,\ k=2M-2\), and
\[
 F=(f^2+g^2)^{x^M},\qquad G=B_k^2(2fg)^{x^M}.
\]
Both lie in [B_j,B_{j+1}). The log of \((f^2+g^2)/(2fg)\) is O(x⁻²) at equality and tends to a positive constant otherwise. Hence G/(FB_k) diverges at equality and F/(GB_k) diverges otherwise. If Y/(XB_k) diverges, (a,b)↦Xa+b for a<B_k,b<X embeds ordered copies of the segment below X since positive integer values of distinct a eventually differ by at least one. Thus \(\rho(Y)\ge\rho(X)\omega^{\omega^k}\), forcing a strict difference at or above k.

## Limits

No bound on where the comparison first holds. The degree alone is deliberately identical.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. The pressure test requires uniform numerical inequalities and has no such well-ordered integer filtration.
