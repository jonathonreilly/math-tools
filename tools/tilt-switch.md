---
name: A single tilt switch on a moment-matched contact face
does: Certify optimizer reversal for every budget whose active face has the same initial edge.
use_when: A secondary generating function is optimized subject to matched low moments and separate donor capacities.
kind: comparison
field: Random operators
status: proved
checked: CHECKED by Codex on the contact oscillation, sparse-root count and donor constraint. The random-operator scaling limits were not audited.
source: https://hexagonmath.org/2612.07498v1 — Section on the primary face and secondary switch, both propositions · [TeX 04](../work/04.txt) lines 247, 315
found: 2026-12-27
---

## Statement

PROVED. On \(n=2R\) bits with every marginal of order at most five fair and independent, maximize the probability that all bits agree subject to total variation \(\le\delta\) from uniform. Let \(K\) count ones, \(p_i=2^{-n}\binom ni\), and take positive integers \(j,k,r,R\) satisfying \(k=j+1,\ j\ge3,\ r^2=j^2+k^2,\ R=r+1\). Set \(u=j^2,v=k^2,w=r^2,z=R^2\),
\[
c=\frac{uv}{(z-u)(z-v)},\quad h=\frac{uz}{w(z-v)},\quad d=\frac{v-u}{w},\quad
A=\frac{R(z-v)(z-w)}{j(v-u)v},\ B=\frac{R(z-u)(z-w)}{k(v-u)u},\ C=\frac R{rc}.
\]
For \(0<\delta<2p_1/h\) the maximum is \(2p_0+c\delta\). Among maximizers the count laws competing for largest \(\mathbb E x^K,\ 0<x<1\), are \(p+\delta b(t)\), where
\(0\le t\le T=\min\{B(1-c)/(A+B),(2p_1/\delta-h)/(d+C/B)\}\).
Use \(b_R=h+dt-1\). At radii \(j,k,r,R\) the sums of left and right coefficients are \((1-c-t,t,-h-dt,c)\), their differences \((-A,B,-C,1)t/B\). Others vanish. The polynomial \(\sum b_i'(t)x^i\) has one simple root in \((0,1)\). Choose \(T\) below it, zero above it and any \(t\) there.

## Why it works

Subtract \(((K-R)^2-u)((K-R)^2-v)/((z-u)(z-v))\) from the event indicator. CHECKED. It lies in \([-c,0]\) since internal squares skip \((u,v)\) and do not exceed \(w\). Equality forces the stated contact radii. The odd moments allow just one imbalance direction, initially with free multiplier \(s\) replacing \(t/B\). Its tilt is positive by a sevenfold root at one and at most eight terms. The symmetric \(t\) slope is negative by expanding cosh and using \(w=u+v\). Thus follow maximal \(s=t/B\) until a recipient or the smaller donor saturates. Later points are dominated. CHECKED. One coefficient cancels along this edge. Six vanishing moments use six of seven possible positive roots by Descartes. The sixth-order term is negative and the constant positive.

## Limits

The donor bound is per count. Equal spreading within each count realizes its moments. No arbitrary widths or budgets beyond the cap.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED. A diagnostic for truncated moment optimizers. Count the terms left after subtraction before inferring a single crossover. Wilson character expansions are infinite, so the direct test fails.
