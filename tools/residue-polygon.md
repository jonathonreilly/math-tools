---
name: Extracting a weight window with two residue tests
does: Certify detectable signed mass by random splitting and coefficient extraction in a regular polygon.
use_when: Signs cancel across distant count levels but low-degree tests can read residues of two partial counts.
kind: bound
field: Boolean analysis and complex analysis
status: proved
checked: I checked the complex sign optimization and the coefficient argument for arbitrary weights.
source: https://arxiv.org/pdf/2612.35847v1 §§5.3–5.4, Lemmas 5.7–5.9 and proof of Theorem 5.11
found: 2026-12-26
---

## Statement

**PROVED** (window step, also with nonuniform inputs). For any probability law on \(m\) bits, \(W=|x|\), real sign \(s(x)=(-1)^{h(W)}\), dyadic \(q\ge4\), \(R=\cos(\pi/q)\), and \(I\) any \(q\) consecutive integers, some polynomial \(P\) over \(\mathbb F_2\) of degree at most \(2(q-1)\) has
\[
 |\mathbb E s(x)(-1)^{P(x)}|\ge\sum_{w\in I}\Pr(W=w)R^w.
\]
**CHECKED extension.** For any real integrable \(s\), replace \(\Pr(W=w)\) by \(|\mathbb E[s\,1_{W=w}]|\). The same proof works without independence of the input bits.

## Why it works

**CHECKED.** For any subset \(A\), arbitrary sign tables on \((|x_A|,|x_{A^c}|)\bmod q\) cost at most \(2(q-1)\) degrees. Indeed the elementary symmetric functions of orders \(2^j<q\) read binary digits by expanding \((1+t)^W\) in characteristic two. Optimizing signs gives the sum of absolute signed cell masses, which also dominates any complex table of modulus at most one.

Take \(\zeta=e^{2\pi i/q}\), independent inclusion probability \(p\) for \(A\), and table \(u_{a+b\bmod q}\zeta^a\) with unit \(u_r\). Averaging at fixed \(x\) gives \(u_{W\bmod q}z^W\), \(z=1-p+p\zeta\). For \(H_r(z)=\mathbb E[s1_{W\equiv r}z^W]\), optimize \(u\) to bound \(\sum_r|H_r|\) by the best correlation on that edge. Rotations give the other edges. Apply maximum modulus to each fixed linear combination, then optimize again inside. Integrate the coefficient formula on \(|z|=R\), extracting at most one weight per residue.

## Limits

**CHECKED.** The direction is a lower bound on a best test. The price \(R^w\) is severe for \(w\gg q^2\). It neither gives an upper bound on a signed sum nor controls a prescribed test.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), open as a diagnostic.** For a real signed expansion grouped by binary support, normalize by total variation and take \(W\) to be support size. A proposed bound uniform over all low-degree sign insertions must dominate every displayed window. Test the first winding window and its variation normalization. Discard the test if the proposed estimate concerns only the untwisted sum or the factor \(R^D\) makes it vacuous.
