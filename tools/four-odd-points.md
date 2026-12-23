---
name: Four odd valuations with simultaneous local norms
does: Constructs a rational function with controlled sign changes and prescribed local norm behavior.
use_when: A sign argument needs a globally principal parity divisor on a curve of arbitrary genus.
kind: construction
field: Arithmetic geometry
status: proved
checked: Codex checked the two pigeonhole steps and the local norm quotient
source: https://hexagonmath.org/2612.05851v1 §2, Lemma 2.1 (3–4)
found: 2026-12-22
---

## Statement

PROVED · On a smooth projective geometrically integral curve \(X/\mathbb Q\), fix an imaginary quadratic field \(K\) and a finite set \(S\) of rational primes. Suppose infinitely many distinct closed points \(Y\) have \(K\otimes E\simeq E\times E\) for every factor \(E\) of \(\mathbb Q(Y)\otimes\mathbb Q_p\), every \(p\in S\). There is \(f\in\mathbb Q(X)^\times\) with odd order at exactly four of these points and even order everywhere else, a norm from the constant quadratic algebra over \(\mathbb Q_p(X)\) for every \(p\in S\).

## Why it works

CITED · Mordell–Weil makes \(\mathrm{Pic}(X)/2\) finite. Form disjoint equal-class pairs and choose \(\mathrm{div}(g)=Y-Y'+2D\). CHECKED · At a nonsplit \(p\) put \(k=\mathbb Q_p,\ M=K_p\). The divisor over \(k\) is the pushforward of a degree-zero divisor \(C\) over \(M\). Split points lift with degree one and inert coefficients are even. The represented degree-zero classes \(H\subset J(M)\) contain \(bJ(M)\) by base extension to a point of degree \(b\) and norm back. Thus \(H/2H\) is finite since multiplication by \(2b\) is open on the compact local Jacobian.

Equal classes modulo \(2H\) give a quotient, after removing a norm, with even divisor. These functions modulo squares map by half-divisor to \(J(k)[2]\) with kernel the finite constant square classes. Squares are norms. Choose two pairs agreeing in all local norm quotients and divide. Disjointness preserves four odd orders.

## Limits

This selects four points, with no control of their locations beyond the input sequence. The local hypotheses and separate isolation of one real branch matter. I did not verify the Shimura curve or reduction arguments.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No use seen. Real branch signs from arithmetic reciprocity have no evident analogue for the positive Wilson partition function.
