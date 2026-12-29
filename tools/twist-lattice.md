---
name: Realizing quadratic congruences by a two-generator intersection form
does: Generates the full lattice of allowed pairings from a framed rank-two block with one even parameter.
use_when: Characteristic numbers have parity restrictions and an operation attaches a nearly hyperbolic intersection block.
kind: construction
field: Surgery theory
status: proved
checked: CHECKED by Codex the inverse form, congruences and explicit integral generators. Existence of the framed geometric inputs and classification are taken from the paper.
source: https://arxiv.org/pdf/2612.41263 §6.2, Theorem 6.2, Lemma 6.1 and pp. 19–21
found: 2026-12-26
---

## Statement

PROVED (algebraic realization in the proof). Fix \(r\ge1\). On a free rank-two lattice use Gram matrix
\(Q=\left(\begin{smallmatrix}\mu&1\\1&0\end{smallmatrix}\right)\),
with \(\mu\in\mathbb Z\). On the dual use the inverse form. In dual coordinates let
\(\alpha_i=(0,c_i)\), \(b=(2\lambda+\mu,A)\), with \(c\in\mathbb Z^r,\lambda\in\mathbb Z,\ A\in2\mathbb Z\).
Allow signed sums of the data from independently chosen blocks. The attainable triples
\[
 (b^2,\ (b\alpha_i+\alpha_i^2)_i,\ (\alpha_i\alpha_j)_{i,j})
\]
are exactly \(8\mathbb Z\oplus 2\mathbb Z^r\oplus\mathrm{Sym}_r(\mathbb Z)\), with the last notation meaning symmetric matrices with integral entries.

## Why it works

CHECKED. The inverse has rows \((0,1),(1,-\mu)\). Thus the three components are
\[
 A(4\lambda+2\mu-A\mu),\quad
 (2\lambda+\mu-A\mu)c_i-\mu c_i^2,\quad -\mu cc^t .
\]
The first is divisible by eight since \(A=2a\) and \(a(1-a)\) is even. The second uses \(c_i(1-c_i)\) even. For the unit generators choose \((A,\lambda,\mu,c)\) as follows.

* \((2,1,0,0)\) gives the first eight.
* \((0,1,0,e_i)\) gives just the second two in coordinate \(i\).
* \((0,0,-1,c)\) with binary \(c\) gives only \(cc^t\). Use singletons, then pairs minus both singletons to isolate the off-diagonal ones without dividing by two.

PROVED in the paper. A disk bundle glued into a mapping-torus filling supplies the block modulo its radical. The coordinates index products of degree-two classes. Bundle Euler and Pontryagin numbers, Hopf coefficients and the framing furnish the parameters. The paper uses compositions of twists to add the numbers.

## Limits

A restricted set of \(c\)'s can leave a proper sublattice. One needs independent variation and inverses, and lifts must annihilate the radical. This calculation alone gives no existence theorem for attachments in another dimension.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no use for the gap. Integral generation of sectors supplies no bound on the Wilson weight of a representative or on sector multiplicities.
