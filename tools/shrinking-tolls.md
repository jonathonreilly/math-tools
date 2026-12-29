---
name: Shrinking shortcuts with protected endpoint tolls
does: A positive path price survives arbitrarily fine shortcut levels that force pointwise oscillation bounds at all missing ends.
use_when: Completion by limits of paths might violate admissibility and an energy estimate only controls almost every trace.
kind: multiscale
field: Transboundary modulus
status: proved
checked: CHECKED by Codex for payment at repeated junctions, the order of limits and a segment shortcut test
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Koebes-Circle-Domain-Conjecture-September-23-2026/build/sections/03-barriers.tex#L396-L624 (§ Collar concatenation and jump removal) | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Koebes-Circle-Domain-Conjecture-September-23-2026/build/sections/03-barriers.tex#L625-L840 (§ Proof of the barrier theorem)
found: 2026-12-26
---

## Statement

**PROVED, specialization without tags or gates.** In the quotient sphere $X=G\cup B$ obtained by collapsing the complementary components of a sphere domain $G$, let $E,C$ be nonempty compact subsets of $G$ with $C$ a smooth Jordan curve. Take $g\in L^2(G,da)$ Borel, possibly infinite on a null set, $g\ge c>0$, and $m\ge0$ in counting $\ell^2(B)$. Use continuous paths in $X$ of finite physical length in $G$ with cost
$$
 \int_{\gamma^{-1}(G)}g(\gamma)\,ds+\sum_{t:\gamma(t)\in B}m(\gamma(t))
$$
where the sum is over visit times. A jump level is a finite cover of $B$ by disjoint small Jordan disks meeting $B$, bounded by smooth curves in $G$, with closures missing $E,C$. Each permits a jump between any two of its domain points for a fixed positive price. Suppose all finite chains of paths and jumps from $E$ to $C$ using finitely many existing levels cost at least $\beta>0$.

Fix $\rho,\tau>0$, $0<\Delta<\beta$. For all sufficiently small meshes in any fixed compatible metric on $X$, adding one such level with prices
$$
 c(V)=\max\{\rho,\ \sup_{s\in B,\ d_X(s,V)<\tau}m(s)\}
$$
preserves the lower bound $\beta-\Delta$. Mesh is maximum disk diameter. Chain joins at jumps lie in $G$.

## Why it works

**PROVED.** Otherwise take offending chains at meshes tending to zero. Positive fixed minimum prices bound jump counts. Pass to fixed patterns, limiting piece costs and limiting new junctions $p\in B$. Each new price pays at least $m(p)$ in the limit because $\tau$ was fixed. Combine consecutive equal junctions.

To replace a path piece approaching two distinct ends choose disjoint nested smooth collars tending to each, with finite $g$ integral by slicing. Cut at first exits and last entrances. Diagonalize positions and costs of each fragment. Every finite sum of the limiting costs is bounded by the original limiting budget. On each collar the actual nearby hits can be joined at arbitrarily small cost by absolute continuity. Take actual fragments with summable errors and concatenate, adding endpoint times. Tails shrink topologically and $g\ge c$ controls total physical length. When an adjacent old jump disk contains the new junction, truncate the constructed piece inside that disk instead. With a junction in both adjacent old disks use a common domain point.

**CHECKED.** The two fragments at a junction exclude their endpoint tolls. Join at one shared time, with no pause. The new price pays exactly the one required visit, while internal revisits remain charged. Successive equal limiting junctions allow discarding the intervening pieces. Reconnecting old jumps then violates the old price floor.

## Limits

**PROVED.** Use summable losses and choose each mesh only after its $\rho_j,\tau_j$ have been fixed. For a starting floor $1/2$ and total loss $<1/8$, set $u=\min(1,4D)$ for the resulting infimum chain cost $D$ from $E$. Each finite chain involves only finitely many levels. The limiting oscillation of $u$ at $s$ is at most $4m(s)$ because the finite set $\{m\ge m(s)+\delta\}$ is eventually outside the enlarged disk. Segment bounds give $|du|\le4\sqrt2 g$ a.e. The paper smooths with positive averages in shrinking neighborhoods and proves compatibility for restricted paths separately.

**CHECKED.** Free jumps of arbitrarily small diameter everywhere on a segment would traverse it at zero cost by a finite subdivision. A small mesh by itself gives no such preservation theorem. Here the positive floor is fixed during the contradiction. I did not check all tagged concatenation cases.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED, untested.** For path comparisons between boundary laws, try allowing short replacements only after proving a uniform bound on their total price. A continuous family of free replacements chaining two different macroscopic holonomies kills this use of the distance.
