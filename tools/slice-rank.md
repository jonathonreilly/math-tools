---
name: Free cross matrices after fixing a bilinear form
does: Excludes high-rank forms that repeatedly pass a rank-one test even on constrained row tuples.
use_when: The test output depends on the sample, but a resampling step can freeze that output on a dense slice.
kind: rigidity
field: Finite field linear algebra and PCPs
status: proved
checked: Codex checked the two disintegrations, the codimension loss and the rank count
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Perfect-completeness-for-2-to-1-games-September-23-2026/paper.pdf §6.1–6.3, resampling, fixed forms and low-rank agreement
found: 2026-12-26
---

## Statement

**PROVED.** Fix a bilinear form $F$ on a finite binary vector space $H$. For integers $m\ge1$, $r\ge0$, $\ell\ge2m+r$, take a uniform tuple $S\in H^\ell$ subject to a consistent system $AS=U$ of at most $r$ row combinations and at most $r$ constraints $Sq_j=w_j$ with $q_j\in H^*$. Then
\[
 \Pr(\operatorname{rank}[F(S_i,S_j)]_{ij}\le1)
 \le (2^m-1)2^{2r-\operatorname{rank}F}
    +[1+(2^m-1)^2]2^{-m^2}.
\]
**PROVED** application to a table assigning a form or an erasure to each tuple. If all defined forms have rank $>s$ but pass this test on their own tuples, rank-one step agreement cannot reach $\eta$ when the displayed bound at rank $s+1$ is below the inverse density for $\eta$ and $\ell$ meets both row thresholds. Use $r$ from that inverse theorem.

## Why it works

**CHECKED.** Complete the independent row equations to a basis change, which preserves Gram rank. Remaining rows are independent translates of the uniform law on $N=\bigcap\ker q_j$. Restriction of $F$ to $N\times N$ loses at most $2r$ ranks. Among the first $m$ free rows each nonzero combination produces the zero functional on $N$ with probability at most $2^{2r-\operatorname{rank}F}$. Outside their union, pairing with the next $m$ rows gives a uniform $m\times m$ matrix. Only the zero matrix and the $(2^m-1)^2$ nonzero outer products pass. [Table erasure](table-erasure.md) fixes one form on a positive fraction of a slice before this estimate is applied.

For the paper's adaptive test, fix the tapes and erase low full ranks. Given the projected space $H'$, background and nonzero direction $a$, let $S$ be uniform in $(H')^\ell$. The right answer sees only $S\bmod a$ there. If its agreement with the defined left restriction has probability $h$, two independent lifts of that quotient agree with it with probability at least $h^2$. Before looking at success the second lift is $S+a\otimes l$ for independent uniform $l\in H'$. When the **joint** lifted raw blocks meet [the posterior hypotheses](hidden-witness.md), the two full left answers disagree despite restriction agreement with probability at most $2\beta L/(1-\beta)$. Subtract this and the total variation cost of replacing those blocks by the unrestricted law. This yields the step test if, under that law, the left background is independent of $S,a,l$ given the domains and its table has no $a,l$ input.

## Limits

The fixed-form bound can exceed one. Choose $m$ before $s$. Direct application to a form chosen after revealing the tuple fails, since it can vanish on the sample span while having large rank elsewhere.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. Rank loss over a finite field misses the sizes of the surviving eigenvalues.
