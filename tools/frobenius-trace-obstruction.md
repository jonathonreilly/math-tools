---
name: Frobenius powers as a finite-list obstruction
does: Rules out finitely many rational formulas for counts containing a surviving curve trace.
use_when: A counting formula mixes finite-valued residue data and a positive-genus point count.
kind: counterexample
field: Arithmetic statistics and subgroup growth
status: proved
checked: Codex checked the prime selection, Newton recurrence and finite-list reduction independently of the enumeration.
source: https://arxiv.org/pdf/2612.34698 §2 Proposition 2.1 pp. 4–5 and equation (1.2) p. 2
found: 2026-12-22
---

## Statement

PROVED for the paper’s genus-two curve. CHECKED general form using the same CITED inputs — For a smooth projective geometrically connected curve \(C/\mathbb Q\) of genus \(g>0\), write \(t_p=p+1-\#C(\mathbb F_p)\) at good primes. These integers are unbounded in absolute value and cannot eventually belong to \(\{R_i(p)\}_{i=1}^k\) for any finite set of rational functions in \(\mathbb Q(X)\). The same obstruction applies to \(P_{i(p)}(p)+B(p)t_p\) for finitely many rational functions \(P_i\) and nonzero rational function \(B\).

## Why it works

Assume a finite set \(S\) contains all good traces, adjoining any finite exceptions. Fix **one** good \(p\). Let \(s_j=p^j+1-\#C(\mathbb F_{p^j})\) for \(1\le j\le 2g\). Choose a prime \(\ell\ne p\) larger than every \(|s_j-a|\) for \(a\in S\). CITED good reduction and the trace formula identify \(s_j\bmod\ell\) with the trace of the \(j\)-th Frobenius power on Jacobian \(\ell\)-torsion. CITED Chebotarev realizes each such conjugacy class at a good prime avoiding \(\ell\). Congruence then forces equality with a member of \(S\).

CHECKED — Recursing \(k e_k=\sum_{j=1}^k(-1)^{j-1}e_{k-j}s_j\), \(e_0=1\), leaves finitely many possibilities for \(e_{2g}\), whereas the Frobenius determinant is \(p^g\). The auxiliary prime may depend on \(p\). CITED Weil gives \(|t_p|\le2g\sqrt p\), so each unbounded rational function grows too quickly, and the remaining functions are bounded. Subtract and divide to treat the mixed count.

## Limits

The paper announces its enumeration without the full computations. The trace proof cannot certify that coefficient. A sum over other families may cancel it. Genus zero has identically zero trace.

## Tried on

- Yang–Mills (2026-12-22) — No use seen for a continuum transfer spectrum. The argument requires arithmetic Frobenius and a prime-indexed family.
- Higman’s PORC conjecture (2026-12-22) — Test the coefficient of the trace after adding every omitted isomorphism type of the given order. Cancellation would kill this obstruction. Open at the level of the total count in this paper.
