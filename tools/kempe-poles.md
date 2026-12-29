---
name: Cancelling diagonal poles by independent colour exchanges
does: One alternating factor per switchable component removes simultaneous poles before taking absolute values.
use_when: A state sum has spurious poles where two colours coalesce and several independent local involutions.
kind: algebraic
field: Foam evaluation
status: proved
checked: Codex proved a sufficient factorized orbit criterion and checked the failure of pairwise residue tests alone
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/foam-evaluation-robert-wagner.html §4, EL 1.1, EL 1.4, EL 1.8 and EL 1.24
found: 2026-12-28
---

## Statement

PROVED. The sum in Robert–Wagner evaluation of a closed decorated foam with integral decorations is an integral symmetric polynomial. The proof uses exchanges on unions of components carrying exactly one of two adjacent pigments. For a legal exchanged set $A$ the sign multiplier is $(-1)^{\lfloor\chi(A)/2\rfloor}$.

CHECKED (portable sufficient condition). Write $R=\mathbb Z[x_1,\ldots,x_N]$. Suppose a finite symmetric sum has terms with numerators in $R$ and denominators consisting only of products of differences. At each adjacent diagonal $d=x_i-x_{i+1}$ partition the terms into packets, each with sum
$$d^{-p}H\sum_{\epsilon\in\{0,1\}^r}(-1)^{|\epsilon|}\prod_{j=1}^r f_{j,\epsilon_j}.$$
Allow different partitions and $0\le p\le r$ per packet. Require $H,f_{j,b}\in R_{(d)}$ and $f_{j,0}-f_{j,1}\in dR_{(d)}$. Then the sum belongs to $R^{S_N}$.

## Why it works

CHECKED. Factor the alternating sum as $\prod_j(f_{j,0}-f_{j,1})$. It pays for $r$ copies of the diagonal. Permutation symmetry transports regularity to every diagonal. Unique factorization removes all denominators. On a closed oriented connected surface the half Euler characteristic is $1-g$, so a sphere contributes one minus sign and a torus contributes none. This explains why one counts components separately.

## Limits

The factorized test is my sufficient version. I did not reconstruct the foam sign proof or its full denominator comparison. Individual first differences do not pay for higher poles. For a two-bit numerator table $(0,0,0,d)$ every edge difference is divisible by $d$, yet the mixed difference is only $d$.

## Tried on

- Yang–Mills mass gap (2026-12-28) · ARGUED. Open as a cancellation test for a colour expansion. In a basis using SU(2) eigenangles, inspect the smallest diagram with two switches sharing an intertwiner. A mixed coefficient linear in the colliding difference kills the two-pole argument. Regularity by itself gives no small bound at large coupling.
