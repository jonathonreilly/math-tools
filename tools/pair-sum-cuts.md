---
name: Charging binary cuts to the support and mass of pair sums
does: Excludes degree at most two from a sparse subsequence of digit counts and a zero-density sumset.
use_when: Many additive collisions defeat a pointwise representation bound but their total number is affordable.
kind: counting
field: Diophantine approximation
status: proved
checked: CHECKED by the reader for the sign at a cut, total charge, reverse gap count and sparse perturbations.
source: https://github.com/DavidDiazMerino/erdos-247-square-packets/blob/58e6c7827d260fe642c28d59251f3e954075d2dd/square-packets.pdf §6 Theorem 4 p. 7
found: 2026-12-26
---

## Statement

PROVED. Let $A\subset\mathbb Z_{>0}$ be infinite, $S_N=A\cap[1,N]$, $r_N=|S_N|$, $h_N=|S_N+S_N|$, $x=\sum_{j\in A}2^{-j}$. Suppose $r_N^2=O(N)$ and $h_N=o(N)$ along the **same** unbounded sequence of integers. Then $1,x,x^2$ are linearly independent over $\mathbb Q$. In particular this holds for any infinite subsequence of the squares with $o(\sqrt N)$ extra positions through $N$.

## Why it works

CHECKED. Suppose $P(x)=ax^2+bx+c=0$ with integer coefficients and $a>0$, squaring a linear relation if needed. Put $z_n=\sum_{j\in S_n}2^{-j}$ and choose $k\ge0$ with $2^k>4a+|b|$. If $(n,t+k+2]$ misses $A$ and $t\ge n$, the tail gives $2^t|P(z_n)|<1$. Eventually $P(z_n)\ne0$ since $z_n<x$ and tends to $x$. Taking $t=2n$ and using integrality shows $A$ meets $(n,2n+k+2]$ for all $n\ge B$ for some integer $B$.

Call $n$ good if the missed interval occurs for some $t>n$ in $S_n+S_n$. Define
\[
 E_N(n)=\sum_{i,j\in S_N,\ i+j>n}2^{n-i-j}.
\]
At a good cut, $2^nP(z_n)=I+aE_n(n)$ with integer $I$, and its absolute value is $<2^{n-t}\le E_n(n)$. Hence $I\le-1$ and $1\le2aE_n(n)$. Each ordered pair contributes at most one summed over all cuts. For fixed integer $L\ge1$ there are at most $Lh_N$ cuts with a pair sum from $S_N$ in $(n,n+L]$. On all other good cuts $n<N$, $E_N(n+L)\ge2^L E_n(n)$. The good count below $N$ is thus at most $Lh_N+2ar_N^2/2^L$.

Conversely start at $N$ and walk back through successive elements of $A$ down to its first. If a gap from $m\in A$ to the current endpoint has length $g\ge4(B+k+4)$, set $q=\lfloor g/4\rfloor$. Take $j\in A\cap(q,2q+k+2]$. Then $m+j+k+2<m+g$, hence $j\le m$ by the empty gap. All $q$ cuts from $m$ through $m+q-1$ work with $t=m+j$. Short gaps and rounding cost $O_{A,k}(1)$ per element. This forces at least $N/4-O_{A,k}(r_N+1)$ good cuts. First take $L$ large using the common bound on $r_N^2/N$, then use $h_N/N\to0$, a contradiction.

## Limits

CITED Landau's theorem bounds the distinct sums of two squares up to $2N$ by $o(N)$. With $e_N$ nonsquares, at most $e_Nr_N$ additional sums occur because one may put a nonsquare first. Higher-degree use would need fresh control of all lower powers and cancellation of their tails. I did not rerun the cited Lean argument for the density estimate.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No use seen. Wilson partition functions lack the integer part and one-signed quadratic tail used here.
- Erdős problem 247 (2026-12-26) — ARGUED. Worked for the quadratic obstruction under the stated hypotheses. Full transcendence for arbitrary infinite square subseries is left open by this paper.
