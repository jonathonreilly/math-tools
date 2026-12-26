---
name: Small mass in a singular velocity majorant
does: Turn small input mass into small normalized hard-sphere gain uniformly up to a velocity axis.
use_when: A Gaussian envelope has a nonintegrable restriction to some collision planes although it is integrable in velocity.
kind: bound
field: Kinetic theory
status: proved
checked: CHECKED by Codex by deriving the disk average, shell exponent and compact near-diagonal cost.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Nonuniqueness-with-local-conservation-for-the-hard-sphere-Boltzmann-equation-October-5-2026/paper.pdf §§3.2, 3.5–3.6, slicing, quadratic and small-mass estimates (03-kernel.tex)
found: 2026-12-22
---

## Statement

PROVED. Write $v=(\bar v,v_3)\in\mathbb R^2\times\mathbb R$, $1<q<2$, $W(v)=1+|\bar v|^{-q}$ and $H=e^{-|v|^2}(1+|v|^2)^{-50}W$. Define the symmetric gain
$$
 P(f,g)(v)=2\int f(p)\int_{(v-p)^\perp}g(v+k)\frac{dA(k)}{|v-p|}\,dp .
$$
For fixed $B<\infty$, $B\ge0$, and every $\epsilon>0$ there is $C_{B,\epsilon,q}<\infty$ such that $0\le j\le BH$ implies
$$
 P(H,j)(v)\le H(v)(\epsilon+C_{B,\epsilon,q}\|j\|_1)\quad\text{a.e.}
$$
A reusable intermediate bound replaces $f(p)dp$ by a product of a probability mixture of centered uniform transverse disks (including radius zero) and any axial probability. With $g=W$, $|k|\le R$, $R\ge1$, and $v_3+k_3$ in an interval of length $0<l\le2R$, the resulting gain divided by $W(v)$ is $\le C_q(Rl+R^{q-1}l^{2-q})$ for $\bar v\ne0$.

## Why it works

CHECKED. At fixed $k_3$ a transverse line integral at distance $b$ from the origin costs $C_q |b|^{1-q}$ for the singular part. Here $b$ is the absolute value of an affine function of $k_3$ with intercept $\hat n\cdot\bar v$, $n=\bar v-\bar p$. Splitting at slope $|\hat n\cdot\bar v|/(2R)$ bounds the axial integral by $C_q R^{q-1}l^{2-q}|\hat n\cdot\bar v|^{1-q}$. Averaging $(1+|\hat n\cdot\widehat{\bar v}|^{1-q})/|n|$ over a disk costs $O(1/|\bar v|)$. For disk radius $d>|\bar v|/2$ use polar coordinates in $|n|<3d$, otherwise the angle stays away from a right angle.

By symmetry keep $|v+k|\ge|v|/2$ in the quadratic gain. On a dyadic shell $|p|+|k|\asymp R$ the Gaussian quotient is $e^{-|p+k|^2}$. Either $|p|$ or $|p+k|$ is comparable to $R$. Disk mixture mass $O(R^3)$ times slice cost $O(R^2)$ then costs $O(R^{5-100})$. On bounded shells a large transverse or axial output gives a reciprocal large divisor in the plane integral. Delete high speeds, then input axes of width $\delta$ at cost $O(\delta^{2-q})$ with speeds fixed. On the remaining compact set put $j$ outside by symmetry. The $1/|v-p|$ kernel costs $O(\rho^2)$ within $\rho$ and $O(\|j\|_1/\rho)$ elsewhere.

## Limits

The order bound is fixed first. Constants need not be uniform as $B$ increases or $q$ approaches either endpoint. A single arbitrary transverse atom translated off zero is outside the disk hypothesis. I did not check the whole nonlinear continuation.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. A small exceptional Haar mass needs a uniform integrability bound after conditioning. An approximate identity concentrating on that same set immediately defeats the unweighted version.
