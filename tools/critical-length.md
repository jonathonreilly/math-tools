---
name: Bounding critical intersection length by a Jacobian order
does: Convert a low-degree difference of powers and a vertical Jacobian into a bound on the summed critical valuations.
use_when: A resultant is too large at infinity and its finite zeros must be counted with multiplicity.
kind: bound
field: Algebraic geometry
status: proved
checked: I checked the leading coefficient, determinant with repetitions, and Smith length.
source: https://arxiv.org/pdf/2612.35861v1 §6, PDF pp. 6–7, Lemma 3, (9)
found: 2026-12-26
---

## Statement

**PROVED.** Over an algebraically closed characteristic-zero field \(K\) take \(U,V\in K[[z]][w]\) with \(U_zV_w-U_wV_z=z^b u(z)\), \(b\ge0\) integral and \(u\) a unit. Let reductions \(F,G\) have degrees \(pm,qm\) for integers \(p,q\ge2,\ m\ge1\). Suppose \(H=G^p-F^q\ne0\), \(h=\deg H<pqm\). For the \(pm-1\) Puiseux roots of \(U_w\) of nonnegative valuation, with multiplicities and \(\mathrm{ord}(z)=1\),
\[
 \sum_i\mathrm{ord}\,V_w(z,w_i)
 \le b\big[h-(pq-p-q)m-1\big].
\]

## Why it works

**CHECKED.** The identity \(G^{p-1}(pFG'-qF'G)=FH'-qF'H\) has right-hand degree \(pm+h-1\) because the leading multiplier is \(h-pqm\). Subtract \((p-1)qm\) to bound the degree of \(\gcd(F',G')\). Let \(W\) be the monic product over bounded roots. Factoring each linear term with minimum coefficient valuation zero shows that unbounded roots reduce to constants. Conjugacy gives \(W\in K[[z]][w]\), reducing to a scalar multiple of \(F'\).

On the free module modulo \(W\), multiplication by \(V_w\) has determinant equal to the product of the critical evaluations, including repetitions by triangularity. The bracket makes its cokernel annihilated by \(z^b\). Its reduction has dimension \(\deg\gcd(F',G')\). Thus at most this many Smith factors have positive order and each costs at most \(b\).

## Limits

**CHECKED.** For \(p=2,q=3,h\le2m\) the cost is at most \(b(m-1)\). A zero difference of powers removes the degree argument. Escaping roots require separate charts and every ramification changes valuation units.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No use seen for the positive real transfer estimate.
- **PROVED · Jacobian conjecture (2026-12-26).** Used in the fixed degree exclusion in the paper. For another pair, test whether the sum of all chart budgets is strictly below the forced resultant degree.
