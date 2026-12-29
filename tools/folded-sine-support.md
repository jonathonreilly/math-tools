---
name: Folded Galois signs for positive intertwiners
does: Eliminate matrix entries using cyclotomic conjugates, then bound surviving multiplicities by a positive row.
use_when: An entrywise nonnegative rational matrix commutes with a finite sine transform and a diagonal phase.
kind: rigidity
field: Modular invariants
status: proved
checked: CHECKED by Codex via a signed permutation commutant and the three sine inequalities at n=30
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/ciz-ade-modular-invariants.html §§4, 6–7, CT 1.13–15 and 1.23
found: 2026-12-28
---

## Statement

PROVED vacuum-row analysis, with CITED arithmetic classification. Let \(n>2\) be integral, \(1\le a,b<n\), \(S_{ab}=\sin(\pi ab/n)\), \(T_{aa}=\exp(2\pi i a^2/(4n))\) diagonal. Suppose \(Z\) is entrywise nonnegative rational, \(ZS=SZ,\ ZT=TZ,\ Z_{11}=1\). For each unit \(u\bmod 2n\), reduce \(ua\) to \(\epsilon_u(a)\pi_u(a)\bmod 2n\), with sign \(\pm1\) and \(1\le\pi_u(a)<n\). Then
\[
 Z_{ab}\ne0\ \Longrightarrow\
 a^2=b^2\bmod 4n,\quad \epsilon_u(a)=\epsilon_u(b)\ \text{for every }u.
\]
Surviving values are constant under simultaneous folds. Moreover \(\sum_b Z_{1b}S_{bc}\ge0\) for every \(c\). No symmetry of \(Z\) is required.

## Why it works

CHECKED. Replace \(S\) by \(2iS\) to work in \(\mathbb Q(\zeta_{2n})\). The automorphism \(\zeta\mapsto\zeta^u\) sends this matrix to its signed row permutation \(P_u(2iS)\). Commutation and invertibility by sine orthogonality give \(ZP_u=P_uZ\). Opposite signs force a zero. The diagonal phase gives the congruence, and row 1 of \(SZ\) is nonnegative.

For integral entries at \(n=30\) the congruence alone leaves \(1,11,19,29\) in row 1 (reduce modulo 8, 3 and 5). Write the last three entries \(x,y,w\). Put \(s(b)=\sin(\pi b/30)\). At \(b=2,4\), positivity gives \((1-w)s(b)+(x-y)s(11b)\ge0\). The latter sine has opposite signs at the two tests and magnitude larger than \(s(b)\). Hence \(w\le1\), \(x=y\) by integrality. Testing 3 gives \(2x\le1+w\).

## Limits

I did not check the all-level arithmetic list or reconstruction of the full matrix. The vacuum row alone is ambiguous, for instance D and E at \(n=18\). Positivity as a quadratic form does not enforce the sign rule. Irrational entries may move under the automorphism.

## Tried on

- Yang–Mills (2026-12-28), ARGUED, failed on a direct spin cutoff. A diagonal matrix commuting with this sine transform must be scalar since its first row has no zeros. A nonconstant heat multiplier already fails that test. One may test integer fusion multiplicities separately, but the resulting support does not control thermal weight.
- Classification of higher-rank modular invariants (2026-12-28), ARGUED, untested here. Compute signed Weyl folds on regular labels and first check whether the transform acquires a common scalar times a signed permutation under Galois action.
