---
name: Disjoint first returns from a recurrent square defect
does: Turn a one-sided density inequality into an exact disjoint tiling on its positive set.
use_when: Prefixes act nonsingularly and many return words bring each compact window back inside a larger one.
kind: rigidity
field: Geometric group theory
status: proved
checked: CHECKED by Codex. Telescoping, change of variables and the equality case by hand.
source: https://hexagonmath.org/2612.09672v1 Part on automaticity, final section on strip estimates for paths, first-return argument.
found: 2026-12-28
---

## Statement

PROVED in the disk setting. CHECKED abstract version. Let countably many invertible bimeasurable maps $u$ preserve the measure class of a sigma-finite space. Write $Ph=\sum_u h\circ u^{-1}$. Suppose $0\le f<\infty$ a.e., $Pf\le f$. For each member $K$ of a countable exhaustion there is a window $L$ with $\int_L f^2<\infty$ and a family of distinct **formal words** $w$ in these maps such that $wK\subset L$ and
$\mu(wB)\ge c_w\mu(B)$ for all measurable $B\subset K$, with $\sum_w c_w=\infty$.
Then $Pf=f$ and the sets $u\{f>0\}$ partition $\{f>0\}$ modulo null sets.

## Why it works

CHECKED. Set $D=f^2-P(f^2)$. It dominates the cross terms in $(Pf)^2$, hence is nonnegative. Sum $P^jD$ from zero through $m$ to get $f^2-P^{m+1}(f^2)$. Integrating over $L$ bounds every finite word subsum by $\int_L f^2$, while each term contributes at least $c_w\int_K D$ by layer cake. Thus $D=0$ on every $K$. Equality forces both zero slack and at most one positive summand. In the paper the words are unique concatenations of first returns. An angular derivative lower bound supplies $e^{-a(w)}$ and bounded motion in the second disk supplies $L$.

## Limits

ARGUED. The weights are lower bounds on image measure, not probabilities multiplying $P$. For a stochastic average the cross-term inequality can reverse. Without recurrence, one translation $x\mapsto x+1$ on the line and $f=e^x$ give strict slack. I did not audit the boundary cocycle rigidity theorem.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, failed as a direct transfer. A normalized positive Wilson kernel averages overlapping images. Already two branches of weight one half on the same support violate the intended disjointness conclusion.
