---
name: Reading anonymous graph edges with occupation residues
does: Recover an entire rooted graph orbit from collective number filters and hopping.
use_when: Local addresses are unavailable but exact products of collective oscillator words are measurable.
kind: construction
field: Quantum system identification
status: proved
checked: CHECKED by Codex on the noncommuting tag cancellation, orthogonality and zero-label case. Bounded pulse limits not verified.
source: https://hexagonmath.org/2612.07500v1 — Reconstruction from root words, root tag lemma and occupation shell subsection · [TeX 06](../work/06.txt) lines 167, 240
found: 2026-12-27
---

## Statement

PROVED. Consider \(n\ge1\) interior bosonic sites with simple undirected hopping \(H=J\sum_{u\sim v}(a_u^*a_v+a_v^*a_u)+D\), counting edges once, \(J\ne0\) real and \(D\) diagonal in occupation. Let \(b_0\) sum annihilators over neighbors of an additional root. Given vacuum word expectations with collective polynomial sums \(\sum f(n_v)\), \(b=\sum a_v,b_0\), their adjoints, products and commutation by \(H\), one can test any proposed rooted isomorphism class.

## Why it works

Label by \(m_i=3i,\ 0\le i<n\), \(M=\sum m_i\). Let \(C_t\) count sites with number \(t\) using Lagrange interpolation on \(0,\ldots,M+1\). Then \(P=\prod C_{m_i}\) on total \(M\) selects assignments of all labels, and \(P(b^*)^M|0\rangle\) gives equal amplitudes. For \(i<j\), put
\(K=[C_{m_j-1},[C_{m_i+1},H]]/J\).
Then \(PK^*KP/((m_i+1)m_j)\) reads the corresponding edge. For root edges use \([C_{m_i+1},b_0^*]\) instead of \(K\), dividing by \(m_i+1\). CHECKED. Residues one and two identify both changed sites, so outputs from different assignments are orthogonal. Creation works even on label zero. Multiply the bits or their shell complements and take the normalized expectation. It is zero off the orbit and \(|\mathrm{Aut}_r|/n!\) on it.

CHECKED. To get products inside a Lie algebra with an auxiliary oscillator \(a\) commuting with \(X,Y\), use \([a^2X,a^*Y]-[aX,a^*aY]=aXY\). The two \(a^*a^2[X,Y]\) terms cancel.

## Limits

The polynomial counters are valid only on bounded sectors. The shell costs \(3n(n-1)/2\) excitations. Individual addresses are never recovered.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED, untested. Try labels separated by more than the spin change of a fundamental loop. If gauge projection leaves interfering recouplings with indistinguishable output labels, the Boolean test fails. High-spin cost already limits trace applications.
