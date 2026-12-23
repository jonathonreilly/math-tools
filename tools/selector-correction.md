---
name: Simultaneous cancellation by a spare character
does: Makes a family of signed tests vanish exactly with a common multiplier close to one in mean.
use_when: Multiplication by one of many orthogonal signs can move the offending terms into a fixed small subspace.
kind: algebraic
field: Harmonic analysis and proof complexity
status: proved
checked: Reader checked the projection argument and norm loss by hand. The application to safe assignments was not formalized here.
source: Generic selectors and corrected expectation https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000176-lovasz-schrijver-exponential-length/tex/safe.tex#L31-L75
found: 2026-12-22
---

## Statement

PROVED · Abstract form of the projection step. On a finite probability space let \(\chi_1,\ldots,\chi_N\) be orthonormal real signs, \(G\) an event and \(V\) a fixed \(D\)-dimensional real subspace. Suppose that for every \(i\) and every test \(h\) from a family \(\mathcal H_i\), \(1_G\chi_i h\in V\). For uniform \(i\), except with probability at most \(D/(N t^2)\), there is one real \(\gamma_i\) supported on \(G\) such that
\[
\mathbb E[\gamma_i h]=0\ (h\in\mathcal H_i),\qquad
\mathbb E|\gamma_i-1|\le\Pr(G^c)+t,\qquad t>0.
\]

## Why it works

CHECKED · Let \(P\) project onto \(V\). Summing over an orthonormal basis of \(V\) gives \(\sum_i\|P\chi_i\|_2^2\le D\). Take \(\gamma_i=1_G\chi_i(\chi_i-P\chi_i)\). Orthogonality gives exact cancellation. On \(G\) the absolute error is \(|P\chi_i|\). Cauchy–Schwarz and Markov give the bound. In the note low Fourier degrees of unsafe terms vanish. Multiplication by the character of all selected coordinates complements their remaining supports, fitting them into a subspace chosen before the selector.

## Limits

CHECKED · The space cannot be chosen after seeing \(i\). Taking \(V_i=\mathrm{span}(\chi_i)\) would admit \(h=1\), which cannot be annihilated at mean error below one. The correction can be negative and need not preserve positivity of a general quadratic form.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, untested. Try canceling signed truncation terms in a finite center-character expansion. Kill this if the Walsh signs lose orthogonality under the proposed measure or the correction destroys reflection positivity. Haar orthogonality by itself does not give Wilson orthogonality.
