---
name: Repair by activating endangered clauses and charging repeated variables
does: Correct all violations with a bounded number of bit changes per initial violation on locally sparse clause systems.
use_when: A greedy flip risks destroying a clause whose only witness was changed.
kind: construction
field: Constraint satisfaction
status: proved
checked: CHECKED by Codex on the witness counting, component size and Hall bound.
source: https://github.com/llopez-s/erdos-1029-ramsey/blob/af96087cedac770611741944c16419e194486856/sparse.pdf §5, Lemmas 8–10, pp. 9–11. Forest precursor in https://github.com/llopez-s/erdos-1029-ramsey/blob/af96087cedac770611741944c16419e194486856/counting.pdf §5, Lemma 11, pp. 12–13.
found: 2026-12-28
---

## Statement

PROVED in the deterministic step. Take a finite binary system with each clause forbidding one word, size between 3 and $8w$, $w$ a sufficiently large integer. Fix an assignment. Let $J(E)$ be variables differing from that word, $j(E)=|J(E)|$. Safe variables are not the sole satisfier of any clause. Mark clauses with $j=0$ or fewer than three safe members. Assume
- each connected collection of $t\le w^9$ clauses has at most $1.01t$ repeated variable occurrences beyond the first, with adjacency by intersection,
- no connected collection with $w^2\le t\le100w^3$ has both $\sum j\le2t$ and at least $t/12$ marked clauses,
- no variable is sole satisfier of $w^2$ or more clauses.

If $Z$ clauses are violated, at most $w^2(1+8w^3)Z$ changes suffice.

## Why it works

Freeze all tests. Let $M(E)$ be the safe variables of $E$ if at least three, else all of $E$. Activate $E$ whenever $J(E)$ lies in the union of active menus $M$. Record an earlier witness clause for each such variable. Active clauses marked or having $j\ge2$ are centers. Each other clause has one unsafe satisfier so its witness is a center. If a component first reaches $w^2$ centers its count $b$ is at most $8w^3+1$. Keep all centers, their witness leaves and at most $2(b-1)$ leaves connecting center groups along a spanning tree.
 
CHECKED this collection of $t=O(w^4)$ has all witnesses, so $\sum j\le1.01t$ by activation order. Subtract leaf contributions to bound center occurrences by $b+0.01t$. Thus $t\le4b+0.01t\le5b$ after solving the first inequality. At least $(b-0.01t)/2\ge t/12$ centers are marked, a contradiction. Now every component starts with a violation and has fewer than $w^2$ centers, each with at most $8w^3$ leaves. For any $r$ active clauses in such a component their menus cover at least $3r-1.01r\ge r$ variables. Apply Hall and satisfy each through its own representative. Inactive clauses retain an untouched satisfier.

## Limits

The initial menus must stay fixed. The paper separately bounds the probability of the exclusions. I did not audit those probability bounds. In the earlier tree case two choices per menu suffice since repeats cost at most $r-1$.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no use seen without a discrete choice of independent local repairs. The Wilson weight is continuous and the required sparsity fails on the bare lattice.
- Property B (2026-12-28) — PROVED lets one pass from few violated residual clauses to none while controlling edit entropy.
