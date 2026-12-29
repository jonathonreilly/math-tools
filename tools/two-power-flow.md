---
name: Two probability bounds for forcing expensive pairs
does: Turn bounded square energy at each depth into frequent good levels and rule out low-overlap payments for all separated pairs.
use_when: A tree has two transition bounds, and pairs can charge either endpoint against a common finite measure.
kind: multiscale
field: Hyperbolic geometry
status: proved
checked: CHECKED by Codex by rederiving the frequency and an explicit probability-class estimate. Puncture geometry, uniformization and the full proof are not certified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Modulus-Proof-of-Cannons-Conjecture-September-23-2026/paper.pdf §5, level energy and §6, pairs (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Modulus-Proof-of-Cannons-Conjecture-September-23-2026/build/sections/04_flow.tex#L375-L462) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Modulus-Proof-of-Cannons-Conjecture-September-23-2026/paper.pdf §6, multiplicity and lower cost (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Modulus-Proof-of-Cannons-Conjecture-September-23-2026/build/sections/05_pairs.tex#L247-L356)
found: 2026-12-28
---

## Statement

PROVED mechanism in the subexponential case. CHECKED formulation. A finitely branching tree carries positive sizes $0<\Delta_v\le\Delta_{\rm parent}$, root size $\Delta_0$, and a probability flow $P$ starting with one. At each depth $\sum_v\Delta_v^2\le E$. With $A>1$, $\gamma>0$, $b>\tau>0$, require for each child the conditional probability bounds
$$p\le A^{-\gamma}t,\qquad
 p\le \begin{cases}A^{-b}t^2&\text{bad parent},\\ A^\tau t^2&\text{good parent},\end{cases}
\quad t=\Delta_{\rm child}/\Delta_{\rm parent}.$$
Then the mean bad mass of generations $0,\ldots,n-1$ is at most
$$\frac{\tau}{b+\tau}+\frac{\log_A(E/\Delta_0^2)}{(b+\tau)n}.$$
In particular good mass reaches $1/2$ infinitely often.

Suppose those levels have at most $C_0 A^{Qn}$ nodes for $Q>0$, good nodes split among at most $H$ patterns, and each node’s near partners including itself have total mass $o(1/n)$ uniformly, with symmetric nearness. For every far pair of good nodes in the same pattern assign one endpoint $i$ and a measurable set costing at least $c\Delta_i^2$ in a common finite measure $\mu$, $c>0$. The multiplicity of the assigned sets at such a level must be at least a constant times $A^{2\gamma n}/n^2$ for large $n$.

## Why it works

CHECKED. If $m_v$ counts bad ancestors, multiplication gives $\Delta_v^2\ge\Delta_0^2P_v A^{(b+\tau)m_v-\tau n}$ and $\Delta_v\ge\Delta_0 A^{\gamma n}P_v$. Sum the first, apply Jensen and count ancestors by flow conservation. For the second assertion discard probabilities below $(4C_0 A^{Qn})^{-1}$, losing at most $1/4$. Split by pattern and the remaining $O(n)$ dyadic bands. One class of $N$ nodes in $[p,2p)$ has $Np\gtrsim 1/n$. Each node has $o(N)$ near partners. Thus order $N^2$ unordered pairs each cost at least $c\Delta_0^2 A^{2\gamma n}p^2$, whichever endpoint pays. Integrate multiplicity to conclude.

PROVED application. The paper takes $A=a^D$, $b=1/2$, $\tau=1/20$. The inverse prefix near a puncture and the source prefix of a fixed ancestor determine complementary pieces of the **same** geodesic word, giving boundedly many near descendants per ancestor. Charging balls of radii comparable to $R^2/d_{ij}^2$ costs multiplicity only $O(A^{\gamma n})$ after enlargement. This contradicts the second bound.

## Limits

The square bound alone gives frequency but no amplification of pair cost. Common measure, a near-mass bound and multiplicity for the actual enlarged sets matter. The argument gives selected depths, not every depth.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED · open as a test for a proposed bad-scale cascade. Measure the change of a bounded doubling observable on nested source ranges. A persistent bad parent must split into sufficiently many children with comparable response. First try a single monotone crossover. Its disjoint child increments have $\sum t_i^2\le1$, making the bad-parent transition impossible. A Wilson-specific replication estimate would have to produce genuine multiple copies of response.
