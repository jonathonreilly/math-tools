---
name: Regular tensor summands from a distinguishing coloring
does: Promote local regular representations to several copies of the global regular representation despite permutations of factors.
use_when: A group permutes tensor factors and acts faithfully through the combination of permutation and local actions.
kind: algebraic
field: Finite group representations
status: proved
checked: CHECKED by the reader, freeness of the tensor orbit and disjointness under color translations.
source: https://arxiv.org/pdf/2612.40255 §7.1, Lemma 7.1, p. 16, using §5
found: 2026-12-26
---

## Statement

**PROVED** (tensor step). Let a finite group $D$ act on a nonempty finite index set $J$ and on a complex tensor product by compatible transports of factors. Write $D_j$ for the quotient of the stabilizer of $j$ acting on that factor. Suppose the common kernel of the permutation and all local actions is trivial, and each factor contains at least $k$ copies of the regular $D_j$-module for a prime $k\nmid |D|$. Suppose the induced permutation group admits a coloring $f:J\to\mathbb F_k$ preserved only by the identity permutation. Then the tensor representation contains at least $k$ copies of the regular $D$-module. The same holds after a scalar character twist.

## Why it works

**CHECKED** Choose regular bases indexed by color in one factor of each orbit and transport them. Different choices of transport differ by a local action, hence preserve the color and permute the regular basis freely within that copy. A pure tensor with the prescribed colors and one basis element per site has trivial stabilizer. Its orbit is made of distinct basis tensors. Translated colorings $f+c$ have disjoint orbits because $g f=f+c$ implies $|g|c=0$. A character twist is absorbed by rescaling the orbit basis.

## Limits

**CITED** The paper obtains the distinguishing coloring by a coprime permutation theorem. An action merely up to scalar on each factor needs a separate check of the extension and twist. I did not rederive the extraspecial-group extension.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) — No direct use. Permuting finite factors may isolate degeneracies but does not suppress their transfer weights.
