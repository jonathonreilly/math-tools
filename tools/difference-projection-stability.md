---
name: Near equality for projected difference classes
does: Force nearly full rank or almost complete central pairing from a nearly sharp difference count.
use_when: Many formal difference equations are known and the naive dimension bound just fails to pay for counting solutions.
kind: rigidity
field: Additive combinatorics
status: proved
checked: CHECKED by Codex on class defects, diagonal variation and the final small-doubling argument.
source: https://github.com/llopez-s/erdos-1029-ramsey/blob/af96087cedac770611741944c16419e194486856/cyclic.pdf §2, Lemma 3, pp. 2–4
found: 2026-12-28
---

## Statement

PROVED. As $l\to\infty$ take distinct $x_i$ in a cyclic group of odd prime order $n$ and a simple graph on these indices with maximum missing degree $o(l)$. Classify its edges by difference up to sign, orienting each class to a common difference. Let $P$ be a real orthogonal projection of rank $d$ on $\mathbb R^l$ killing constants, with $P(e_i-e_j)$ constant in each oriented class. With $D$ classes, $2D\ge(1-o(1))ld$, exactly $2D\ge ld$ for complete graphs. If $d\ge1$ and $2D=(1+o(1))ld$, every subsequence has a further subsequence with either $d/l\to1$ or $d/l\to1/2$ and all but $o(l)$ points paired disjointly with one common sum (allowed to vary with the instance).

## Why it works

For a class of $b$ edges put $v=\sum(e_i-e_j)$ and $u=Pv/b$. If $z$ vertices occur in both roles, each role occurs at most once per vertex. CHECKED $\|v\|^2=2b-2z$, so $\delta=1-b\|u\|^2/2\ge z/b$ and $\|u-v/b\|^2=2\delta/b-2z/b^2$. Sum using $\sum_{i<j}\|Pe_i-Pe_j\|^2=ld$. Near equality gives $\sum\delta=o(D)$. Since $P_{ii}-P_{jj}=u_i+u_j$, the absolute differences per class sum to at most $\sqrt{8\delta}+2\delta$ by Cauchy–Schwarz. This makes the diagonal nearly constant in mean.
 
Put $a=l/d$. Bounded rank is excluded by packing the scaled columns in a fixed ball, forcing many short differences and excess defect. For typical pairs $b\sim a$ and $a(Pe_i-Pe_j)$ is within squared distance $o(a)$ of $v$. Restrict each scaled column to coordinates larger than $d^{-1/4}$ in modulus. Typical other columns have negligible energy there by the diagonal estimate. This separates the two columns and allows rounding each to $0,\pm1$ with squared error $o(a)$. On most nonzero coordinates the corresponding rounded columns coincide up to that sign by the projection inner products. Matching actual differences now forces the positive and negative supports to be approximately $x_i+U$ and $V-x_i$ with $|U|\gtrsim a$ and $|U|+|V|\sim a$.
 
For $Q$ comprising almost all of $U$, its elements almost stabilize $U$, hence so does $Q+Q$. CHECKED summing overlaps over shifts gives $|Q+Q|\le(1+o(1))|U|$. Cauchy–Davenport gives $2|Q|-1$ as a lower bound since $a=o(n)$. Thus $|U|=1$ eventually, errors become integral zeros and the opposite support is empty or a singleton.

## Limits

The subsequence qualifier matters. Subgroups in composite order break the last step. I did not independently prove every typical-set selection or the later overlap estimates.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no use seen. Neither the difference class condition nor the final prime cyclic rigidity applies to SU(2) fusion.
- Erdős 1029 (2026-12-28) — PROVED isolates the generic and centrally symmetric families in the cyclic model. Even clique sizes have a separate contribution.
