---
name: Recovering letter matches from a binary alignment
does: Produces logarithmic-width binary substitutions with a constant relative loss of subsequence deficit at all equal lengths.
use_when: A nearly full bit matching may slip across block boundaries and align repeated labels to themselves.
kind: construction
field: Insertion and deletion codes
status: proved
checked: Codex checked the equality graph rank, strict majority and common-offset duplicate charge
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Finite-Circle-Obstructions-Binary-Codes-and-Histogram-Embeddings-for-Edit-Distance-September-27-2026/paper.pdf §4, Two logarithmic-width binary substitutions and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Tree-Constructions-for-the-l1-Distortion-of-Binary-Edit-Distance-September-27-2026/paper.pdf Appendix A, fixed-length conversion
found: 2026-12-26
---

## Statement

**PROVED.** Write $r_L(x,y)=L-\operatorname{LCS}(x,y)$ for length-$L$ words. For every alphabet of size $A\ge2$ there exists a fixed binary block substitution of width $w=O(\log(2A))$ whose concatenation $c$ satisfies, for every $L\ge0$,
\[
 (\epsilon/2)w r_L(x,y)\le r_{wL}(c(x),c(y))\le w r_L(x,y).
\]
Here choose any fixed $0<\epsilon<1/10$ with $2H_2(\epsilon)<1/8$ (binary entropy in bits), then $w$ large enough that $A^2w^4 2^{(2H_2(\epsilon)-1/8)w}<1$. Ordinary unit-cost edit distance expands by at most $w$ for all input lengths and by at least $\epsilon w/4$ for equal lengths.

## Why it works

Pick independent fair bits. Require every increasing matching of at least $w/4$ pairs between blocks with at most $\epsilon w$ omissions in each spanned interval to have equal labels and one equal relative index. Count the four endpoints and two omission sets. For different labels $q$ equalities cost $2^{-q}$. For a self-match without an anchor the loopless equality graph has degree at most two. **CHECKED** each component with $v\ge2$ vertices and $e$ edges imposes $v-1\ge e/2$ independent constraints. A union bound gives the displayed condition.

For deficit $E$ in an encoded matching, sum unmatched counts in each source block and in its target span. The spans are disjoint, so at most $2E/(\epsilon w)$ blocks exceed either threshold. Each good block meets at most three target blocks, one with at least $w/4$ pairs. Monotonicity retains the omission bounds on this submatching. The anchor confines relative displacement to $2b$ with $b=\lfloor\epsilon w\rfloor$. Thus at least $w-5b>w/2$ matches land in that target block, preventing duplicates. The good blocks yield an increasing equal-letter matching.

## Limits

**PROVED** alternative when only different labels are separated. Suppose $w$ is large, $u=\lfloor w/8\rfloor$, all length-$u$ segments of distinct labels have LCS at most $(1-\delta)u$, and $2\eta w<\delta u$ with $\eta>0$. Then the lower factor $\epsilon/2$ can be replaced by $(4/\eta+32)^{-1}$. Use threshold $\eta$ and a single uniform middle-third offset in every source block. A good matched offset forces equal labels by extending $u$ positions including it on a side fitting both blocks, losing at most $2\eta w$ positions. Skips cost at most $(2/\eta+4)E/w$ in expectation. Charge duplicates across skipped blocks to those skips. For adjacent blocks with $d$ combined source omissions a duplicate requires the first partner within the first $d$ places of one of at most three blocks. Summing gives at most $24E/w$ more expected deletions. The code is existential. The companion's width-$M^2$ edge-coloring method instead permits a length-dependent additive loss, absorbed only at that prescribed length.

**PROVED, fixed-length method in the tree companion Appendix A.** For $M$ sufficiently large, $A\le M$, $P=M^2$, choose independent fair blocks of width $P$. Require all equal-length segment pairs of distinct labels of length $a\ge a_0=\lceil40\log_2(MP)\rceil$ to have LCS at most $.99a$. The failure probability is at most $A^2P^3 2^{-a_0/2}$ by counting pairs of position sets. For words of length $M$ with encoded deficit $\delta$, there are at most $2M-1$ visited block pairs. In an unequal-label pair with $a$ matches, trim the two minimal matched spans down to length $a$. The removed positions cost at most the total $g$ of unmatched positions inside the spans. Thus $a\le100g$ when $a\ge a_0$. The spans on each side are disjoint, so unequal labels carry at most $200\delta+2Ma_0$ matches.

**CHECKED.** View every equal-label bit match as an edge between the two original block positions. This bipartite multigraph has degree at most $P$. Complete to regular degree $P$ and peel perfect matchings by **CITED** Hall. After deleting filler edges each color is a common subsequence, because the block indices never decrease and no endpoint repeats. Thus $P r_M\le201\delta+2Ma_0$, giving $\delta\ge P r_M/402$ when $2Ma_0\le P/2$, by integrality of a nonzero deficit. The edit-distance lower factor is $P/804$.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No use seen. Alignment rigidity is specific to ordered positions and discrete letters.
- Binary insertion/deletion coding (2026-12-26) — ARGUED, open as a design test. A constructive inner code can be checked for the local anchor property without quantifying over all concatenation lengths.
