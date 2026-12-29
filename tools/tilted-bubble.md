---
name: Four external weights in a bubble inequality
does: Lower-bound a connected four-point transform by four pair transforms divided by a finite sum of tilted bubbles.
use_when: A positive intersection second-moment bound is available and external legs are approaching poles.
kind: bound
field: Euclidean field theory
status: proved
checked: CHECKED by Codex by counting cross-selections, canceling cube volumes and specializing to zero tilt
source: https://hexagonmath.org/2612.07019v1 §4, integrated four-row lemma and strict bound proposition
found: 2026-12-26
---

## Statement

PROVED from a CITED current inequality. Let \(G\ge0\) be even on \(\mathbb R^3\), and \(D\ge0\) a translation-invariant four-point density. For any bounded compactly supported nonnegative \(w,f_i\), put \(F_i=G*f_i\), \(H_{ij}=F_i(u)F_j(v)+F_i(v)F_j(u)\). Assume for a set \(P\) of two distinct pairings
\[
(\int w\prod_i F_i)^2\le D(f_1,f_2,f_3,f_4)
\sum_{ij|kl\in P}\int w(u)w(v)G(u-v)^2 H_{ij}H_{kl}\,du\,dv .
\]
Here \(D(f_1,\dots,f_4)\) integrates against the product of the tests. Write \(L(a),B(a)\) for integrals of \(G,G^2\) against \(e^{a\cdot x}\). For real vectors \(\sum_i q_i=0\), assume all displayed transforms are finite with \(L(q_i)>0\). Then with \(x_4=0\)
\[
\int D(x_1,x_2,x_3,0)e^{\sum q_i\cdot x_i}\prod_{i=1}^3dx_i
\ \ge\ \frac{\prod_i L(q_i)}{\sum_{ij|kl\in P}\sum_{s\in\{i,j\},\,t\in\{k,l\}}B(q_s+q_t)} .
\]
Use the density on differences to define the pinned integral.

## Why it works

CHECKED. Put \(w=1_C,\ f_i=w e^{q_i\cdot x}\) on growing cubes. Upper-bound each convolution by \(L(q_i)e^{q_i\cdot u}\). Inside the cube trimmed by a fixed radius use the same lower bound with truncated \(L\). Divide by volume before sending the trimming radius to infinity. The left side contributes two volumes. The right contributes one from the common translation and one from the common origin of \(u,v\). The two choices per pair leave one bubble in \(u-v\). Cancel one product of transforms. At zero tilt the denominator is \(8B(0)\).

## Limits

PROVED application uses \(D=-U_4/2\) and opposite pairs of external momenta approaching mass \(m\), with every pair sum strictly below \(2m\). One needs convergence of squared lattice pairs without a contact term. I did not check the analytic continuation to the physical scattering region.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct gap use. Even the model singularity \(G(x)\sim |x|^{-2}\) in four dimensions gives a logarithmically divergent local bubble. A renormalized positive inequality would be needed.
