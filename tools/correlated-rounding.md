---
name: Balanced rounding with a correlated parent total
does: Round changing child means to an imposed random integer sum with sharp expected movement coefficients.
use_when: A parent was already rounded and its outcome may depend on the old children.
kind: construction
field: Online algorithms
status: proved
checked: CHECKED by Codex by a joint penalty argument and two sharpness examples, with partial Lean checks
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Squared-logarithmic-randomized-k-server-on-arbitrary-metrics-September-24-2026/Squared-logarithmic-randomized-k-server-on-arbitrary-metrics-September-24-2026.pdf §9, balanced rounding with a prescribed random total and the joint process
found: 2026-12-22
---

## Statement

PROVED · Write $B(t)=\{\lfloor t\rfloor,\lceil t\rceil\}$. Take $a,b\in[0,\infty)^d,\ X_i\in B(a_i),\ \mathbb EX=a$, and $N\in B(\sum b_i),\ \mathbb EN=\sum b_i$, with arbitrary joint law. There is a randomized kernel of $(X,N)$ producing $X'_i\in B(b_i)$ with $\sum X'_i=N$ in every outcome and $\mathbb EX'=b$. Put $T=\|a-b\|_1,\ I=\mathbb E|N-\sum X_i|$. The paper proves $\mathbb E\|X'-X\|_1\le32T+11I$.

**CHECKED by hand · refinement.** Under the same hypotheses one can attain
$$
 \mathbb E\|X'-X\|_1\le 2T+I .
$$
Both coefficients are sharp separately. The refinement below is my argument.

## Why it works

CHECKED · Allow intermediate kernels $Y$ with the correct coordinate intervals and **arbitrary** sums. Minimize $C+J+2D$, breaking ties by $J$ then $D$, where
$$
 C=\mathbb E\|Y-X\|_1,\quad J=\mathbb E|\textstyle\sum Y_i-N|,\quad D=\|\mathbb EY-b\|_1 .
$$
These continuous objectives on a finite product of simplices attain their successive minima. Clip $X$ into the new intervals for a competitor. If clipping acts in coordinate $i$, it moves in one direction and its mean stops between $a_i,b_i$, by adjacency of the old rounding levels. Hence for clipping cost $A$, $D=T-A,\ J\le I+A$, giving $C+J+2D\le I+2T$.

Subtract the target floors. Each atom of the joint law of state and output selects a subset of the nonintegral coordinates. Its required size is $s$ or $s+1$ for a common $s$. Make each edit on equal sufficiently small joint mass $\delta>0$, staying within the original states and avoiding any overshoot of the selected marginal discrepancies.

1. A subset above its required size has at least $s+1$ members. A subset below has at most $s$. If both exist, transfer a member of the first absent from the second. Cost rises by at most $2\delta$, $J$ falls by $2\delta$ and $D$ is unchanged. This contradicts the tie rule.
2. Suppose only shortfalls remain. Some coordinate $j$ has a marginal deficit since the target total has mean $\mathbb EN$. Add $j$ to a short subset missing it if possible. Otherwise take a short $A$ containing $j$ and a supported $B$ missing it. The latter must be at its required size, so $|B|\ge s\ge|A|$ and some $h\in B\setminus A$ exists. Add $h$ to $A$ and replace $h$ by $j$ in $B$. Cost rises by at most $3\delta$ and both $J,D$ fall by $\delta$. This contradicts the tie rule. Complement subsets and target fractions to handle only excesses. Thus $J=0$.
3. If $D>0$, choose excess $i$ and deficit $j$. Replace $i$ by $j$ in a supported subset if possible. Otherwise one supported $A$ contains both and another $B$ contains neither. Their sizes differ by at most one, hence some $h\in B\setminus A$ exists. Do $i\to h$ in $A$ and $h\to j$ in $B$. Cost rises by at most $4\delta$, $J$ stays zero and $D$ falls by $2\delta$, again impossible.

Thus the minimizer supplies the kernel. On null states any subset of the required size suffices. The paper performs the last repair after forcing all totals. Allowing intermediate total errors is what saves the additional cost.

## Limits

CHECKED · For $N=2$, take $X$ uniform on the indicators of $\{1,2\}$ and $\{3,4\}$. Move marginal mass $u\in(0,1/2)$ from coordinate 1 to 2. Losing 1 needs a change on mass at least $u$ of the first atom, gaining 2 on at least $u$ of the second. Each costs at least two, forcing $4u=2T$ with $I=0$. For $X=(0,0),(1,1)$ equiprobable, $N=1,\ b=a$, every output costs at least $1=I$. Requiring the means separately conditional on $N$ would force $N$ constant.

CHECKED · In §9's finite rooted tree let $q_v,n_v$ be fractional and rounded subtree counts, fixed at the root. A vertex's own parked mass is $q_v-\sum_{i\text{ child}} q_i$. Let $V,R$ sum expected absolute changes of $q_v,n_v$ respectively over nonroot vertices and times, weighted by entering edge length. Lengths decrease by factor $\tau>1$ per level. The paper uses independent rounding randomness unseen by the fractional process. Apply the kernel top down conditional on the fractional history, including the local park among the children. Its change costs at most the parent change plus the sum of child changes in fractional units. Dropping rounded parking costs gives $R\le(4+2/\tau)V+R/\tau$, hence $R\le(4\tau+2)V/(\tau-1)$, in particular $30V/7$ for $\tau\ge22$. This covers the rounding step only. I did not recheck the entire online algorithm or the metric realization. [Lean](../work/openai/b14/LocalChecks.lean) covers numerical exchange conditions. Kernel existence is a hand proof.

CHECKED · An independent [enumeration](../work/openai/b14/rounding_enumeration.py) minimized Hamming cost over all binary output matrices for four coordinates on two or three equiprobable atoms. It tested all binary input rows, adjacent prescribed totals up to permutation of the atoms, and target means in the unit cube on the corresponding denominator grid. All 1,069,312 cases met the bound. This finite test does not prove the general claim.

## Tried on

- Yang–Mills (2026-12-22), ARGUED · No direct use. Integer fluxes can have parity and fusion constraints. Test a two-channel even-parity vertex before using single-unit swaps. A one-leg change can leave the allowed set.
- Randomized k-server conjecture, ARGUED · This removes the large parent multiplier from the rounding stage. Check the separate cost of the fractional allocation before expecting a change of competitive order.
