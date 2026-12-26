---
name: Integer one-hole flow by cumulative sums
does: Control changes of a conditional mean across adjacent integer values with one sum of defect masses.
use_when: One split has many integer branches and a binary expansion would change the measure.
kind: comparison
field: Sampling and discrete log concavity
status: proved
checked: CHECKED by Codex for the split cost, endpoint weights and grouping of all three future terms
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Exact-Uniform-Sampling-of-Contingency-Tables-with-Arbitrary-Margins-September-24-2026/main.pdf §3, pair summation with surplus, §4, adjacent conditional transport and future square
found: 2026-12-22
---

## Statement

PROVED · Take $n$ pairs in $\{0,\ldots,U\}^2$, $U\ge2$ integral, and a positive weight $f$ on total $nU$, zero elsewhere. Require at most one positive eigenvalue of $[f(p-e_i-e_j)]_{ij}$ for every in-box display of total $nU+2$. A pointwise limit of such weights works too. Use only states with each pair totaling $U$ (balanced), or one at $U-1$, one at $U+1$ and all others balanced.

Fix any balanced prefix $\sigma$. Among fully balanced states with that prefix, let $z_\pm>0$ and $H_\pm$ be masses and weighted means at the next pair $s$ with first value $l-1,l$, respectively, $1\le l\le U$. Let $c_t$ count weight at the same prefix with $s=(l-1,U-l)$ and later pair $t$ at $U+1$. Sum $E_\sigma(H)=\sum\min(f(X),f(Y))(H(X)-H(Y))^2$ once per unit transfer edge between allowed states respecting the prefix. Then
$$
 (H_--H_+)^2\le
 \left(\frac1{z_-}+\frac1{z_+}
 +\frac{2(U+1)^2}{z_-z_+}\sum_{t>s}c_t\right)E_\sigma(H).
$$

## Why it works

PROVED · Display $s=(l,U+1-l)$. On its two possible removals put densities $h=(1/z_-,-1/z_+)$. Process later pairs in order. At a node the old display has one excess unit. For the next pair write $S_i(j)$ for the mass with old removal $i$ and new pair $(j,U-j)$, $u_j$ for the mass with old display intact and new pair $(j-1,U-j)$. Always sum later pairs at balance. The density is balanced, $\sum_j h^tS(j)=0$. Put
$$
 g_j=\frac{\sum_{a<j}h^tS(a)}{u_j}\quad(1\le j\le U),\qquad
 g_0=g_{U+1}=0.
$$
Child $j$ keeps $h$ and appends **$g_j,-g_{j+1}$**. This restores balance and increases the total mass-weighted squared density by $2\sum u_jg_j^2$.

CHECKED · For each future pair $t$ define $V_t$ by removing two old units with $t=(a,U+1-a)$, summing with weight $w_a=a(U+1-a)$, $1\le a\le U$, all other unprocessed pairs balanced. The projection in [balanced-signature](balanced-signature.md), with the displayed total here $U+1$, bounds the increase by $-h^tV_th$ at the current split. Indeed its second difference on $u_jg_j^2$ transfers to $2w_j-w_{j-1}-w_{j+1}=2$, with zero scalar endpoints. No out-of-box endpoint matrix is used.

For any later $t$, the sum of child forms minus its parent form is
$$
 \sum_{k=0}^{U-2} K_t(k)(g_{k+2}-g_{k+1})^2\ge0,
$$
where $K_t(k)$ uses the same weighted surplus at $t$, old display intact and current pair $(k,U-2-k)$. The old terms partition, mixed terms in adjacent branches cancel, and the three double removals at branches $k+2,k+1,k$ supply the square. Thus each cost is bounded by the negative root form. Its diagonals contribute nonpositively and the off-diagonal mass is at most $(U+1)^2c_t$.

PROVED · At each leaf the one-removal states make a clique. Send each noncentral demand $fh$ to a maximum-weight vertex. The squared flow divided by edge weight costs at most the leaf potential. Each used edge recovers its display by coordinatewise maximum. Each ordinary negative pair occurs twice with opposite demands. Only the two target laws survive, so Cauchy–Schwarz gives the estimate.

## Limits

CHECKED · For zeros pass to the limit **after** eliminating the flow. Extending $H$ arbitrarily on zero-weight vertices works on this finite domain. The full slice supplies two-hole terms outside the graph. The factor grows quadratically in $U$, and uncontrolled $c_t$ can dominate. The [prefix repair](prefix-repair.md) bounds them in the table application. I did not certify the chain's mixing constants.

## Tried on

- Yang–Mills (2026-12-22), ARGUED · No direct use at unbounded representation cutoff. First test the two-removal form after imposing the vertex constraints and the growth of the weighted surplus. Unrestricted positive Wilson insertions already fail the binary test in [the five-vertex example](../work/openai/b14/wilson-tests.md).
- Sampling integer flows with hard capacities, ARGUED · Look for a paired representation with a prefix-preserving circulation repair. An early forced change on a bridge kills that repair.
