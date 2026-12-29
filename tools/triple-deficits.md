---
name: Weighted triple capacities and local deficit congruences
does: Exclude near-extremal incidence tables by pinning columns and forcing incompatible row and pair deficits.
use_when: Triple counting leaves only a few column types and little slack to spend on atypical intersections.
kind: counting
field: Extremal combinatorics
status: proved
checked: CHECKED by Codex with a replacement weight table and hand completion below. Lean checked the finite prices and a separate witness, not the whole argument.
source: https://doi.org/10.5281/zenodo.25656866 PDF p. 2 and archive proof/verify_124_exclusion_20261226.md, M1–M2
found: 2026-12-26
---

## Statement

CHECKED. A binary \(11\times23\) matrix in which no three rows share three ones in common has at most 123 ones. The value is attained. The paper reports the same result and credits an earlier determination. Its archive omits the cited four-way weight table and compresses several structural implications. Here is a self-contained upper argument with a different certificate.

The reusable rule for a family of column supports is to give each row triple T residual capacity \(d_T=2-\#\{\text{pinned columns containing }T\}\). With weights \(w_T\ge0\), every remaining column pays the sum over its triples and total payment is ≤ \(\sum w_Td_T\). Assign equal weights to triples of the same intersection type with the pins. Zero-capacity triples are forbidden regardless of weight. For the final family use deficits \(D_S=\sum_{T\supseteq S}d_T\) with **all** columns pinned. Then \(D_{uv}\le D_u\), \(\sum_u D_u=3D_\emptyset\), often much stronger than global counting.

## Why it works

**CHECKED — initial sieve.** Delete excess ones down to 124. For column degree c let \(g(c)=\binom c3-10c+40\). The sum of g is at most \(330-320=10\). The successive differences \(\binom c2-10\) give minima at 5 and 6, with \(g(3)=11,g(8)=16\). Thus only degrees 4 to 7 occur. If a,b count fours and sevens then \(4a+5b\le10\) and the number of sixes is \(9+a-2b\). These give six possibilities.

Pin a seven and let x,y count a remaining column inside and outside it. Use price \(5\binom x3+3x\binom y2\). Capacity 427, minima for degrees 4 through 7 respectively 0,14,32,56. The three possible totals with a seven are at least 434,438,440 in some order. All fail.

**CHECKED — two fours.** There are eleven sixes, ten fives, two fours. Pin a six. Price \(4\binom x3+2x\binom y2+\binom y3\) has capacity 340 and minimum total \(10(23)+10(10)+2(4)=338\). Hence each price is within two of minimum. Possible x for sixes, fives, fours are respectively \(\{3,4\},\{0,3\},\{0,2,3\}\). Write X,Y for numbers of remaining sixes meeting in four and fives meeting in three, W,Z for fours meeting in three and two. The inside triple capacity 20 is full since each missing triple costs four. The unweighted total slack is two, so the 150 triples counted with capacity in the two-inside class have usage at least 148. Therefore
\[
 10+3X+Y+W=20,\qquad 90+3X+6Y+3W+2Z\ge148,\quad W+Z\le2.
\]
These force X=0. All sixes meet pairwise in three. Row counts y of sixes sum to 66 with sum of squares \(66+6\binom{11}2=396\), so all equal six. If f and z count incident fives and fours then \(D_u=90-10y-6f-3z\) is divisible by three yet ≤2. This contradicts \(\sum D_u=6\).

**CHECKED — new intersection certificate.** The remaining types M1 and M2 have (sixes, fives, fours) equal to (9,14,0) and (10,12,1). Two sixes cannot meet in five or six. The remaining columns take at most two rows from their intersection, so their outside triples cost at least \(7\cdot4+14=42\) or \(8\cdot4+12=44\) against capacity at most 40.

Suppose they meet in four. Partition into intersection, two differences, outside, of sizes 4,2,2,3. For a remaining column let i,p,q,r count its entries there. Then \(i\le2\). Write \(C(x)=\binom x2\). Charge
\[
\begin{aligned}
 W={}&11(p+q)C(r)+2(C(p)+C(q))r+14pqr+9(C(p)q+C(q)p)\\
 &+12i C(r)+5i(p+q)r+14i(C(p)+C(q))+2ipq+17C(i)(p+q).
\end{aligned}
\]
Each term counts triples of its indicated type. Capacity is \(2W(4,2,2,3)-W(4,2,0,0)-W(4,0,2,0)=2048\). For \(0\le i,p,q\le2,\ 0\le r\le3\) the degree 6,5,4 prices are at least 152,72,24. Both \(7(152)+14(72)\) and \(8(152)+12(72)+24\) exceed 2048. Hence any two sixes meet in at most three.

**CHECKED — completing both types.** Fix a row u. Complement the sixes missing u within the ten other rows. These four-sets meet pairwise in at most one. Six such sets would have 24 incidences, so at least \(4\binom32+6\binom22=18\) pair intersections against only 15 pairs. If there are five sets, the analogous bound is tight. Each other row belongs to two complements and every pair intersects once. Thus there are at most five missing sixes and, at equality, \(y_{uv}=y_v-3\) for every other v, where subscripts count common columns.

In M2 each \(y_u\ge5\), and their sum 60 forces at least six rows with y=5. Their \(D_u=40-6f_u-3z_u\) lies in [0,6] since \(D_\emptyset=6\). Consequently it equals 4 outside the four-column and 1 inside. Since \(\sum D_u=18\), at least two such rows are inside. For them \(y_{uv}=2\) and \(D_{uv}=18-4(2)-3f_{uv}-2=8-3f_{uv}\) cannot lie in [0,1].

In M1 each y≥4 and the sum 54 forces some \(y_u=4\). Identify the ten other rows with edges of \(K_5\) by their two complement memberships. Each six through u selects five edges meeting each vertex at least twice, because it meets each missing six in at most three rows. Hence it is a five-cycle. The four cycles meet pairwise in at most two edges. Disjoint ones would partition the edges and force a third to meet one in at least three. A single common edge would give four shared edges with the complementary five-cycle, impossible since a spanning path forces its closing edge. Thus intersections are exactly two. The edge multiplicities c satisfy \(\sum c=20,\ \sum\binom c2=12\), so \(\sum(c-2)^2=4\) and zero total deviation forces two ones, six twos and two threes. Adding three missing-six memberships and u itself gives y-distribution \(4^3,5^6,6^2\). The caps \(f\le\lfloor(90-10y)/6\rfloor\) sum to \(3(8)+6(6)+2(5)=70\), so all are tight. Every y=4 row now has deficit 2. Any pair of them has \(D_{uv}=14-3f_{uv}\in[0,2]\), hence 2. Thus all deficit touching one of these three rows lies on their common triple. But pairing a y=4 row with a y=5 row gives \(D_{uv}=10-3f_{uv}\ne0\). Contradiction.

## Limits

The weights specialize to these capacities. The search only proposed numbers. In this batch, work/Triples.lean checks the prices, capacities, and X elimination, and work/Witness.lean checks 123 ones and at most two common columns for every triple by row bit intersections. The combinatorial reductions and input transcription are hand steps. I have not verified the cited earlier SAT proof or replayed the deposit’s Lean project. The full upper bound is not kernel-certified.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no use seen for Wilson pressure. For small Zarankiewicz numbers near a design bound, try a second pinned column and lift the unused triple budget to pair congruences. Kill the approach when the weighted minimum is feasible and local slack exceeds every modular restriction.
