---
name: Random exponents and injective quotient charging
does: Bound the number of incident cuts by polynomial degree even when multiple sign changes cancel.
use_when: A product hides even crossings and summing separate estimates for its quotients is too costly.
kind: counting
field: Discrete geometry
status: proved
checked: Codex checked the likelihood ratio, tie-breaking injection and all three numerical charges.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000217-hypercube-slicing-lower-bound/hypercube-slicing-lower-bound.pdf (§3, pp. 5–7, Lemmas 3.1–3.2 and Theorem 1.1)
found: 2026-12-22
---

## Statement

**PROVED.** For \(m\ge1\) affine hyperplanes in \(\mathbb R^n,\ n\ge3\), some vertex of the binary cube has at most \(49m\lceil\log_2(64m)\rceil\) incident edges with endpoints strictly on opposite sides of at least one plane. If every edge is so cut then \(m\ge n/(49\lceil\log_2 n\rceil)\).

## Why it works

**CHECKED.** Perturb offsets to avoid vertices without losing strict crossings. Write \(\ell_g\) for signed linear expressions, \(A=\lceil\log_2(64m)\rceil\), and \(P_k=\prod\ell_g^{k_g}\). Draw independent exponents in \(0,\ldots,A\) with masses \(2^{-A}\) at zero and \(2^{j-1-A}\) at \(j>0\). Given \(k\), sample \(x\) proportionally to \(P_k(x)^2\). All exponents are positive with probability at least \(63/64\), and decrementing one loses at most a factor two in prior probability.

For bit \(i\), let \(I_i(P)=\|P-P^{\rm flip}\|_2^2/\|P\|_2^2\), and \(w_g\) its coefficient in \(\ell_g\). A sign change costs probability at most \(\mathbb E I_i/2\) by pairing endpoints. On a hidden crossing with positive exponents decrement a crossing factor chosen from the edge only. This injects into sign changes. If every \(|w_g|\|P_{k-e_g}\|_2<\sqrt8\|P_k\|_2\), the mass ratio is at most 16 since \(|\ell_g(x)|<|w_g|\).

Otherwise choose the least maximizer of \(|w_g|\|P_{k-e_g}\|_2\). For \(P=P_{k-e_g}\), the two endpoints' absolute distances sum to at least \(|w_g|\), giving \(|\langle P,P^{\rm flip}\rangle|\le 2\|P_k\|\|P\|/|w_g|\). Thus \(I_i(P)\ge2-\sqrt2>4/7\). Two distinct preimages of \(u\) would force
\(\|P_{u+e_g-e_h}\|\|P_{u+e_h-e_g}\|<\|P_u\|^2\)
by multiplying the maximality tests, one strict by tie-breaking. Cauchy–Schwarz contradicts this since the two polynomials multiply to \(P_u^2\).

The two charges total \((17/2+7/2)\mathbb E I_i\). Parseval gives \(\sum I_i\le4mA\), and \(48\cdot64/63<49\).

## Limits

The witness is highly biased. This gives no estimate for a typical vertex. The factor \(\log m\) keeps all exponents positive simultaneously. I did not check the circuit applications.

## Tried on

- **Yang–Mills (2026-12-22), ARGUED, untested.** Try the injective charging step for several signed local factors on a common positive reference measure. A summed influence bound uniform in cutoff is the first test. Merely finding one favorable configuration says nothing about its Gibbs mass.
- **Linear lower bound for hypercube slicing (2026-12-22), ARGUED, open in the note.** Seek a correlated exponent law with bounded expected total degree and enough decrement partners. Test collisions and boundary mass together.
