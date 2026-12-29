---
name: Repairing paired frames without changing low moments
does: Turn a signed matrix rule with vanishing error moments into a rule supported on exact left inverses.
use_when: A pairing constraint fails pointwise but its residual is linear in the sampling indicators.
kind: algebraic
field: Finite group algorithms
status: proved
checked: Codex checked elimination of the inverse and the degree boundary by hand
source: https://hexagonmath.org/pdf/2612.07827v1 §42.7, Lemma 42.15 and Corollary 42.16, pp. 527–528
found: 2026-12-26
---

## Statement

PROVED. Let \(k=\mathbb F_p,\ E=\mathbb F_{p^f}\). Let \(\Lambda\) sum a finite list of pairs \(A\in E^{n\times s}, B\in E^{s\times n}\) with weights in \(k\). Write \(Z=I_s-BA\). For integer \(D\ge0\), suppose
\[
\Lambda(zP(A,B,Z))=0
\]
for every scalar \(k\)-coordinate \(z\) of \(Z\) and every prime-coordinate polynomial of total degree \(\le D-1\) (none for \(D=0\)). Count \(Z\) as separate variables. Append \(r\ge s\) zero rows to \(A\) and \(r\) zero columns to \(B\), with \(fr(p-1)>D\). On *all* polynomials of degree at most \(D\) of this enlarged pair the padded rule equals one signed rule on pairs with \(B'A'=I_s\).

## Why it works

Identify \(E^r\) with the degree \(r\) extension, choose an injection \(S_1:E^s\to E^r\), and let \(S_u=u S_1\) for nonzero field elements. Choose any left inverse \(R_u\) of \(S_u\). Use
\[
A'=\binom A{S_u},\qquad B'=(B,\ ZR_u)
\]
with the **negative** of the old weight for every \(u\ne0\). First sum over old pairs at fixed \(u\). Terms involving \(ZR_u\) disappear by hypothesis. Now dependence on \(u\) has degree at most \(D\). Its sum over the entire field vanishes since every monomial misses exponent \(p-1\) in at least one prime coordinate (even the constant sums to zero). This recovers \(u=0\).

CHECKED by hand. The degree loss after pulling out one error coordinate is exactly one even for several new columns. At equality in the degree cutoff the construction can fail. On the \(S_u\) family with \(s>0\), read \(u\) linearly from one column and test \(\prod_i(1-u_i^{p-1})\), which sees only zero.

## Limits

No positivity. Ordinary degree-\((D-2)\) tests on \(A,B\) alone do not give the stated hypothesis. The paper uses diagonal omission indicators from partial matchings in Lemma 42.22. The global isomorphism running time was not checked.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED No direct use seen. Modular cancellation gives no order bound on real Wilson weights.
