---
name: Odd cancellation cycles on a prescribed tensor support
does: Rule out a coefficient lift by balancing ratios of two-term equations on the support torus.
use_when: An identity has many zero target entries with exactly two nonzero contributions.
kind: algebraic
field: Bilinear complexity
status: proved
checked: Codex checked the field argument by hand. Lean kernel checked AT47 active terms and exponent cancellation in work/Checks.lean.
source: https://doi.org/10.5281/zenodo.25646888 §2 and Appendix A, pp. 2–3, Lemma 2 and the AT47 table
found: 2026-12-26
---

## Statement

PROVED. Fix a support, so every active variable \(X_i\) is nonzero in a field. For identities \(X^{a_r}+X^{b_r}=0\) with integer exponent vectors, any integers \(q_r\) with \(\sum q_r(a_r-b_r)=0\) and odd \(\sum q_r\) exclude every characteristic except two. More generally, in characteristic different from two, collect equal monomials and pivot whenever a row is \(rX^a+sX^b=0,\ |r|=|s|\in\{1,2\}\) and \(h=a-b\) has \(h_p=\pm1\). Substitute
\[
 X_p=(-s/r)\prod_{\ell\ne p} X_\ell^{-h_p h_\ell}.
\]
A resulting singleton \(\pm2 X^u=0\) is impossible.

## Why it works

CHECKED. The first test multiplies signed ratios. The second divides by a unit, and inversion preserves the sign. To find certificates, form the integer kernel of the matrix of differences, test parity on a lattice basis, then try pivots if needed.

For a \(4\times4\) multiplication scheme use zero-based row-major \(i,j,k\) for the two entries and output. Row \(256i+16j+k\) contains products \(a_{ti}b_{tj}c_{tk}\) and has target one exactly if \(i\bmod4=\lfloor j/4\rfloor\) and \(k=4\lfloor i/4\rfloor+j\bmod4\). On the supplied AT47 masks the nine rows in the Lean file have zero target and exactly the indicated two products. The order in each pair incorporates inversion. Sorting the two lists of 27 labels gives equality. The third mask uses transposed indices.

## Limits

Only this finite check was run. The field implication is by hand. I did not verify the other four lists, the characteristic-two construction or the transcription from the earlier paper into the deposited masks. Permitting a zero or a basis change can remove the obstruction.

## Tried on

- Yang–Mills (2026-12-26) ARGUED. No direct gap use. An exact signed tensor ansatz could be tested for inconsistent sign gauges before any norm estimate.
- Complex rank of \(4\times4\) matrix multiplication (2026-12-26) CHECKED for the specified AT47 support only. A different pattern needs a fresh certificate.
