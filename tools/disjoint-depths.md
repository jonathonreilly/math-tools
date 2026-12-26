---
name: Disjoint windows at translated target depths
does: Bound the number of separated bands of persistent gain with no bound on their upper endpoints.
use_when: One has a bounded decreasing budget at each observation depth but useful scales can be arbitrarily far apart.
kind: multiscale
field: Fractal geometry
status: proved
checked: Author of this entry checked the abstract counting argument, ceiling loss and Jensen direction by hand.
source: §5 conditional gain https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-entropy-rate-dimension-formula-for-self-similar-measures-on-the-line-September-24-2026/build/sections/windows.tex#L49-L127 | §5 disjoint windows https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-entropy-rate-dimension-formula-for-self-similar-measures-on-the-line-September-24-2026/build/sections/windows.tex#L129-L213 | §5 depth sum https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-entropy-rate-dimension-formula-for-self-similar-measures-on-the-line-September-24-2026/build/sections/windows.tex#L241-L285 | §2 nonsaturation and pair gain https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-entropy-rate-dimension-formula-for-self-similar-measures-on-the-line-September-24-2026/build/sections/entropy.tex#L146-L296
found: 2026-12-22
---

## Statement

**PROVED in the manuscript setting. CHECKED by abstraction.** On a probability space let \(\sigma_j\) be nondecreasing, \(0\le\sigma_j\le Dj\), \(D>0\), \(j\ge0\) integral. For each positive integer \(L\), let \(0\le g_{j,L}\le B\) decrease weakly in \(j\). Fix \(A'\ge0,\ c>0\). For lengths \(n_i\ge1\) and finite integer bands \([a_i,b_i]\subset\mathbb N_{>0}\), suppose
\[
 a_i-A'n_i-1>\max_{h<i} b_h
\]
for \(i>1\). Retain \([j,j+n_i)\) at \(L\) if \(\sigma_{j+n_i}-\sigma_j\le A'n_i\) and \(L-\lceil\sigma_j\rceil\in[a_i,b_i]\). For every \(j\ge0\) a multiple of \(n_i\), suppose
\[
 \sum_{L\ge1}\mathbb E[1_{\rm retained}(g_{j,L}-g_{j+n_i,L})]\ge c n_i .
\]
Then the number of bands is at most \(2DB/c\). All random variables are measurable. No independence between windows is required.

## Why it works

**CHECKED.** Work with any finite subcollection. Choose even \(T>2\max b_i\) and restrict \(j\le T/(2D)\). This retains the entire sum for each start since \(\lceil\sigma_j\rceil\le T/2\). At fixed \(L\) the adjusted depth \(x_j=L-\lceil\sigma_j\rceil\) decreases. At the end of a retained window, \(x_{j+n_i}\ge a_i-A'n_i-1\), still strictly above every earlier band. Thus its interval precedes all windows in earlier bands. Starts within a band are spaced by its length. Telescoping costs at most \(B\) per target. Each band has at least \(T/(2Dn_i)\) starts, hence costs at least \(cT/(2D)\) across targets. Divide by \(T\).

**PROVED.** In the paper \(\sigma\) is accumulated log contraction. \(g\) is the difference of two translation-averaged grid entropies of a scaled suffix at widths \(r/M,Mr\), \(r=2^{-L}\), integer \(M>4\), so \(B=2\log_2 M\). A fair pair at scaled distance \(r\le v<4r\) gains at least the one-bit deficit at \(v\) minus \(5/M\). Average the unobserved future before using the unconditional deficit. Convexity of the deficit gives a lower bound, since the prefix fixes \(v\). The [pair estimate](hidden-pair-capacity.md) produces the bands. Their left endpoints grow faster than \(A'n_i\), so choose the next length only after seeing previous right endpoints.

## Limits

**ARGUED.** Boundedness must hold for the same budget across all starts at a fixed target. Taking a new supremum per window invalidates summation. An averaged obstruction gives no prescribed rate or prescribed passing depth.

## Tried on

- ARGUED · Yang–Mills (2026-12-22) — Open. Test whether failure of the pressure bound forces repeated drops of a single bounded function of the normalized transfer spectrum at translated physical times. First try a fixed positive excited weight at arbitrarily small energy. Its heat trace can stay high throughout a window while the drop tends to zero. A lower bound on drops needs additional dynamics. See the diagnostic in [coverage](../coverage/openai.md).
