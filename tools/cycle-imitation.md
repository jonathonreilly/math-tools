---
name: Simulating odd quaternionic multiplicity on short cycles
does: Match energies and simple four- and six-cycle traces using only complex copies when the row conflict graph is colorable.
use_when: A proposed inverse invariant uses only short cycles on a small number of distinct rows.
kind: counterexample
field: Matrix invariants
status: proved
checked: Codex · recomputed the three common power sums and the cancellation per distinct pair
source: https://hexagonmath.org/2612.09404v1 §5, second obstruction using row characters
found: 2026-12-29
---

## Statement

PROVED · In a bipartite graph orient edges from left to right, put arbitrary $d\times d$ quaternion matrices on them and adjoints on reverse edges. Consider edge squared Hilbert–Schmidt norms and real traces of alternating products on specified simple four- and six-cycles, all with the same odd integer multiplicity $M$. Suppose the left vertices admit $q=2^k$ colors with distinct colors for all rows together on any queried cycle, and $M\ge4q-1$. All these readings can be reproduced exactly by finitely many complex blocks of size $2d$ and weight one. Thus with infinitely many spare complex blocks and finite support per assignment, adding the quaternionic block does not enlarge this attainable set.

## Why it works

CHECKED · Label colors $x\in\mathbb F_2^k$. Embed each matrix by the complex representation of the quaternions, doubling real traces. In each new copy scale every edge of row $x$ by $\sqrt{w(x)}$. Use the following copies.
- For every $h\ne0$ use both $1\pm 2^{-3/2}(-1)^{h\cdot x}$ as weights.
- Use two constant weights $(3\pm\sqrt5)/4$.
- Add $(M-4q+1)/2$ unit weights.

Each row in a cycle occurs twice. Thus for $j=1,2,3$ distinct colors one needs the sum over copies of their weight products to equal $M/2$. The first group contributes $2(q-1)-\binom j2/4$ since the nontrivial character sum of each difference is $-1$. The two common weights contribute $3/2,7/4,9/4$ respectively, exactly compensating. The unit copies finish the identity.

## Limits

No assertion for repeated rows in a walk, longer cycles or finite exhausted supplies. A fourth-order product would also see a four-color character sum. The arithmetic occurrence of the two supplies is not asserted.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) A negative test for proposed nonabelian diagnostics, open in the physical model. If a test sees only these short traces with free block amplitudes, the complex imitation defeats inference of odd quaternionic multiplicity. First check whether link unitarity forbids the row rescaling. Complex blocks do not model U(1) automatically.
