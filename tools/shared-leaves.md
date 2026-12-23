---
name: Counting shared leaves in a pruned tensor product
does: Bound work for arbitrary requested outputs by splitting shared computations into orders and counting each order two ways.
use_when: Most descendants of a sparse query set are shared and neighboring tiles can reuse input transforms.
kind: counting
field: Fine-grained complexity
status: proved
checked: Codex checked the injection per depth, geometric ratio, small-order sum and balancing of exponents by hand.
source: https://arxiv.org/html/2610.06783v1 Theorem 5, §2.4 Lemmas 10–11, §3 Theorems 17, 19 and 22
found: 2026-12-22
---

## Statement

**PROVED.** In the $O(\log N)$-bit word RAM let $D=4^m$ with integer $m\ge1$, $N\ge D^{18}$. For integer $N\times D$ and $D\times N$ matrices with entries bounded by $N^C$ for fixed $C$, any specified $\le N^2/\sqrt D$ positions of their product can be computed deterministically in $O(N^2 D^{-1/18}\log^2 D)$ time.

The reusable count has no RAM hypothesis. In words of length $L\ge m$ over $q$ ordinary letters and a special zero, take output patterns with $m$ wildcards and ordinary letters elsewhere. A leaf matches when all fixed letters agree. For any set $U$ of patterns, the size of the union of matching leaves is at most
\[
 \sum_{d=0}^{m}\min\left\{|U|\binom md q^d,\ \binom L{m-d}q^{L-m+d}\right\}.
\]

## Why it works

**CHECKED.** Order $d$ means $m-d$ zeros. The first count chooses $d$ ordinary letters among the wildcards. The second counts all words with that many zeros. Store only distinct demanded suffixes below each visited prefix. At a fixed depth extend each suffix canonically by filling its wildcards with zeros. This injects the prefix/suffix pairs into visited leaves because a fixed letter cannot be zero.

For the [slice identity](fixed-weight-slice.md) take $q=9$, $L=19m$. The second count starts at $M=\binom Lm9^{L-m}$ and each ratio is $9(m-d+1)/(L-m+d)<1/2$. Above $m/9$ pay at most $2M2^{-m/9}$. Below or at it, use $9^d\le72^{m/9}8^{-d}$, giving at most $|U|72^{m/9}(9/8)^m\le |U|2^{8m/9}$. A sorted-list implementation pays $O(L^2)$ per visited leaf across all depths.

Tile with $\lfloor\sqrt{\binom Lm}\rfloor$ row and column blocks per band, each block of size $3^{18m}$. Assign each block pair to a distinct slice. Encode each band once on its own side. All tiles together cost $O(N^2/M)$ copies of the global count, while the local counts sum over only the requested outputs. Encoding fits since $10^{19}2^{1/9}<4^{18}3^{18}$ and $(19e)3^{18}<4^{18}$ ensures room for the bands.

## Limits

The dependence on $N$ is severe. The bound concerns exact entries of an ordinary product. In §3 the conversion uses common-neighbor counts on a small middle layer. Modulo a chosen prime, count all apparent matches and minimize that count since true matches add the same constant. Scan accepted pieces, charging each failed scan to a different false positive. Balancing a factor $g$ of extra pieces against $1/g$ of scan cost gives $g\asymp D^{1/36}$ and $D\asymp n^{1/18}$, hence the $1/648$ saving before logarithms. **CITED** older reductions in Theorem 21. No end-to-end RAM verification here.

## Tried on

- **Yang–Mills (2026-12-22) — ARGUED, no direct analytic use.** A sparse list of boundary correlations might reuse bulk contractions. Test how many labels the full trace needs. Dense requests eliminate the sparsity gain and computation alone gives no cutoff bound.
