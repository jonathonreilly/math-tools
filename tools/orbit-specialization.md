---
name: Orbit divisibility before specialization
does: Force an integral class to survive reduction by counting all nonexceptional labels in divisible orbits.
use_when: A characteristic-zero profile has bounded denominators and an incompatible vanishing in the residue field.
kind: algebraic
field: Smooth four-manifolds
status: proved
checked: CHECKED by Codex by deriving the congruence and the torsion requirement
source: https://mathpreprints.org/TNDGG.ZFBHK/ v1 §5.4 Theorem 5.8 pp. 22–24
found: 2026-12-26
---

## Statement

**PROVED** as the final obstruction, with the following sufficient hypotheses. Let \(O\) be a discrete valuation ring of characteristic zero and residue characteristic \(\ell\), \(W\) a torsion-free \(O\)-module and \(e_\omega\) a finite list with \(\sum e_\omega\ne0\) modulo the maximal ideal. Suppose \(y\in W\) over the fraction field equals \(\sum_\omega (m_{\omega,0}/d)e_\omega\) with \(d\) integral prime to \(\ell\). For each \(\omega\), integer counts \(m_{\omega,\xi}\) on a finite label set sum to \(d\) and are constant on group orbits. Label zero is fixed and every other orbit size is divisible by \(\ell\). Then \(y\) cannot be the image of a class vanishing after reduction under a map commuting with reduction.

## Why it works

**CHECKED.** Sum over orbits to get \(m_{\omega,0}\equiv d\bmod\ell\). The coefficients thus lie in \(O\) and reduce to one. Torsion-freeness lifts the equality from the fraction field, so reduction gives the nonzero sum.

**PROVED** in the application, one keeps individual charges in separated colors until after collisions. Projecting to zero first discards pairs of opposite charges. **CITED** a multilinear profile lemma supplies the integrality of the weighted readings. Vanishing in the preceding degree over the residue field controls torsion by the coefficient exact sequence.

## Limits

The denominator and torsion conditions really matter. I did not verify the skein construction, good reduction choices or imported profile lemma. This is a portable obstruction once such data exist.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, no use seen.** The trace is real-valued and has no such integrality. Center-neutral products of oppositely charged factors do warn against projecting too early.
- Smooth four-dimensional Poincaré problem (2026-12-26) — **ARGUED, untested.** A candidate sphere would need distinguishable integral profiles before any orbit argument applies.
