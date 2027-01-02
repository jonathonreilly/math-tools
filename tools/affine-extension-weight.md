---
name: Rounded extension weights in binary affine covers
does: Use a common affine labeling of a link to exclude near-minimal degrees by an integer demand bound.
use_when: Many rows lie in hyperplanes and the remaining rows must cover independent extensions.
kind: counting
field: Finite geometry and covering designs
status: proved
checked: CHECKED the demands, Parseval split identity and budget arithmetic by hand. The 17-row classification and full assembly were not independently checked.
source: https://hexagonmath.org/2612.09684v1 §§2–5, especially Excluding 65 blocks and The row weights
found: 2026-12-29
---

## Statement

PROVED. In a hypothetical multiset of 65 nine-sets covering all five-sets on 17 points, fix a point with degree $d$ and label the rest by $\mathbb F_2^4$. If $h$ of the $d$ rows through it become affine hyperplanes after deletion, then
$$144(d-h)+292(65-d)\ge10080.$$
The paper proves that for $d=30,31,32,33,34$ one can achieve respectively $h\ge30,30,29,29,27$, forcing degree 30 or at least 35. Ultimately $C(17,9,5)\ge66$.

## Why it works

Each of $16\cdot15\cdot14\cdot12/24=1680$ affine independent four-sets needs eight extensions outside its span. Charge a row containing it $\lceil 2j/3\rceil$ if it provides $j$ extensions. This demands at least six per four-set. Hyperplanes contribute zero.

For each of 15 parallel splits of a row of size $k$ into $s,k-s$, count independent fours on each side times the weight of the other side. For $s=4,5,6,7,8$ the caps are $1,4,12,28,56$ by deleting points from affine three-space. CHECKED. Orthogonality of the 16 binary characters gives $\sum(2s-k)^2=k(16-k)$ after removing the trivial character. The paper tightens the resulting caps by subtracting missing independent fours on size-four sides. For eight points repeated pair differences force at least five planes, six if every split is even since planes then come in complementary pairs. For nine points a seven-point side forces exactly ten planes. This gives 144 and 292.

PROVED. Doubled Fano links agreeing on five rows agree on all seven. The paper aligns near-projective links using this and parity of selectors. The four intermediate budgets are 10072, 10068, 9920, 10060. At least two degree-30 points remain by total incidence 585. Their common system leaves 1848 affine bases for 20 rows, each covering at most 81 by pair collisions.

## Limits

The inequality holds for any labeling. The lower bounds for $h$ require the classification. Replacing integer charges by proportional weights loses the rounding gain.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. No use apparent for the continuous gauge integral.
- Covering numbers (2026-12-29) · Test equality at 66 by applying the same budget at each low-degree point and checking compatibility of the induced geometries. No upper bound or equality claim here.
