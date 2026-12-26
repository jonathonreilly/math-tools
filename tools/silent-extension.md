---
name: An invisible shift for disjoint sampling
does: Reduce the centered operator norm in an incidence bound by adding a transition that the tested event cannot see.
use_when: Failed small sets have no successful extensions but do have many successful disjoint partners.
kind: bound
field: Extremal set theory
status: proved
checked: Codex derived both multipliers and checked the centering cost by hand.
source: https://arxiv.org/pdf/2612.40513#page=13 Lemma 3.2 and §3.4, pp. 13–14
found: 2026-12-26
---

## Statement

**PROVED.** Use uniform probability on each layer of an \(M\)-set, \(2\le k\le M/2\). Let \(U\) average over one-point extensions from layer \(k-1\) to layer \(k\), and \(P\) over disjoint \(k\)-sets from layer \(k\). For indicators \(f,h\) on these respective layers with means \(b,g\), assume \(\langle f,Uh\rangle=0\). For any \(w\ge0\),
\[
 \langle f,UPh\rangle\le(1+w)bg+
 \max\{\sqrt{\xi_1}|w+\pi_1|,\sqrt{\xi_2}(w+\pi_2)\}
 \sqrt{b(1-b)g(1-g)},
\]
where \(\pi_i=(-1)^i k^{\underline i}/(M-k)^{\underline i}\) uses falling powers and \(\xi_i=(1-i/k)(1-i/(M-k+1))\). \(UP\) samples uniformly among disjoint partners of the small set.

## Why it works

**CHECKED.** Replace \(UP\) by \(U(P+wI)\) inside the pairing. On functions spanned by containment of \(i\)-sets modulo lower degrees, inclusion-exclusion gives \(\pi_i\). For \(U^*U\), delete then add uniformly. The chance of containing a fixed \(i\)-set after this is \(1-i/k+i/[k(M-k+1)]\) if it was present, and \((k-i+1)/[k(M-k+1)]\) if one point was missing. Subtract \(i\) times the second from the first to obtain \(\xi_i\). Self-adjointness splits the nested spans orthogonally. Both \(\xi_i\) and \(|\pi_i|\) decrease weakly. Cauchy–Schwarz now costs just the displayed maximum after removing constants.

## Limits

Choose \(w\) to minimize the entire right side, testing zero and the intersection of the falling and rising lines. Canceling the linear mode completely can overpay in the mean. At \(M=2k\) the absolute disjoint multipliers do not decay. With leakage \(e=\langle f,Uh\rangle\), subtract \(we\) when returning to the original pairing. No audit of the paper's finite case tables.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, open only as a comparison device. On replicated sheets look for an averaging move with zero pairing between two forbidden boundary types. Check its first nonconstant eigenvalue against the gluing move. Strictly positive weights on every pair defeat the zero-pairing premise. A fixed-layer calculation alone cannot distinguish U(1).
- Erdős matching problem (2026-12-26) — untested for cross-dependent layers with both disjointness and shadow constraints.
