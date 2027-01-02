---
name: Gluing local unitary conjugations on a permutation graph
does: Place several block permutations near a common subalgebra with operator error independent of the number of vertices.
use_when: Exceptional edges need different changes of basis but are separated by long stretches of identity transport.
kind: comparison
field: Operator algebras
status: proved
checked: CHECKED by the reader, the operator norm bound, its extension under domination and a failure of local estimates alone.
source: https://arxiv.org/pdf/2612.40202 §3.3, Theorem 3.7, pp. 57–59
found: 2026-12-26
---

## Statement

**PROVED** (finite step). On a finite vertex set let each generator be a block permutation, one unitary block $B_{g,v}$ from $v$ to $gv$ in a unital C*-algebra. Use their undirected graph distance. Suppose sets $Z_i$ have pairwise distances $>2R+1$, $R\ge1$. Every nonidentity block has both ends in one $Z_i$, and there $V_i B_{g,v}V_i^*$ belongs to a common unital subalgebra $E$, where $V_i=\exp(iH_i)$ for self-adjoint $\|H_i\|\le\pi$. A single block diagonal unitary conjugates all generators to within $\pi/R$ of matrices over $E$.

## Why it works

**CHECKED** Put $f_i(v)=(1-\operatorname{dist}(v,Z_i)/R)_+$ and $U_v=\exp(i\sum f_i(v)H_i)$. No edge touches two different positive supports. On every ordinary edge the conjugated block $U_{gv}U_v^*$ differs from identity by at most $\pi/R$ by integration along one exponential. Replace it by identity. Squaring the error as $D^*D$ gives block diagonal, hence maximum block norm. The source separates the exceptional sections of a tree action and uses spare invariant vectors to build the different $V_i$.

**CHECKED** More generally if the error blocks obey $\|D_{vw}\|\le\epsilon K_{vw}$ for a nonnegative scalar matrix, applying $K$ to the vector of component norms gives $\|D\|\le\epsilon\|K\|_{2\to2}$. This is enough for the same bound with a contraction envelope.

## Limits

A dense matrix can amplify entry errors. The all-ones matrix has norm equal to its size. For a word of length $m$ the telescoping bound for unitary replacements is $m\pi/R$. I did not verify the AF classification.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) — Test on transfer through a fixed physical slab with sectors defined by coarse gauge-invariant data. First estimate the normalized scalar envelope of transitions between sectors requiring incompatible basis changes. The entrywise estimate fails without either sparsity or a bounded envelope. The [slab test](../work/2026-12-25/b22/wilson.md) gives the corresponding top-two bound for a rank-one model. Open for Wilson data.
- **ARGUED** AF approximation for self-similar group algebras (2026-12-26) — check graph separation and the finite-corner condition separately. The source achieves the limit approximation for its directed generators.
