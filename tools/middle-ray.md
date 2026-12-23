---
name: A linear functional as one homogeneous middle coefficient
does: Turn a linear functional on a rectangular polynomial space into a fixed coefficient whose evaluations need only samples on one line.
use_when: The evaluator can rescale its input cheaply but cannot sum a full tensor grid.
kind: algebraic
field: Polynomial interpolation
status: proved
checked: Codex supplied a direct proof with fewer sample points and no power-of-two condition
source: Note 000078 [§10, Lemma 10.1, p. 17, imported there from a companion paper](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000078-key-agreement-against-log-depth/key-agreement-against-log-depth.pdf)
found: 2026-12-22
---

## Statement

**CITED** by the listed note for powers of two $m\le b$ and $2mb$ samples. **CHECKED** directly as follows. Let $m,b\ge1$, $D=m(b-1)$, and choose $2D+1$ distinct scalars $z_j$ in a field $K$. For any linear functional $\phi$ on the polynomials $g$ of individual degrees $<b$, there is a linear construction of a homogeneous form $H_g$ of degree $D$ with
$$[t_1^{b-1}\cdots t_m^{b-1}]H_g=\phi(g).$$
For each $x\in K^m$ its value is a fixed linear combination of the $g(z_j x)$.

## Why it works

Let $a=(b-1,\ldots,b-1)$ and $P(t)=\sum_{0\le\alpha\le a}\phi(t^\alpha)t^{a-\alpha}$. Take the degree-$D$ homogeneous part of $P g$. In the middle coefficient every exponent has exactly one partner. To evaluate at $x$, interpolate the degree-$\le2D$ univariate polynomial $P(zx)g(zx)$ and take its $z^D$ coefficient. Explicitly the weight on $g(z_jx)$ is $P(z_jx)[z^D]\prod_{i\ne j}\frac{z-z_i}{z_j-z_i}$.

## Limits

The weights may depend on $x$ and evaluating $P$ can cost as much as the original sum. This identity says nothing about floating-point stability or the cost of extracting the middle coefficient. The companion proof and the separate exponent-splitting claim were not verified.

## Tried on

- **Yang–Mills (2026-12-22) — ARGUED, untested.** One could encode a Haar functional on a finite polynomial truncation of a plaquette expression. First check whether radial evaluations stay meaningful off the group and whether constructing $P$ or the tail estimate already needs the missing partition function. No uniform gain seen.
