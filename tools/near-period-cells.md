---
name: Half-period tests on approximate dyadic scales
does: Leaves at most 2k+1 of 2ᵏ cells under translated half-period tests with small period errors.
use_when: Simultaneous modular inequalities almost align at powers of two but the parent interval has arbitrary origin.
kind: multiscale
field: Analytic number theory
status: proved
checked: CHECKED by Codex — both choices of shift and the two-extra-residue recursion
source: https://github.com/Javilop/erdos-377-prime-windows/blob/e2a19bd1d247bfe7004cf1e3bef5cd74d39632bd/paper.pdf §4 Lemma 1 p. 4 and §6 p. 6
found: 2026-12-26
---

## Statement

PROVED. For integers $a\ge0,s,k\ge1$, put $B=2^k$. Partition $[a,a+Bs)$ into $B$ half-open cells of length $s$. For each $i=1,\ldots,k$ choose a positive integer $v_i$ with $B|2^i s-v_i|\le v_i$. At most $1+2k$ cells contain any integer $n$ satisfying $\{n/v_i\}<1/2$ simultaneously.

## Why it works

CHECKED. For $D=2^i,v=v_i$, set $x=(n-a)/s,r=\lfloor x\rfloor$. In $Dn/v=Da/v+x+(Ds/v-1)x$ the last term has size below one with known sign. Use $t=\lfloor Da/v\rfloor+2$ for nonnegative error and $+1$ otherwise. Then $-1<r+t-Dn/v\le2$. A passing cell has $(r+t)\bmod D<D/2+2$. Earlier tests repeat every $D/2$, so the first half of the allowed cyclic arc contains one copy of earlier survivors, with at most two extra residues. Start at one modulo one. At multiple blocks multiply the good-block counts and pay $B$ for each bad block.

## Limits

Relative error must be at most $1/B$ across the whole parent. The paper reports Lean for the covering step only. I did not replay it or check all moving-prime estimates.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. Angular holonomy constraints under successive blockings do not give scalar dyadic periods.
- Erdős 377 (2026-12-26) · PROVED use. A prime missing from a central binomial coefficient forces half-period tests on every power of that prime.
