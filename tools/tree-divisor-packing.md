---
name: Packing near resonances by leaf counts
does: Bound a product of small divisors on a binary forest by an exponential in its leaf count.
use_when: Nested clusters carry an additive integer size and their resonance offsets cancel on subtraction.
kind: multiscale
field: Mathematical physics
status: proved
checked: CHECKED by Codex on the separation constant, disjoint charges and integral by hand.
source: https://hexagonmath.org/pdf/2612.08183v1 pp. 5–6, Lemmas 3–4 and (29)–(31)
found: 2026-12-26
---

## Statement

PROVED. Let two rooted full binary trees together have \(M\ge3\) leaves. Put \(b=F_{j-1}/F_j\) with \(M=F_j\) a Fibonacci number. At each internal vertex with \(n\) descendant leaves and \(r\) distinguished leaves among them, put
\[
d=\min_{i=0,1}|r-i-(n-1)b|.
\]
Then \(\#\{d<\epsilon\}\le\min(M,32M\epsilon)\) for \(\epsilon>0\), and \(\prod\max(1,d^{-a})\le(32e)^{aM}\) for \(a\ge0\). Thus a resolvent bounded by \(C\max(1,d^{-2})\) at each vertex costs at most \(C^{M-2}(32e)^{2M}\) in total.

## Why it works

For \(1\le t<M\), \(t\|tb\|_{\mathbb Z}\ge1/8\). CHECKED. With \(\theta=(\sqrt5-1)/2\), the integer norm of \(t\theta-k\) for a nearest integer \(k\) gives \(t\|t\theta\|\ge\theta^2\). The convergent error costs at most \(1/4\) for \(t\le M/2\), and \(\theta^2-1/4>1/8\). For larger \(t\) use coprimality.

Keep the marked vertices \(d<\epsilon\) and connect nearest marked ancestors. Terminal vertices have \(n-1>1/(8\epsilon)\). Between nested marks, subtraction gives \(\|(n-n')b\|<2\epsilon\), so a unary vertex has more than \(1/(16\epsilon)\) leaves outside its marked child. Terminal sets and these differences are disjoint. Counting edges bounds branching vertices by terminals. Integrate the resulting count at \(\epsilon=e^{-u}\) over \(u\ge0\), splitting at \(\log32\).

## Limits

This use of classical tree packing depends on separation along chains. At \(b=1/M\) many disjoint cherries with \(r=0\) have \(d=1/M\). The estimate is per forest. Summing labelled trees, proving the on-shell comparison and controlling a lifetime are different tasks. I did not audit the bath model.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, open as a diagnostic for nested blocks only. Check whether two bad blocks force a large difference of supports uniformly in the mesh. A soft mode surviving successive one-cell enlargements without such a cost kills this use. I see no arithmetic separation for Wilson fields.
