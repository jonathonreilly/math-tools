---
name: From an Albanese origin to a prime-to-three point
does: Uses the square of a descended theta divisor to obtain a field of definition of degree prime to three.
use_when: A surface of lines maps into a principally polarized fivefold but the image is naturally in a torsor.
kind: construction
field: Algebraic geometry
status: conditional
checked: CHECKED by the reader for the degree and closed-point deduction.
source: https://github.com/elliotglazer/cubic-rational-solubility/blob/3dbb8cdfbc3a904d3e6630cfb79b9e2b65cc8150/output/pdf/cubic-cyclic-covers-draft-B.pdf §1 Lemma 1.1 p. 1, also draft C §1 and the working draft §2
found: 2026-12-26
---

## Statement

PROVED given CITED geometry. Let $K$ have characteristic zero, $X=\{F=0\}\subset\mathbb P^3_K$ be smooth cubic and $t\in K^\times$. For the surface $S$ of lines on $F=tz^3$ let $a:S\to T=\mathrm{Alb}^1(S)$ be the Albanese embedding into a torsor under a fivefold $J$. Suppose $T(K)\ne\varnothing$, the difference image defines a theta divisor $\Theta$ over $K$, $\deg\Theta^5=120$ and the translated class of $S$ is numerically $\Theta^3/6$. Then $X$ has a point over a finite extension of degree prime to three. With the cited prime-to-three descent for smooth cubic surfaces, $X(K)\ne\varnothing$.

## Why it works

CHECKED. Translate by the rational origin. The intersection $(a^*\Theta)^2$ is a zero-cycle class defined over $K$ with degree $120/6=20$. An integral cycle representing it has at least one closed point of degree not divisible by three, even allowing negative coefficients. Its line meets $z=0$ in a rational point over that field or lies in the surface and has such points already.

## Limits

A polarization class without a descended divisor need not give the required intersection over $K$. Degree 20 does not imply a point of degree 20. I did not verify the Clemens–Griffiths or Alexeev–Schreieder inputs or the proposed construction of the origin.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No use seen. Intersection degree does not bound a partition function.
- Hasse principle with Brauer–Manin correction for cubic surfaces (2026-12-26) — ARGUED, open at the torsor step. Check that the chosen twist admits an origin over a prime-to-three extension.
