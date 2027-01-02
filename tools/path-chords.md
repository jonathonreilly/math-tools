---
name: Exponential connectivity from weighted visits to a planar path
does: Turn a quadratic Laplace budget with linear square growth into exponential decay without counting microscopic paths.
use_when: A long cluster admits weighted tests but the cost of listing all paths exceeds the cost per step.
kind: decay-and-gaps
field: Planar probability
status: proved
checked: Codex checked the conditional mass argument, tree cut, variation estimate and entropy balance by hand
source: https://github.com/mengkunli-byte/sine-gordon-mass-gap/blob/069442d801df3d991b617be3f59d8ec550c93dbe/D3.pdf §§5.1–5.4, pp. 22–26, (5.1)–(5.3)
found: 2026-12-26
---

## Statement

PROVED (isolated implication). On planar unit cells with connected nearest-neighbour cluster traces, write $B(v)=\sup_Q\sum_{i\in Q}v_i/\operatorname{side}(Q)$ over lattice squares. Suppose uniformly for $v\ge0$ supported in the allowed interior, $B(v)\le b$, $S\ge0$, the probability of one cluster through $o$ reaching sup-distance 30 and collecting $\ge S$ weight on **distinct** visited cells is at most $C\exp(C\sum v_i^2-cS)$, $b,c>0$. Then reaching distance $D$ costs at most $C'e^{-c'D}$ if the ball of radius $2D+30$ is interior. Constants depend only on the test constants.

PROVED (input in §5.2). With independent fair cluster signs, associated magnitudes and bonds, suppose increasing events of probability $\ge p$ merge all arms reaching ten from a cell and give such a cluster mass $\ge p$ within eight. On the event $A$ above intersect the event at $o$ to obtain $A'$ with a unique witness. Its visits on $A'$ are increasing events. Association at each visit gives mean mass weighted by $w_j=\sum_{|i-j|_\infty\le8}v_i$ conditional on $A'$ at least $p^2S$. Sign averaging gives a product of coshes, so Jensen gives $\Pr(A)\le(2/p)e^{-p^2S}E e^{X(w)}$ for the signed mass $X(w)$. A small-$B$ quadratic Laplace estimate suffices.

## Why it works

CHECKED. Stop the path at first exit. Fix large $s$ before $D$. Nest maximal nets at radii $r_j=100^js\le D$ including $o$, with nearest parents. Give nodes capacity $r_j/s$. A cut above the leaves in a subtree covers the path near its centre by boxes of radii $2r_j$ for cut nodes. Projection to distance a quarter of the subtree radius forces total capacity comparable to the top capacity. Fill children in order with at most one partial child per parent. Thus at scale $r$ there are $O(D/r)$ used nodes by summing the bounds for full nodes at coarser levels. Record rounded child offsets with bounded bits each. This gives $\asymp D/s$ separated leaves, $O(t/s)$ per square of side $t\ge s$, and $\exp(O(D/s))$ descriptions.

Near each leaf follow a subpath out to $s/8$. In a box of radius $s/3$, if it visits $>Ms$ cells, test with $\gamma/s$, gaining $M\gamma$ for $O(\gamma^2)$ squared cost. Otherwise project along a long axis. The lower envelope has variation $\le2Ms$ since every sublevel run pays for at most two jumps and contains a visited site at that level. On an aligned interval of length $s/100$, some dyadic level of $k=2^l$ pieces of length $r$ has at least half within $\eta r$ of their chords. Write the envelope as a difference of increasing functions. Their slopes along random dyadic branches are nonnegative martingales of bounded initial sum. Discard slopes above $1600M$ by Markov. For the rest choose fixed depth $K$ with $2^{-K}1600M<\eta/4$. Failure forces a descendant slope change $\ge\eta/4$ and hence a fixed conditional gain for $1/(1+x)$ by strict convexity on $[0,2^K1600M]$. The sum of gains for both slopes over levels is at most $2K$.

Round heights to $\eta r$. On bands of half-width $2\eta r$ test with $\gamma/(\eta r)$. Column sums are $\le5\gamma$, gain $\ge k\gamma/(2\eta)$, squared cost $\le5k\gamma^2/\eta$, description cost $O(k\log(CM/\eta))$ by total variation of rounded increments. Choose $\gamma$ small, $M$ large, $\eta$ small, then the depth bound and $s$ large with $\eta r\ge10$. This beats any fixed tree entropy per leaf. Sum disjoint tests **before** using the probability bound. Leaf growth preserves $B=O(\gamma)$. The deterministic costs factor without independent paths.

## Limits

The Laplace input for sine-Gordon uses Proposition 8 and planar corridors. I have not verified the ultraviolet estimates. The resulting rate can be extremely small. A positive mass for every microscopic visit is unnecessary.

## Tried on

- Yang–Mills (2026-12-26) · CHECKED failure of direct transfer. Two crossing corridors in projection can pass at different transverse coordinates in four dimensions. ARGUED. Try the entropy argument only after obtaining weighted distinct visits for a projected connected defect. A projection with bounded diameter despite a long defect must be excluded or another pair of axes used.
