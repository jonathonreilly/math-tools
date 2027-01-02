---
name: Killing degree-two classes by a doubled multiplication map
does: Recover the pullback by every integer on an abelian scheme from the two signs and annihilate normalized torsion.
use_when: A cube can be tested on its coordinate faces but division by two or invertibility of the torsion order is unavailable.
kind: algebraic
field: Flat cohomology
status: proved
checked: CHECKED by hand, finite differences and the factor two
source: https://arxiv.org/pdf/2612.35676v1 pp. 16–18 Proposition 6.9 and Corollaries 6.11–12
found: 2026-12-26
---

## Statement

PROVED ([§6](https://arxiv.org/pdf/2612.35676v1#page=16)). Over any scheme \(S\), let \(A/S\) be an abelian scheme, \(M=\mu_d\) for \(d\ge1\) or \(\mathbb G_m\), and \(y\in H^2_{\rm fppf}(A,M)\) have zero pullback under the identity section. Then for all integers \(k\)
\[
 [k]^*y=\tfrac{k(k+1)}2 y+\tfrac{k(k-1)}2[-1]^*y .
\]
In particular \([2m]^*y=0\) if \(my=0\), \(m>0\). The two halves denote integers.

## Why it works

PROVED. Restriction on a triple product of abelian schemes to the three pairwise faces detects degree two. For \(\mu_d\), project away the third factor. Rigidity (Lemma 6.8) detects the relative degree-two part on a face. The section detects the base part. The remaining normalized degree-one class with coefficients in the third dual's \(d\)-torsion splits across the first two factors (Lemma 6.4). For \(\mathbb G_m\) the paper uses the Picard splitting and formal completion with the inverse-limit correction, not a torsion assumption on all classes.

CHECKED by hand. On \(A^3\) take the alternating sum of pullbacks by the eight partial addition maps. It restricts to zero on every face. Pull back its vanishing by \(([j],[1],[1])\). With \(f(j)=[j]^*y\) this gives \(f(j+2)-2f(j+1)+f(j)=f(2)-2f(1)\). At \(j=-1\) the right side is \(y+[-1]^*y\). Solve the recurrence from \(f(0)=0,f(1)=y\). At \(2m\) both coefficients are multiples of \(m\). I did not rebuild formal rigidity or completion.

## Limits

A constant class pulled from \(S\) survives. For even \(m\), the coefficient \(m(m-1)/2\) need not be divisible by \(m\). The formula alone gives no general replacement by \(m\).

## Tried on

- Brauer representability on abelian torsors (2026-12-26) — PROVED in Proposition 7.4. After making the torsor \(2m\)-divisible this kills the relative class locally. A Picard torsor and a further base cover handle the other Leray terms.
- Yang–Mills (2026-12-26) — ARGUED no use seen. Torus holonomies do not supply an abelian scheme law for noncommuting fields.
