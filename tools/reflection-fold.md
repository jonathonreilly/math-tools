---
name: Folding a killed walk in a reflection basis
does: Turns an orientation comparison into a sum of nonnegative contributions with a strict witness at one cut.
use_when: Excursions with opposite orientations are conjugate by an involution and have ordered transfer minors.
kind: comparison
field: Probability and combinatorics
status: proved
checked: Codex derived the swap sign, the reflection inequalities and the strict witness
source: https://hexagonmath.org/2612.08089v1 §§1–3, fold theorem, ratio and reflection lemmas. Counterexample in §4
found: 2026-12-26
---

## Statement

**PROVED.** Take a sign word of length $n\ge1$, partial sums $P_i$ from $P_0=0$, and an integer $\min P<b<\max P$. Replace the sums by $|P_i-b|-|b|$ and use their increments as the new word. For every integer $m\ge2$ and $a,c>0$ this strictly increases
$$\sum_{I\subseteq[n]} a^{n-|I|}c^{|I|}(m-D_I)_+,$$
where $D_I$ is the range including zero after retaining just $I$. Thus for independent retention with common $0<r<1$, taking $(a,c)=(1-r,r)$ and $m=n+1$ proves that precisely the alternating words minimize the expected range.

## Why it works

**CHECKED.** Put $S_{i,i+1}=1$ on the strip, other entries zero, $A=aI+cS$, $B=A^t$. Sandwich the word product between all-ones vectors to count admissible starts. All ordered minors of size two are nonnegative by Cauchy–Binet. Swapping $BA$ to $AB$ changes a product by $c^2 C(e_1e_1^t-e_me_m^t)E$ for prefix $C$, suffix $E$. Dividing by the old positive entries gives a decreasing ratio in each index, since the first column of $C$ divided by any nonnegative column mixture decreases and the last increases. Use rows of $E$ for the second index.

For a nonnegative excursion ending at zero, move the pluses of its negation left to obtain the excursion. The ratios telescope on the common displacement band. For a reflected rectangle $\left(\begin{smallmatrix}x&y\\z&t\end{smallmatrix}\right)$ with upper and left indices in the first half, $xt\ge yz$ and $x/t\ge\max(y/z,z/y)$ give $x+t\ge y+z$ and $x-t\ge|y-z|$ by comparing geometric means and half log ratios. Off-band zeros occur in reflected pairs. Hence the matrix in the even/odd pair basis is nonnegative. End pieces use row sums, allowing a last minus to become plus. The first-letter swap gives strict endpoint bias and positive principal minors give strict even–odd entries at the outer pair.

Cut at all visits to $b$, reversing and negating the initial segment. Reversal of orientation conjugates by site reflection, diagonal with signs in this basis. The gain equals twice the folded weight of paths acquiring a minus. Use just one odd outer index between adjacent opposite pieces, all other indices even outer. This has strictly positive weight.

## Limits

**CHECKED.** At fixed three survivors on two sites, folding $++-++$ at one changes the alternating triples from four to three. Mixing over masks matters. I did not replay the authors' Lean project. Positivity of an operator as a quadratic form alone does not give the entry signs.

## Tried on

- **Yang–Mills (2026-12-26), open diagnostic.** Diagonalize replica interchange at a transfer cut and charge the odd contribution. First test whether local singlet changes of pairing admit simultaneous nonnegative entries by sign choices. A negative product around a two-by-two rectangle survives every such choice. A surviving representation would still need a small odd weight uniformly in the mesh.
