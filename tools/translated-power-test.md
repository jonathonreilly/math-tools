---
name: Forcing an exact translated power near a small-radical integer
does: Turn a sufficiently close polynomial value into exact agreement of its first two coefficients with a translated power at the evaluation point.
use_when: The target has a small radical and the leading coefficient shares many primes with it.
kind: rigidity
field: Diophantine approximation
status: conditional
checked: Translation scaling, radical factors and residual powers by Codex
source: https://hexagonmath.org/2612.08007v1 §2, Removing the second coefficient, equations (3)–(8)
found: 2026-12-26
---

## Statement

PROVED conditional on the stated integer abc bound. For coprime positive $u+v=w$ assume $w\le K_\eta\operatorname{rad}(uvw)^{1+\eta}$ with $0<\eta\le1$, $K_\eta\ge1$. Let $P=aX^d+bX^{d-1}+\cdots\in\mathbb Z[X]$, $d\ge2$, $a\ne0$, height $H$ (maximum absolute coefficient), $m\in\mathbb Z$, $N>1$ integral. Set
$$A=|a|,\quad M=(N/A)^{1/d},\quad Z=N^{1/d},\quad R=\prod_{p\mid A,\ p\nmid N}p,\quad E=|P(m)-N|,$$
$$F=(d-1)d^d(1+2^d),\quad C=\log(2(d+1)d^{d+1}F),$$
$$\Lambda=d(\log K_\eta+C+\log\operatorname{rad}N+2\eta\log N)+d^2\log2.$$
If $0<\delta<1$, $\Lambda<\delta\log N$, $H^2R/A\le M Z^{-\delta}$ and $ER\le M^{d-1}Z^{-\delta}$, then $a(m+b/(da))^d=N$.

## Why it works

Put $D=d^da^{d-1}$ and $z=dam+b$. CHECKED. The top two terms in $DP(m)-z^d$ cancel. With $X_0=\max(H,|m|)$ the remainder is bounded by $F H^2(AX_0)^{d-2}$ by binomial expansion and $AX_0^d\le2^d N$ by leading-term dominance for $|m|>2H$ and $H\le M$ otherwise. If $DN\ne z^d$, apply abc after dividing out the gcd, charging the difference by its size. The two radicals cost at most $dR\operatorname{rad}N$ and $\max(1,|z|)$. The two possible dominant errors give either
$$d\log(M^{d-1}/(R\max(1,E)))\le\Lambda\quad\text{or}\quad d\log(MA/(RH^2))\le\Lambda.$$
Both contradict the hypotheses (when $E=0$ use $A\le H$ and $M\ge1$).

## Limits

This forces the translated leading power only. A lower-degree remainder can still vanish at $m$. Applying the conclusion to factorials requires further arithmetic. The external abc result and its effective constants were not replayed.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. The cancellation depends on arithmetic radicals.
- Brocard–Ramanujan equation (2026-12-26) · ARGUED. Finiteness alone does not list the solutions. Test the effective size of the abc cutoff before attempting enumeration.
