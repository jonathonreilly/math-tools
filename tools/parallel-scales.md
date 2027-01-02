---
name: Inverse-Ackermann scheduling of parallel scale reductions
does: Use the shrinkage at one scale as the space multiplier for the next scale while paying the maximum recursive depth.
use_when: A multiscale reduction has additive workspace and independent recursive calls at all chosen scales.
kind: multiscale
field: Parallel algorithms
status: proved
checked: CHECKED here, the complete induction for the short-fragment schedule assuming Lemma 5.19
source: https://arxiv.org/pdf/2612.36423 §5, Lemma 5.19 and Claim 5.21, pp. 39–42
found: 2026-12-27
---

## Statement

PROVED, abstracted short-fragment step. Fix a local memory parameter $M\ge27$ and length bound $N$. Suppose tasks $(n,\lambda)$ for $1\le n\le N$, $1\le\lambda\le M^{1/3}$ have a direct solution in $O(B)$ rounds and $O(n\lambda)$ space, $B\ge1$ uniform. Suppose for $n>M$ one may choose integer scales
$$1=l_0\le l_1\le\cdots\le l_k\le l_{k+1}=\lambda,\quad k\le M^{1/3},\quad l_i\ge3\ (1\le i\le k)$$
and reduce in $O(B)$ extra rounds and $O(n(k+1))$ extra space to parallel tasks $(\lfloor n/(4l_i)\rfloor,l_{i+1})$ for $0\le i\le k$. Assume $n\le M$ is locally solvable in $O(B)$ rounds and $O(n)$ space. Set $A(1,p)=p+2$, $A(a,0)=A(a-1,1)$ and $A(a,i+1)=A(a-1,A(a,i))$ for $a\ge2$. If $a,p\ge1$ are integers and $\lambda\le A(a,p)$, the cost is $O(aB)$ rounds and $O(np)$ space.

## Why it works

CHECKED. At $a=1$ expand directly. Otherwise take the least $k\le p$ with $A(a,k)\ge\lambda$, and $l_i=A(a,i-1)$ for $1\le i\le k$. If $k>0$ then $k+1\le l_k<\lambda$. Every child fits level $a-1$ with multiplier $l_i$. With induction constant $C$ their total space is at most $Cn(k+1)/4\le Cnp/2$, leaving half for overhead. Only the longest child contributes rounds.

PROVED application. At scale $l_i$ sample $O(n/l_i)$ locally synchronized starts. Sort length-$l_{i+1}$ pieces there. Equal short contexts allow the same shift on both suffixes. In periodic gaps compare the direction of the first break and the run length before advancing. This makes the level calls independent. Sparse sorting and assembly including common-prefix lengths are substantive prerequisites.

## Limits

The schedule alone does not give a sparse sorting oracle. I did not audit the routing or long-fragment recursion. The inverse-Ackermann dependence can still grow at constant space ratio.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, no use seen. Independent evaluation of scales does not imply statistical decoupling.
