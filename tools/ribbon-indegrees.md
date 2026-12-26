---
name: An indegree test for ribbon positivity
does: Reject a ribbon expansion using just the vertex indegrees and the sums of indegrees across edges.
use_when: A coloring symmetric function has expensive Schur coefficients but a few rare colors are easy to track.
kind: counterexample
field: Algebraic combinatorics
status: proved
checked: CHECKED the tableau proof and graph test by hand. Lean checked the pair arithmetic, the chain count in all degrees, two graph counts and an independent five-vertex coloring count. The symmetric-function bridge is by hand.
source: https://arxiv.org/pdf/2612.40046 §2 Proposition 2.1, §§3–6, pp. 2–7. The graph formula and chain classification below are extensions.
found: 2026-12-26
---

## Statement

PROVED by the paper. For $n\ge4$, a homogeneous symmetric function $f=\sum a_\lambda s_\lambda$ that is a nonnegative real combination of ribbon Schur functions must have
$$B(f)=a_{(n-1,1)}+a_{(n-2,1,1)}-a_{(n-2,2)}\ge0.$$

CHECKED extension. For a labeled simple graph on $[n]$ orient edges from small to large. Let $F_G=\sum_\kappa q^{\#\{i\to j:\kappa(i)<\kappa(j)\}}\prod_v x_{\kappa(v)}$, summing over all positive-integer colorings, and assume symmetry in the $x$ variables (as for the paper's unit interval LLTs). Put $d_i=\#\{h:h\to i\}$. For each $s\ge0$ put $N_s=\#\{i:d_i=s\}$ and $E_s=\#\{i\to j:d_i+d_j=s\}$. Then
$$ B([q^s]F_G)=N_s+E_s-E_{s+1}.$$
A negative value excludes a coefficientwise nonnegative ribbon expansion. One pass for indegrees and one for edge sums suffice.

**CHECKED extension for every clique chain.** Take $k\ge2$ consecutive cliques of orders $1+r_i$, $r_i\ge1$. Identify the last vertex of one with the first of the next and order the resulting $n=1+\sum r_i\ge4$ vertices from left to right. For odd $s$ the test never fails. For even $s$,
$$B([q^s]F_G)=\#\{i<k:r_i+r_{i+1}=s\}-\#\{1<i<k:r_i=s\}.$$
Thus two frequency tables of size at most $k$ decide **exactly** which chains violate this particular inequality. With three cliques, an odd middle order $m\ge3$ always gives $-1$ at $s=m-1$, for any two end orders. In particular $K_2\vee K_3\vee K_2$ fails at $q^2$ on five vertices.

## Why it works

CITED ribbon expansion by tableaux with a given descent set. PROVED in §2. Each singleton descent set occurs once in the first hook, each doubleton once in the second. For shape $(n-2,2)$, the two bottom entries are consecutive for a single descent and otherwise determined by the two descents. Each set therefore occurs at most once.

CHECKED. Write $M_\lambda$ for a **single** monomial coefficient of content $\lambda$ in $F_G$. By Jacobi–Trudi and duality of complete and monomial symmetric functions,
$$B(F_G)=M_{(n-1,1)}+M_{(n-2,1,1)}-2M_{(n-2,2)}.$$
Indeed the three Schur coefficients in order are $M_{(n-1,1)}-M_{(n)}$, $M_{(n-2,1,1)}-M_{(n-2,2)}-M_{(n-1,1)}+M_{(n)}$, and $M_{(n-2,2)}-M_{(n-1,1)}$. One exceptional color at $i$ gives $q^{d_i}$. For a pair $i<j$, two equal high colors give exponent $d_i+d_j-\mathbf1_{i\to j}$. Assigning 2 and 3 in both orders gives that same exponent twice except that one order adds one on an edge. Nonedges cancel. Each edge contributes $q^{d_i+d_j}-q^{d_i+d_j-1}$.

**CHECKED chain calculation.** Start with one vertex of indegree zero and let $r_0=0$. Attaching clique $i$ at the vertex of indegree $a=r_{i-1}$ adds fresh vertices of indegrees $1,\ldots,r_i$. A new vertex of indegree $b$ together with its edges from the earlier fresh vertices contributes
$$q^b+\sum_{j=1}^{b-1}(q^{b+j}-q^{b+j-1})=q^{2b-1}.$$
Edges from the attachment vertex telescope to $q^{a+r_i}-q^a$. Summing and canceling the initial $1$ and first $q^{r_1}$ gives
$$ B(F_G)=\sum_{i=1}^k\sum_{b=1}^{r_i}q^{2b-1}
+\sum_{i=1}^{k-1}q^{r_i+r_{i+1}}-\sum_{i=2}^{k-1}q^{r_i}.$$
At odd $s$ each negative term has its own compensating term from that clique. At even $s$ only the two counts remain. For an odd central clique of size $m\ge5$ with a path of any positive length at each end, take $s=m-1$. Adjacent sums are $2$ or $m$, and one internal size parameter equals $s$. For $m=3$ the extra path edges can cancel the obstruction. This explains the distinction between arbitrary paths and single cliques at the ends.

[Chain.lean](../work/2026-12-25/b03/Chain.lean) and its kernel output check the chain recurrence, the even formula, odd nonnegativity and three-clique evaluation. A separate calculation enumerates the five-vertex colorings of contents $(4,1),(3,1,1),(3,2)$ and counts strict ascents on the five actual edges, without indegrees. The signed combination at degree two is $-1$. [Ribbon.lean](../work/2026-12-25/b03/Ribbon.lean) and its kernel output check the local color arithmetic, a separate pair count for odd cliques of order at least five with paths, and graph counts for both §4 examples. Identifying the degree lists and proving the tableau and symmetric-function identities are hand steps.

## Limits

Nonnegativity is only necessary. The six-vertex example needs a different functional. The paper handles such cases by dominating one descent distribution by a sum of others. I did not check the full Kostka computations or claim priority for the extension.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. The general idea would test a proposed positive expansion by an observable nonnegative on every generator. A violation refutes that expansion only. No identification with ribbon generators is known here.
- LLT Schur coefficients (2026-12-26). CHECKED the above formula gives one combination without a tableau model. It narrows possible positive rules and leaves the general combinatorial formula open.
