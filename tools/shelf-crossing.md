---
name: Shelf packing with a single crossing loss
does: Certifies packing a decreasing square tail into ordered rectangles from its largest side and area.
use_when: A greedy shelf proof loses too much by charging the same worst-case waste at every row.
kind: bound
field: Geometric packing
status: proved
checked: Codex checked the row accounting, unique loss and backward induction
source: https://hexagonmath.org/2612.08082v1 §2, one shelf and rectangle lemmas and several-rectangles theorem
found: 2026-12-26
---

## Statement

**PROVED.** Take finitely or countably many positive square sides in decreasing (weak) order with maximum $y$ and finite total area $V$. For ordered rectangles of widths $a_j$, heights $b_j>0$, choose integers $n_j\ge1$ with $n_j y\le a_j$. Put
$$D_j=\frac{n_j a_j}{n_j+1},\quad S_j=\sum_{l>j}D_l,\qquad E_j=\frac{(a_j+y-b_j-S_j)_+^2}{4(n_j+1)}.$$
If $V<y^2+\sum_j[D_j(b_j-y)-E_j]$, greedy shelf packing succeeds. Fill left to right, opening a shelf of the incoming side when width runs out. Retry that square in the next rectangle if height runs out. Skip rectangles too short to start.

## Why it works

**CHECKED.** For a shelf starting at $h$ and closed by $h'$, at least $n$ squares fit. Their area $F$ obeys $F-h^2+h'^2\ge h'\max(nh',a-h)$ by counting squares and using width times $h'$ for all but the first. Subtract $Dh'$ with $H=a/(n+1), D=nH$. Only $h>H>h'$ can lose. If this occurs after shelf one, the preceding surplus $nh(h-H)$ covers the loss $\le h'(h-H)$.

At the first shelf write $u=H-h'$. Its loss is at most $nuh'$. Every later shelf has surplus at least $u$ times the following side. If the first side is $x$ and the rejected side $z$, the total heights including $z$ exceed $b$. Adding $S(x-z)$ leaves surplus at least $u[(n+1)u-(a+x-b-S)]\ge-E$. Thus packed area plus $z^2+S(x-z)$ is at least $x^2+D(b-x)-E$. Induct backwards, charging $z$ as the next first side. A skipped rectangle adds a negative $D(b-x)$.

## Limits

**CHECKED.** Strict inequality is required by the argument. The penalty can make this worse than the classical one-rectangle bound. The separate search over initial layouts and the large certificate for the numerical area claim were not replayed.

## Tried on

- **Yang–Mills (2026-12-26), no direct use seen.** First establish an ordered scale statistic crossing one fixed threshold at most once. The box defect is not supplied with that monotonicity.
- **Moser’s square packing problem (2026-12-26), open optimization.** Reorder leftover rectangles to enlarge early $S_j$. Discard an ordering if the resulting area threshold still misses the residual area.
