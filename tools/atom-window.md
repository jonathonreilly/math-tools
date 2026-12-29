---
name: Count atoms by a localized annihilating polynomial
does: Lower-bound the number of distinct atoms in an interval from accurate moments and a continuous comparison law.
use_when: Spectral data are Laplace samples and the unknown spectrum is pure point in only part of the range.
kind: counting
field: Spectral measures
status: proved
checked: CHECKED the leakage, logarithmic integral and coefficient cost (assistant)
source: https://mathpreprints.org/XMKRR.NCGDH/v2.pdf Theorem 3.5, §3.5, polynomial Q and estimate (3.2)
found: 2026-12-26
---

## Statement

PROVED for the Ising Laplace transform. CHECKED moment formulation. Let $\mu,\nu$ be positive measures on $[0,1]$ with first moments at most $M$. Let $0<\delta\le1/2$, $[z-2\delta,z+2\delta]\subset I\subset(0,1)$ for an interval $I$, and suppose $x\,d\mu\ge h\,dx$ on $[z-\delta,z+\delta]$, $h>0$. If $\nu|_I$ is supported on at most $N\ge1$ points, then for every integer $K\ge1$ and $\epsilon$ bounding the moment differences at orders 1 through $1+2N+4KN$,
$$\epsilon 4^N5^{2KN}\ge 2\delta h\, e^{-4\delta^2KN-2N(1+\log(1/\delta))}-M e^{-8\delta^2KN}.$$
Thus uniformly small errors at all positive orders force at least order $\log(1/\epsilon)$ distinct atoms for a pure point law in $I$, with the other data fixed.

## Why it works

CHECKED. Pad the atom list to $N$ by repetitions or dummy roots in $I$ and use
$$Q(x)=x\prod_i(x-x_i)^2(1-(x-z)^2)^{2KN}.$$
Outside $I$ the last factor is at most $e^{-8\delta^2KN}$. On the central interval it is at least $e^{-4\delta^2KN}$. Jensen bounds the mean product from below since the mean of $\log|x-x_i|$ is smallest for $x_i=z$, giving $\log\delta-1$. Polynomial coefficient norms multiply submultiplicatively. Choose $K$ fixed so the second term is at most half the first for every $N$.

## Limits

Use $x=e^{-s}$ to convert Laplace data. This cannot distinguish multiplicities or a continuous component. The paper's stronger particle count uses a different min–max argument with flipped intervals. I did not verify its scaling-limit input.

## Tried on

- Yang–Mills mass gap (2026-12-26) · ARGUED · Untested falsifier for a proposed sparse low-energy fit. After vacuum subtraction use several Euclidean times of a fixed probe and try to exclude a prescribed number of visible levels. A missing density floor or errors larger than the displayed tolerance kill the test. This cannot exclude a hidden lighter sector.
