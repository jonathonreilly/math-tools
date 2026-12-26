---
name: Conflict pruning by a commuting square
does: Delete conflicting pairs at a cost bounded by opposite corners and points uncovered after deletion.
use_when: A product relation allows two orders of expansion and new holes can be credited in the objective.
kind: local-to-global
field: Extremal directed graph theory
status: proved
checked: CHECKED by Codex for the support perturbation, lifted kernel independence and potential accounting.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-proof-of-Seymours-second-neighborhood-conjecture-September-23-2026/paper.pdf §3 pruning lemma and §4 extremal argument
found: 2026-12-26
---

## Statement

**PROVED.** Let \(\to\) be any relation on finite \(X\) and take separate families \(R,C\subseteq X^2\). The left member \((p,j)\) covers all \((i,j)\) with \(p\to i\). The right member \((i,s)\) covers all \((i,j)\) with \(s\to j\). A conflict means common coverage. Over conflicts collect shared corners \((i,j)\) in \(Z\) and opposite corners \((p,s)\) in \(H\). There are subfamilies \(R',C'\) without conflicts, preserving every originally conflict-free member, with
\[
 |R\setminus R'|+|C\setminus C'|\le |H|+
 |\{z\in Z:\text{no survivor covers }z\}|.
\]

## Why it works

Build a bipartite graph with sides \(R\sqcup Z_L,C\sqcup Z_R\), conflict edges and edges from each original member to opposite copies of points it covers. Minimize the number \(k\) of original-original edges within maximum matchings. The two coverage matchings of sizes \(\ell,t\) are separately maximum, since augmenting one would increase size or displace an original edge.

Use generic real arrow weights \(a_{pi},b_{sj}\) for first-coordinate forward and second-coordinate backward moves respectively. Write the resulting maps on coordinate spaces as
\(R\xrightarrow{L}Z\xrightarrow{N}C\) and \(R\xrightarrow{B}H\xrightarrow{A}C\). Then \(NL=AB\) entrywise. Matching minors give ranks \(\ell,t\) for \(L,N\) since variables within each fixed-coordinate block are distinct. Require simultaneously every submatrix of \(b\) to have maximum support rank, possible by multiplying nonzero minors.

For each matched original pair \(r,c\), lift their unit vectors into \(\ker L,\ker N^T\) by adding combinations of coverage-matched basis columns of \(L,N^T\). Denote the lifts by \(u^r,v^c\). **CHECKED.** For each arrow \(p\to i\), restrict \(b\) to rows with \((i,s)\in C\) and columns with \((p,j)\in R\). A vector of \(\ker B\) restricted to this \(p\) lies in its right kernel, and \(v^c\) restricted to \(i\) in its left kernel. Missing corner equations are zero rows or columns. The two kernels cannot both have a nonzero coordinate at an allowed entry. Perturbing just that entry would add its coordinate vector to the image while retaining the old image. Thus every vector in \(\ker B\) vanishes at each matched original \(r\), because its mate has \(v^c_c=1\). Consequently the \(Bu^r\) are independent in \(\ker A\). Hence \(|H|\ge k+\operatorname{rank}(NL)\ge k+\ell+t-|Z|\).

A minimum vertex cover therefore costs at most \(|Z|+|H|\). Delete its original vertices. Every still-covered \(z\) consumes at least one copy in the cover. Initially conflict-free members were isolated.

## Limits

Unweighted cardinality with separate copies. The credit depends on the **survivors**. In §4 if the old families have size sum \(M\) and \(d\) holes, taking complements of second images gives more than \(M+2d\) members, with \(|H|\le d\). Deleting at most \(d+d'\) improves the objective size plus holes, where \(d'\) counts new holes. This check assumes the strict growth inequalities. I did not check the full minimal-counterexample reduction.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26), no direct use.** Two orders of changing boundary data fit the square only for commuting independent coordinates. A combinatorial deletion count alone cannot price a rare high-weight assignment. Test by scaling one occupied entry while leaving support fixed.
