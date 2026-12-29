---
name: Orbit size and orbit divisibility before specialization
does: Obstruct specialization by exhausting the integer budget or reducing orbit counts modulo a prime.
use_when: A single label survives reduction while competing labels occur in long conjugacy classes.
kind: algebraic
field: Four-manifold topology
status: proved
checked: CHECKED the size and congruence arguments and the two torsion-free descents by hand (assistant)
source: https://mathpreprints.org/NHHRQ.RHBSD/v1.pdf Theorem 6.7 steps 1–3, pp. 25–26 · Prior library source at https://mathpreprints.org/TNDGG.ZFBHK/ v1 §5.4 Theorem 5.8 pp. 22–24
found: 2026-12-26
---

## Statement

PROVED in the separation argument, in the following abstract form. Let $O$ be a DVR of characteristic zero with fraction field $K$, residue field $k$ and uniformizer $\pi$. In a torsion-free $O$-module $M$ take $z,v$ with $z\in\pi M$ and $v\notin\pi M$. Let a family of scalar coordinates separate points on a subspace of $M\otimes K$ containing both elements, with all coordinates of $v$ equal to one. Use a finite Galois set $A$ with a distinguished fixed label $a_0$, all other orbits of size $>N$ for an integer $N\ge1$.

It is impossible that in **each** coordinate the value on $z$ be $m_{a_0}/N$, where the coordinate's nonnegative integer weights $m_a$ are orbit-constant and sum to $N$.

**Divisibility variant.** **PROVED** as the final obstruction, with the following sufficient hypotheses. Let \(O\) be a discrete valuation ring of characteristic zero and residue characteristic \(\ell\), \(W\) a torsion-free \(O\)-module and \(e_\omega\) a finite list with \(\sum e_\omega\ne0\) modulo the maximal ideal. Suppose \(y\in W\) over the fraction field equals \(\sum_\omega (m_{\omega,0}/d)e_\omega\) with \(d\) integral prime to \(\ell\). For each \(\omega\), integer counts \(m_{\omega,\xi}\) on a finite label set sum to \(d\) and are constant on group orbits. Label zero is fixed and every other orbit size is divisible by \(\ell\). Then \(y\) cannot be the image of a class vanishing after reduction under a map commuting with reduction.

## Why it works

CHECKED. One positive weight outside $a_0$ spends more than the whole budget. Thus every coordinate equals one. The equality $z=v$ over $K$ descends since the kernel of localization is torsion. Reduction gives a contradiction.

CITED in step 1. The collision lemma supplies integral weights for $N=2^{4d+1}$ after separate charge bookkeeping. The library's collision-idempotents entry covers quantization. This step uses it to exclude a map. A donor prime with $\ell\mid(p-1)/2$ gives an orbit divisible by $\ell>N$ if the real cyclotomic degree survives at $\ell$. An extension of degree prime to $\ell$ cannot remove that factor by the tower law.

**Divisibility variant.** **CHECKED.** Sum over orbits to get \(m_{\omega,0}\equiv d\bmod\ell\). The coefficients thus lie in \(O\) and reduce to one. Torsion-freeness lifts the equality from the fraction field, so reduction gives the nonzero sum.

**PROVED** in the application, one keeps individual charges in separated colors until after collisions. Projecting to zero first discards pairs of opposite charges. **CITED** a multilinear profile lemma supplies the integrality of the weighted readings. Vanishing in the preceding degree over the residue field controls torsion by the coefficient exact sequence.

## Limits

Equality at orbit size $N$ permits weight one on that orbit. A torsion summand can disappear after localization and survive reduction. I did not check the topology, sewing maps, collision lemma or integral comparison that supply the hypotheses.

**Divisibility variant.** The denominator and torsion conditions really matter. I did not verify the skein construction, good reduction choices or imported profile lemma. This is a portable obstruction once such data exist.

CHECKED. Size alone gives equality even when the denominator is divisible by the residue characteristic. Divisibility permits signed counts when the denominator is a unit. Both statements require separate arithmetic input.

## Tried on

- Yang–Mills mass gap (2026-12-26) · ARGUED · No direct use seen. Wilson spectral weights vary continuously. First test whether they lie on any fixed rational grid before attempting conjugacy counting. Untested.
- Smooth four-dimensional Poincaré problem (2026-12-26) — **ARGUED, untested.** A candidate sphere would need distinguishable integral profiles before any orbit argument applies.
