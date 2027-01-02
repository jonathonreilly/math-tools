---
name: Filling Hamming layers with a positive resolvent
does: Spread Fourier-positive mass across every intermediate Hamming layer without increasing any Fourier coefficient.
use_when: A test has a low first moment and an exceptionally cheap transform but leaves holes in its weight profile.
kind: construction
field: Discrete harmonic analysis
status: proved
checked: CHECKED by Codex by recomputing the truncated linear test and transform multiplier
source: https://hexagonmath.org/2612.09478v1 §7.1–7.2 p. 11, Lemmas 10–11
found: 2026-12-29
---

## Statement

PROVED for the chosen parameters. CHECKED generalization. On the n-fold product of the four-element group \(\mathbb F_2^2\), \(n\ge1\), let A be Hamming adjacency joining words differing in exactly one position, \(D=(3nI-A)/4\), w Hamming weight. Use the orthonormal character transform U with each nonzero frequency on one site taking values +1 on two letters and −1 on the others. Let a be a radial probability with \(Ua\ge0,\ E_a w\le\eta n,\ 0\le\eta<\beta\le3/4\). Solve \((I+4nD)b=a\). Then b is a radial probability with \(0\le Ub\le Ua\), and for every integer \(\beta n\le i\le3n/4\),
\[
 \sum_{w(x)=i}b(x)\ge\frac{1-\eta/\beta}{10n^2}.
\]

## Why it works

The multiplier is \(1/(1+4nw)\). At a negative minimum Db is nonpositive, impossible. Constants and Hamming symmetries are preserved. Test against \(\phi=(n+w){\bf1}_{w\le i}\). Below i all neighbors lie within the truncation and \(Dw=w-3n/4\). Thus \((I+4nD)\phi\le0\) there, and also above i. At i its value is at most \(2n(1+3n^2)\le10n^3\). Self-adjointness and Markov's inequality give \(\langle b,(I+4nD)\phi\rangle=\langle a,\phi\rangle\ge n(1-\eta/\beta)\).

The source first squares a normalized Fourier transform of a nonnegative function c with \(Ac\ge(3-4\eta)nc\), taking \(a=(Uc)^2/\|c\|_2^2\). Transform positivity for a and \((\eta n-w)a\) then follows by convolution. A thin shell makes \(\|Ua\|_1=2^na(0)\le 2^{-n}|\mathrm{supp}\,c|\).

## Limits

No lower bound past the mean layer \(3n/4\) is provided. The source uses a separate mixture there. I did not replay the exact sign checks for the final distance bounds.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED. Untested. A positive resolvent on spin labels would need a layer function with a signed drift and an order-preserving transform. Check both properties for the first fusion step. A lower bound vanishing as the number of lattice links grows cannot itself pay a fixed trace budget.
