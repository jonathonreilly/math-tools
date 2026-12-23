---
name: One-sided Stein bound with a monotone test
does: Convert a mean and the expected number of adjacent simultaneous events into a certified upper tail without paying for independent pairs.
use_when: Rare events share a few inputs, and a full Poisson approximation or a second factorial moment is too costly.
kind: concentration
field: Probability and coding theory
status: proved
checked: CHECKED by Codex by a direct neighborhood decomposition and a conditional-mean variant, with finite counting and constants in Lean. The application’s numerical tables were not checked.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000021-shannonkem-from-random-codes/tex/failures.tex#L176-L185 One block, dependency graph lemma | https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000021-shannonkem-from-random-codes/tex/failures.tex#L194-L208 conditioned application
found: 2026-12-22
---

## Statement

**PROVED.** Let \(I_i\) be finitely many indicator variables indexed by a simple graph. Each must be independent of the **joint** family of nonneighbors other than itself. Put \(H=\sum I_i\), \(\Delta=\sum_i\sum_{j\sim i} E[I_i I_j]\) (ordered pairs), \(EH\le m<r\) with \(r\ge1\) integral and \(m\ge0\). Choose \(\gamma>0\) and \(0\le\phi(1)\le\cdots\le\phi(r)\) with
\[
 m\phi(1)\le\gamma,\quad
 m\phi(x+1)\le\gamma+x\phi(x),\quad
 \phi(x+1)-\phi(x)\le1\quad(1\le x<r).
\]
Then
\[
 P(H\ge r)\le\frac{\gamma+\Delta}{\gamma+(r-m)\phi(r)}.
\]
There is no bound of one on \(\phi(1)\). For fixed \(m>0,\gamma\), start at \(\gamma/m\) and take the smaller of the two allowed upper endpoints at each step. Check monotonicity.

## Why it works

Set \(\phi(0)=0\), extend constantly above \(r\). For event \(i\), let \(N_i\) count occurring neighbors and \(F_i=H-I_i-N_i\). On \(I_i=1\), \(\phi(H)\le\phi(F_i+1)+N_i\). Independence and monotonicity give
\(E[H\phi(H)]\le mE[\phi(H+1)]+\Delta\).
The nonnegative function \(\gamma+x\phi(x)-m\phi(x+1)\) dominates the denominator on the tail. Take expectations. In the paper the graph is obtained **after conditioning**. The bound is affine in \(\Delta\) when all test parameters stay fixed.

**CHECKED extension.** Drop independence. Choose \(\mathcal F_i\) making \(F_i\) measurable and set \(M=\sum_i E[I_i\mid\mathcal F_i]\). Replace independence by conditioning in each term and then use \(\phi(F_i+1)\le\phi(H+1)\). The same numerator works if \(M\le m\) almost surely. In general add \(\phi(r)E[(M-m)_+]\) to it. This also works with different conditioning fields for different vertices.

## Limits

The paid pairs remain. Pairwise independence from each nonneighbor is insufficient. With \(m=1/2,\ r=3,\ \gamma=1/6,\ \phi=(1/3,1,2)\), the bound is \((1+6\Delta)/31\). For identical indicators the graph must account for the shared cause. One must also pay for random environments in which a conditional bound fails.

## Tried on

- **Yang–Mills (2026-12-22) · CHECKED for extreme Wilson links, ARGUED for blocks.** For localized bad blocks let the graph join touching neighborhoods. Use a conditional probability given the complement of each resampling region, taking care that every nonneighbor event is measurable there. Test the sum \(M\), its excess and \(\Delta\) at fixed physical volume before estimating a tail. The [link calculation](../coverage/anthropic.md) bounds the probability of six marks by \(1/65536\). The [half-slab calculation](slab-purity.md) bounds the chance of five by \(1/131072\) even at fixed ends. A small tail for a few marked events is not a trace estimate.
- **Critical percolation in three dimensions · ARGUED.** Count separated bad annuli. If conditioning forces many adjacent failures, the ordered-pair term alone will kill the estimate.
