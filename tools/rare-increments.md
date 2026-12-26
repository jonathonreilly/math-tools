---
name: Predictable rare spikes with unavoidable mass concentration
does: Make block averages approximate one while every normalized late martingale sum puts nearly half its mass on a tiny set.
use_when: A construction needs both narrow quotient slices and exclusion of uniformly integrable weakly null sequences.
kind: construction
field: Banach space theory
status: proved
checked: Spike moments, stopping charge and final quotient loss by hand (Codex)
source: https://hexagonmath.org/2612.08062v1 §§2–4, Lemmas 3.1–3.2 and Proposition 4.1, pp. 2–6
found: 2026-12-26
---

## Statement

PROVED. In real or complex $L^1[0,1]$ take independent $p_{ni}$, $n\ge1$, $1\le i\le N_n=2^{k_n}$, $k_n=4^n$. Give $2^j$ probability $1/(k_n2^j)$ for $1\le j\le k_n$, and put the remaining mass at zero. Use successive disjoint strings of $k_n+2n$ binary digits and let $\mathcal F_n$ record the strings through block $n$, $\mathcal F_0$ trivial. Let $D_m$ be the finite linear span of $a(p_{ni}-1)$ for $n\ge m$, $a\in L^1(\mathcal F_{n-1})$. For each $\eta>0$, all large $m$, every $f\in D_m$ has a set of measure at most $\eta$ supporting at least $(1/2-\eta)\|f\|_1$ of its absolute integral.

Each closure $Y_m$ is infinite dimensional, has weakly null sequences norm null, and is rich. This means for any unit $x,y$, any relatively open half-space slice of the unit ball containing $y$ and any $\delta>0$, there is a $v$ in that slice of the ambient ball with $\|x+v\|_1>2-\delta$ and $\mathrm{dist}(y-v,Y_m)<\delta$. For all large $m$, every $|s|=1$ almost everywhere satisfies $\mathrm{dist}(s,Y_m)\ge1-6\eta$.

## Why it works

CHECKED. Each spike has mean one, support below $1/k_n$, and the block average has variance at most $2/k_n$. Approximate $y$ by a unit vector measurable before a late block and multiply by its spikes. Their average enters the slice, so one member does, while small support gives near-additivity with $x$.

For $d=a(p-1)$ at block $n$, $k=k_n$, the truncated variance at $t>0$ is at most
\[
 (10t/n)\mathbb E[|d|1_{|d|>t}]+5t^2\,2^n/(k2^k).
\]
Indeed shifting the truncated part by $a$ gives second moment at most $5t|a|/k$ when $|a|\le t$. Either $|a|\le 2^{n-k}t$ or the largest $n$ levels pay at least $n|a|/(2k)$ in the tail. Larger coefficients have zero truncated part.

PROVED. Normalize $\|f\|_1=1$. Stop the prefix martingale on exiting radius $R>2$, taking $t=R^2$. Exit set $A$ has measure at most $1/R$. A larger jump before or at stopping causes that very exit. Expected absolute large-jump mass to stopping is therefore at most $c_R\int_A|f|$, $c_R=(1-1/R)^{-1}$. Orthogonality gives the centered stopped small part squared norm at most $10R^2 c_R/m+5R^4 2^{1-m}$. Off $A$ only it and the compensator remain. Thus $1\le(1+c_R)\int_A|f|+o_m(1)$. Choose $R$ first. For $|s|=1$ and $\|f\|_1\le2$, splitting on $A$ gives $\|s-f\|_1\ge1-2\eta-2\eta\|f\|_1$. Finite-prefix projections of a weakly null sequence vanish, so a normalized subsequence would contradict uniform integrability (CITED Dunford–Pettis).

## Limits

The coefficient must be measurable before its spike. The quotient estimate extends by density. I did not check the separate stronger narrowness comparison in Lemma 1.2.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Useful as a countertest for any proof that passes from weak control of block averages to uniform integrability. Test a normalized late spike. It keeps order-one absolute mass on vanishing supports. No direct gap estimate.
