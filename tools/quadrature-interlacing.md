---
name: Interlacing by a quarter-turn of the leading phase
does: Convert joint sine and cosine remainder bounds into strict interlacing of successive real polynomials.
use_when: A conjugate pair of singularities dominates but the adjacent phase increment can approach zero.
kind: rigidity
field: Analytic combinatorics
status: proved
checked: CHECKED by hand the root signs, endpoint counts and need for a strict error disk. No formal replay or interval audit.
source: https://hexagonmath.org/2612.09469v1 §§5–6, pp. 10–13, especially (13)–(14) and Lemma 6.1
found: 2026-12-29
---

## Statement

PROVED as used there, stated here in normalized form. Let \(P,Q\) be real with positive leading coefficients, degrees \(d\ge1\) and \(d\) or \(d+1\) respectively, and \(Q(0)>0\). Let \(t_0<\dots<t_{d-1}<0\) be all roots of \(P\), simple. At each \(t_i\), take positive \(A,B\), angle \(0<\theta<\pi\), and \((d-i-1)\pi<\phi<(d-i)\pi\). With pointwise errors \(e,f\ge0\) suppose
\[
 |P/A-\cos\phi|\le e,\qquad
 |(Q/B-\cos\theta\,P/A)/\sin\theta+\sin\phi|\le f,\qquad e^2+f^2<1 .
\]
Then \(Q\) has one simple root per consecutive gap and one in \((t_{d-1},0)\), plus one left of \(t_0\) if its degree is \(d+1\).

## Why it works

CHECKED. At a root, \(|\sin\phi|\ge\sqrt{1-e^2}>f\). Thus \(Q(t_i)\) has sign \((-1)^{d-i}\). The two endpoint signs and degree account for every root. PROVED in §6.1, subtract the normalized integrands before bounding the cut error. For leading terms \(\cos(\phi+\theta)\) and \(\cos\phi\) this leaves precisely \(-\sin\theta\sin\phi\). Cancellation of the common remainder matters as \(\theta\to0\).

## Limits

Phase strips must already be certified, including the last root. Separate pointwise remainders may blow up upon division by the sine. Equality in the disk test permits a shared root. The paper-specific envelope constants and small-degree certificates were not rechecked.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, no present use. A positive transfer spectrum supplies decaying real powers without the conjugate oscillation required here.
