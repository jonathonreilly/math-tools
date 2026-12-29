---
name: Extracting a matrix trace through three marked edges
does: Isolate the matrix multiplication tensor in multidegree one in each of three variable families.
use_when: A proposed reduction loses the target through a character zero or through extra undirected tours.
kind: algebraic
field: Algebraic complexity
status: proved
checked: CHECKED by Codex by matching the deleted base edges and checking elimination of the double transposition.
source: https://doi.org/10.5281/zenodo.25652520 §3 Theorem 1 and Corollary 1.1, §4.1 Lemma 2.1, pp. 4–6
found: 2026-12-26
---

## Statement

**PROVED.** Let $A,B,C$ be disjoint variable matrices of sizes $a\times b,b\times c,c\times a$, $a,b,c\ge1$. Use blocks $I,J,K$ of these sizes in order. The component with one variable of each type is $\operatorname{tr}(ABC)$ for each construction below, over any field.

* Put ones on the diagonal and $A,B,C$ in the cyclic off-diagonal blocks for determinant or permanent. For hafnian use a bipartite symmetric matrix with this block matrix from left to right and no within-part edges.
* For the single directed tour polynomial start with a unit cycle through all indices in order. Replace each possible variable arc $i\to j$ of the block matrix by an arc $i\to\operatorname{succ}(j)$ of the same weight. For undirected tours counted once, insert two extra vertices after each original anchor on the base cycle and use the same successor rule. All unspecified weights vanish.

For the character-weighted permanent the first construction multiplies the trace by $\chi(3)$. Add two identity-return blocks of size $a$ after $C$ in the cyclic pattern (retain all diagonal identities) to get $\chi(5)$, or append a forced disjoint 3-cycle to the original to get $\chi(3,3)$. Pad by forced fixed points to a common order $n\ge\max(9,3a+b+c,a+b+c+3)$. Some multiplier is nonzero for every ordinary irreducible character in characteristic zero.

## Why it works

**CHECKED.** Only three base exits can move. Matching their missing heads forces the matrix indices to join, yielding one 3-cycle or one reconnection of the three tour paths. In the undirected construction the second spacer has degree two, forcing both adjacent edges. For central class sums $C_\mu$, eliminating $C_{2,2}$ from the transposition and 3-cycle squares gives
$C_3^2-(3n-20)C_3-5C_5-2C_{3,3}=\frac23\binom n2(n-8)I+4C_2^2$.
The right side acts strictly positively for $n\ge9$, since the transposition scalar is real. The paper credits the nonvanishing result to Lee.

## Limits

Positive characteristic can kill a multiplier. Multidegree extraction is a separate operation. The resulting communication lower bounds depend on additional unreviewed inputs. I did not check those or the order-eight enumeration.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Untested. A source derivative with three noncommuting insertions can isolate a cyclic contraction, but the independent variables and forced returns must survive Haar averaging. Kill if the same order contains disconnected terms of uncontrolled size.
