---
name: Removing bad Fourier indices modulo oldforms
does: Recover the full new projection of a level mixture knowing only traces prime to the level.
use_when: A trace formula has missing terms precisely at indices sharing a prime with a square level.
kind: algebraic
field: Modular forms
status: proved
checked: Codex checked the coset permutation and the oldspace congruence by hand, without reconstructing the class number trace formula.
source: https://arxiv.org/pdf/2612.36497v1 §§4.1–4.2 pp. 14–19, Lemmas 4.1–4.2 and (4.8)
found: 2026-12-28
---

## Statement

PROVED in weight two with trivial character. Suppose every prime dividing \(N\) divides it at least twice. For \(M\mid N\) put \(b_M(n)=\operatorname{Tr}(T_n\mid S_2(\Gamma_0(M)))\) with the usual bad-prime \(U\) operators. For arbitrary complex \(c_M\) the series
\[
 F=\sum_{(n,N)=1}\sum_{M\mid N}c_M b_M(n)q^n,\quad n\ge1
\]
is cuspidal at level \(N\), with orthogonal new projection \(c_N\sum_f f\), summing all normalized primitive level-\(N\) forms separately. The paper uses \(M=N/d,\ d\mid N_1\) for a coprime split of a square \(N=N_1N_2\), with \(c_{N/d}=2(-1)^{\Omega(d)}2^{\omega(d)}\) (prime factors with and without multiplicity).

## Why it works

CHECKED \(1-V_p U_p\) deletes multiples of \(p\), where \(V_p h(q)=h(q^p)\). For \(\gamma=(a,b;c,d)\in\Gamma_0(N/p)\), act on the summands \(h((z+j)/p)\) of \(U_p h\). Reindex by \(j'=(b+jd)/(a+jc)\bmod p\). Since \(p\mid c\), this is an affine permutation, and the conjugated integral matrix has lower left entry \(pc\). Thus \(U_p\) lowers the level, so each deletion changes the form only by an oldform. The full trace series of a Hecke-stable subspace belongs to it by the perfect pairing \([q]Th\). The oldspace is stable even at bad primes by this lowering. CITED newform theory identifies the complementary trace series. All proper-level contributions disappear from the projection.

## Limits

At exponent one the permutation argument breaks. Deletion does not itself annihilate every oldform. To isolate one eigenform one still needs a separating good-prime Hecke operator on the cyclic span.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no use seen. No invariant oldspace analogue is available for lattice excitations.
