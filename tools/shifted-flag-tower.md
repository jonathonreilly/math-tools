---
name: Shifted flag tower for Schubert positivity
does: Realize a coefficient extraction with missing Vandermonde factors as the pushforward of an effective class.
use_when: At each extraction the interacting earlier indices form a final interval.
kind: algebraic
field: Algebraic combinatorics
status: proved
checked: Codex checked the bundle ranks, cancellation and filtration in the generalized tower
source: https://arxiv.org/abs/2612.35056 §§3.4 and 4.1–4.4, Lemma 4.2 and (18)–(20), pp. 8–13
found: 2026-12-22
---

## Statement

PROVED for the paper's permutation parameters. CHECKED extension by the same argument. Let \(m\ge1\) and let \(b_j,\lambda_j\) be nondecreasing nonnegative integers with \(\lambda_j<j,\ f_j=b_j+1+\lambda_j-j\ge0\). Let \(a_j\ge0\) be nonincreasing integers, with \(1\le j\le m\) throughout. Start with \(\prod_{j=1}^m\prod_{p=1}^{a_j}(x_p+z_j)\). For \(j=m,m-1,\ldots,1\), replace each \(z_j^h\) linearly over the remaining variables by
\[
 [t^{h-f_j}]\frac{\prod_{\lambda_j<i<j}(1-tz_i)}
 {\prod_{k=1}^{b_j+1}(1-tu_k)}
\]
with coefficient zero when \(h-f_j<0\). The output is a nonnegative integer combination of products of ordinary Schubert polynomials in \(x,u\) separately.

## Why it works

Use two tautological flags \(U,E\) in a large \(\mathbb C^N\) with variables first Chern classes of dual successive lines. Start with \(W_0=0\). In \(E_{b_m+1}\otimes\mathbb C[s]/s^m\), extend \(W_{j-1}\) by a line inside \(B_j=E_{b_j+1}\oplus sW_{\lambda_j}\). CHECKED. Nesting puts \(W_{j-1}\) inside \(B_j\), and earlier spaces have degree at most \(j-2\) before the shift. The quotient has rank \(f_j+1\). Its reciprocal Chern polynomial is the displayed fraction since the shifted space cancels the first \(\lambda_j\) lines. Thus projective integration gives the replacement with \(z_j=c_1((W_j/W_{j-1})^*)\).

The sum \(\sum_j U_{a_j}\otimes W_j\) gains exactly \(U_{a_j}\otimes(W_j/W_{j-1})\) at stage \(j\). Its dual is globally generated and has the starting product as top Chern class. CITED effectivity, proper pushforward and intersection with general dual Schubert cycles give positivity. Take \(N>\max(a_1,b_m+1)+\sum a_j\) so the polynomial fits the flag monomial basis.

## Limits

Arbitrary deleted factors may not be nested. I did not verify the full exchange-equation induction identifying a stationary weight with the input.

## Tried on

- ARGUED — Yang–Mills (2026-12-22), no identified nested flag formula for the signed character contractions.
- ARGUED — Schubert structure constants, open application to a positive combinatorial rule. Test for a tower with such interval cancellations before trying to count its fibers. Geometric effectivity alone supplies no combinatorial rule.
