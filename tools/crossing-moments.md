---
name: Excluding late pressure crossings with Mellin moments
does: Bounds the first descent of a transfer excess from a local gap and a perimeter estimate.
use_when: A symmetric two-length power sum permits switching which side is raised to a high power.
kind: rigidity
field: Statistical mechanics
status: proved
checked: Codex · Checked the drop estimate, limiting support and divisibility argument by hand.
source: https://github.com/Jehu-Lara/yang-mills/blob/128eead22451eaf123e01aa6a4a3ad0e70166c7b/G24/paper/uniform-gap-excess.tex §5, crossing theorem and proof
found: 2026-12-26
---

## Statement

**PROVED.** Suppose $a(t,L)=a(L,t)=\sum_{i\ge0}\lambda_i(L)^t$ for positive integers, finite with $\lambda_0\ge\lambda_1\ge\cdots\ge0$ and $G(L)=\log\lambda_0(L)\downarrow0$. For $m>0,A\ge1$ set $C=2+\lceil4A/m\rceil$, $\kappa=C2^{4C+4}$. Suppose $R\ge2$, $G(R)\le m/2<G(R-1)$. If throughout $R/2\le t,L\le\kappa R$,
\[
 \lambda_1(L)\le e^{-m}\lambda_0(L),\qquad \log a(t,L)\le A(t+L),
\]
then $R$ is bounded in terms of $m,A$ alone.

## Why it works

**CHECKED.** Suppose $R\to\infty$. Put $B=2A$. Symmetry gives convexity of $G$ by log convexity and a large-time limit, and $G\le B$ in the window. For $t\ge R$, $t/2\le s<t$, $L=Ct$ in range and $tG(t)>1$, dominate $a(s,L)$ by $2e^{LG(s)}$ using the gap and $a(s,s)$. In the other direction
\[
 e^{LG(t)}\le a(t,L)\le e^{tG(L)}+2e^{-m(t-s)/2+LG(s)} .
\]
The first term is below half the left side. Thus $Ct[G(s)-G(t)]\ge m(t-s)/2-\log4$. Doubling costs at least $m/(8C)$ until the first $T\ge R$ with $TG(T)\le1$, so $T\le2^{4C+1}R$. Convexity gives $G(R)\ge m/2-O(B/R)$. Extract $g(j)=\lim TG(T+j)$ on the integers. It lies in $[0,1]$ to the right, grows at most as $1+4B|j|$ to the left by convexity, and is unbounded there by the drop at $T-1$.

For $\tau\in[b,2b]$, $b=1+3B/m$, $t=\lceil\tau T\rceil$, the gap from time $\lceil T/2\rceil$ suppresses the remainder exponentially. Thus $a(t,T+j)\to e^{\tau g(j)}$. Switch axes. These are moments of limits of $\sum_{\lambda_i(t)>0}\lambda_i(t)^T\delta_{\lambda_i(t)}$. The next negative moment controls escape at zero and the growth bound puts support in $[e^{-4B\tau},1]$. The Mellin transforms $F_\tau$ are entire of exponential type. Compact moment determinacy gives $F_{b(1+1/k)}^k=F_b^{k+1}$ by multiplicative convolution for each positive integer $k$. Every zero order of $F_b$ is divisible by every $k$. **CITED** Hadamard factorization now gives an exponential of an affine function. Hence $g$ is affine, impossible with those two tails.

## Limits

No explicit upper bound on $R$. Both a uniform gap and perimeter control are inputs. The moment argument needs a range of aspect ratios, not one square.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, open as a converse test.** Block two axes in physical units and fix a transverse torus. Check whether the bulk-subtracted log trace is bounded by a uniform multiple of the two blocked lengths. Even then a uniform blocked gap is needed. Taking $m$ in lattice units lets the window diverge.
