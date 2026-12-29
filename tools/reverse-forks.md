---
name: Bounding shared paths by reversing both branches
does: Bound the total probability of ordered path separations by local flow across cuts, counting each possible fork once.
use_when: A tree argument overcounts shared subcomputations in a directed acyclic graph.
kind: counting
field: Metric geometry and circuit complexity
status: proved
checked: CHECKED by hand the two flow budgets, reversal and fork multiplicity. The geometric estimates and formal archive were not replayed.
source: https://github.com/fabricefoy/math/blob/d65daca5e8b490c75e4e24b9f5977c1b62060774/preprints/reusable-gates/reusable-gates.pdf pp. 7–8, 20–21, 25
found: 2026-12-28
---

## Statement

PROVED (finite counting step, with notation simplified). Start a Markov path at a single source in a finite DAG with a strict topological ordering. Keep parallel edges distinct. Write $w_x$ for the probability of visiting $x$ and $f_e=w_{\rm tail}p_e$ for edge flow. Mark vertices $G$ with $w_v\ge b>0$, $W=\sum_G w_v>0$. Choose a fork $v\in G$ with probability $w_v/W$ and run two independent continuations. For each $k\ge1$ count an event with these constraints:

* The first branch reaches its $k$th subsequent mark $o$. The second crosses the cut just before $o$ along $e$ (tail strictly earlier, head at or later), in a prescribed set $C_o$.
* The two prefixes ending at $o$ and at the tail of $e$ have at most $L$ shared marked vertices, counting $v$. Extra restrictions may be imposed.

Then $\sum_k\Pr(E_k)\le (L/b)\sum_{o\in G}(w_o/W)\sum_{e\in C_o} f_e$.

## Why it works

CHECKED. Drop all continuation tests after fixing both prefixes. Reverse from $o$ and the tail of $e$ independently, using $f_{xy}/w_y$ to go to $x$. These are probability transitions off the source on positive flow. Telescoping changes the joint prefix weight into $w_o f_e/(Ww_v)$ times the two reversed probabilities. On any completed pair of reversed paths the earliest possible fork in forward order sees all other candidates as common marks. There are at most $L$, and each determines $k$. This is why arbitrary reuse costs a contact count instead of the expanded tree size.

PROVED (source of flow control). For binary geodesic joins in a CAT(0) ball of radius $R$, split with weights $1-t,t$ to parents at distance $\ell$. With $\tau=t(1-t)$ one has $\sum w^2\tau\ell\le R$ and $\sum w\tau\ell^2\le R^2$. In topological order the two-copy mean distance increases by at least $2w^2\tau\ell$ from coincident copies, by convexity for the rest. The second inequality telescopes squared radius by strong convexity.

## Limits

ARGUED. A contact bound, a lower bound on marked visits and a separate small cut capacity are essential. Counting both orientations can cost a factor two. This step alone gives no supercubic improvement.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · No direct use. Replica histories can revisit a configuration. A time expansion would still need summable contacts and a cutoff-independent lower mass on marks. Reject if the reciprocal minimum visit mass grows exponentially.
