---
name: Algebraic independence under arbitrary changes of free digits
does: Uses excess reserve positions to avoid every local polynomial graph for continuum many assignments.
use_when: An adversary can fill designated digits after a code has been fixed and control is available only along a subsequence.
kind: construction
field: Transcendence theory
status: proved
checked: CHECKED by the reader for the witness counts, simple-root reduction and tail constants.
source: https://github.com/DavidDiazMerino/erdos-247-square-packets/blob/58e6c7827d260fe642c28d59251f3e954075d2dd/square-packets.pdf §3 condition (2) p. 4 and §4 p. 5, Theorem 1(4) p. 1
found: 2026-12-26
---

## Statement

PROVED, adapting the CITED earlier thin-bases argument. Let $C,H,G$ be pairwise disjoint sets of positive integers. Write $H(N)$ and $G(N)$ for counts through $N$. Suppose that for every pair of nonnegative integers $a,c$ some $N$ satisfies $H(N)>aG(N)+c$. There exist $T_x\subset H$, one per infinite binary path $x$, such that for every choice $V_x\subset G$ and every integer $b\ge2$, the indexed family
\[
 \left(\sum_{n\in C\cup T_x\cup V_x} b^{-n}\right)_x
\]
is algebraically independent over $\mathbb Q$ in that base.

## Why it works

CHECKED. A shortest dependence has independent tail. Choose a relation $P(z_0,\ldots,z_r)=0$ of least degree in $z_0$. Its derivative there is nonzero by minimality in characteristic zero. The one-variable lower slope and bounded remaining derivatives give an integer $k\ge0$ such that any zero $y$ within sup distance $1/(k+1)$ satisfies
\[
 |y_0-z_0|\le(k+1)\max_{j>0}|y_j-z_j|
\]
with empty maximum zero. Enumerate $b,r,P,k$ and a finite binary prefix $w$. At this stage take a fresh interval $[m,N]$ with $m\ge\max(k+3,|w|)$. Select $S\subset H\cap[m,N-k-3]$ spaced by at least three with $|S|>(r+1)(m+G(N))$. The surplus assumption pays for deleting the ends and losing a factor of three by greedy spacing.

Give all paths starting with $w$ the same subset of $S$ and leave every other reserve bit in the interval unset at zero. If every subset allowed a zero with the local bound, with just path zero beginning with $w$, choose one witness for each, allowing all completions. Record the digits below $m$ and all free digits through $N$ per coordinate. Fewer than $2^{|S|}$ records occur. At the first different selected position $i$ of two matching records the next two digits agree. Coordinate zero differs by at least $3/(4b^i)$, the others by at most $b^{-N}/(b-1)\le1/(4b^{i+k})$. All differences are within the local radius since $m\ge k+3$. This contradicts $k+1\le b^k$. Choose a subset with no witness. Some prefix separates the first of any finite tuple of distinct paths, so the enumeration excludes every shortest dependence.

## Limits

No simultaneous mixed-base relation is excluded. The reserve choices themselves cannot be deleted arbitrarily. The selection by excluding witnesses need not be effective. I did not check the earlier package cited by the draft.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No use seen. A pointwise choice avoiding equalities gives no uniform lower bound on a spectral separation.
- Erdős problem 247 (2026-12-26) — ARGUED. Worked for families with a controllable reserve in the paper. It cannot force a conclusion for a predetermined sequence when no digits may be chosen.
