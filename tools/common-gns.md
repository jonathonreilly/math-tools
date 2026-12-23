---
name: Gluing conditional GNS representations over a common laboratory
does: Realizes several conditional strategies on one Hilbert space while preserving full unitary actions and commutation.
use_when: Conditioning changes one side of a joint operator model but all mixed moments on the other side agree.
kind: construction
field: Operator algebras
status: proved
checked: Codex checked the reducing subspace and off-diagonal intertwining
source: https://hexagonmath.org/2612.05869v1 §4, word spaces and gluing, pp. 8–9
found: 2026-12-22
---

## Statement

PROVED · Suppose finitely many states on a common unital star algebra of bounded operator generators give cyclic representations with commuting Alice and Bob generators, including adjoints. Assume their restrictions to the entire Alice word algebra coincide. Then one can realize all Alice generators by one representation and each conditional Bob family by its own operators commuting with that representation, with one common unit vector reproducing the corresponding joint moments. For Bob's extensions to unused summands assume an admissible trivial representation of his relations, as for unitary wire matrices and an output sign.

## Why it works

CHECKED · The GNS inner products on Alice words coincide, identifying their closed cyclic spans with \(K\) and their restricted actions. This subspace reduces Alice since words include adjoints. Write the full spaces as \(K\oplus E_v\), and take \(K\oplus\bigoplus_v E_v\). Use all Alice restrictions. For setting \(v\), keep Bob's full action on \(K\oplus E_v\), trivial elsewhere. His off-diagonal maps between \(K,E_v\) still intertwine the Alice actions by original commutation. The common empty word has the desired moments.

## Limits

Compressing Bob to \(K\) can destroy unitarity. Matching only separately observable marginals misses words mixing alternative Alice settings. This constructs no tensor factorization and imposes no relations between different Bob families. I did not check the full lifting or direct-sum lower bound.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Untested as a scope check for extending a scalar-sector construction. Test equality on **all** mixed words of the common algebra. Even exact agreement permits extra low-energy vectors in \(E_v\). Thus gluing alone cannot extend the scalar gap.
