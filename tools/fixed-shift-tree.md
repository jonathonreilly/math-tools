---
name: Separation for one fixed shift by random prime groups
does: Constructs a tree separating a chosen translation at every base phase despite adaptive row offsets.
use_when: A continuum of inputs shares one difference and each internal comparison has finitely many possible offsets.
kind: construction
field: Probabilistic combinatorics
status: proved
checked: Codex checked the quantifier order, uniqueness radius and concentration exponent
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Tree-Constructions-for-the-l1-Distortion-of-Binary-Edit-Distance-September-27-2026/paper.pdf §4, Conditional separation and Goodness of a fixed shift
found: 2026-12-26
---

## Statement

**PROVED.** For any sufficiently large integer $k$ put $g=16k,m=16k^3,R=k^{8k},T=k^{52k}$. On a full $m$-ary depth-$k$ tree, at each internal node independently sample $g$ distinct ordered primes $r_j$ uniformly without replacement from $[k^2,k^3]$. Put $P=\prod r_j$. Partition children into $g$ groups of $k^2$ and give each child $i$ in group $j$ increment $d_i=1/P+z_i/r_j$ with independent uniform residues $z_i\bmod r_j$. Leaf $u$ encodes phase $w_u\in\mathbb R/\mathbb Z$ as $(u,\lfloor R\{w_u\}\rfloor)$. Each internal word concatenates $T$ rows $a=0,\ldots,T-1$, each listing the child words in order, adding $a d_i$ to all phases in that child. For any **fixed** circle shift $t$ at distance at least $1/R$ from zero, with probability at least $9/10$ the words for $w$ and $w+t\mathbf1$ lose at least fraction $128^{-k}$ of their length in every common subsequence, simultaneously for all $w$.

## Why it works

Call an eligible leaf difference good. At a parent require for every residue $a\bmod P$ at least $m/64$ good child differences $t+a d_i$. A split row consumes a gap of at least $m-1$ child lengths in the other word. Thus the nonsplit losses yield at least half their fraction globally, giving the factor $1/128$ per level.

For at most $k$ primes not dividing $a$, the reduced denominator of $a/P$ is at most $k^{3k}$. **CHECKED** distinct such rationals are separated by $k^{-6k}>2/R$, so before sampling there is at most one potential nonzero cancellation near $-t$. A fixed prime factor of its denominator must be selected, of probability at most $g/\#\{\text{pool primes}\}$. Outside this event use children in inactive groups. If more than $k$ primes are active, use those groups instead. Their random grid translates miss eligibility with probability at most $2/R+1/r_j$. For each residue there are $m/16$ independent trials succeeding with probability at least $4/5$ by induction. **CITED** Hoeffding gives failure at most $\exp(-121m/3200)$, summable over at most $k^{48k}$ residues. The prime pool exceeds $100g$ for large $k$.

## Limits

The argument fixes the shift before sampling each independent subtree. It provides no simultaneous probability estimate for all eligible shifts. The leaf tag and quantization matter. The small rotations used separately to bound image distance are cheap only on average over base phases.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No use seen. A high-probability choice of independent subtrees lacks the dependence between shared gauge boundaries.
