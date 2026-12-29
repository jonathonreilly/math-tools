---
name: Rational weights isolating a cyclic signature
does: Extract one conjugate pair of character signatures from signatures of rational symmetric forms.
use_when: Only rational pairings can be glued, but a twisted signature must be compared across fillings.
kind: comparison
field: Four-manifold topology
status: proved
checked: CHECKED by Codex by rational approximation of a Fourier sign pattern and by eliminating the closed-cover term
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/casson-gordon-slice.html §5, RD 2.1, rational weights through final subtraction
found: 2026-12-28
---

## Statement

CITED weight lemma used in the paper's PROVED comparison. Let \(T^n=1\) act on a finite rational vector space preserving a symmetric rational form \(B\). Fix the orbit \(J=\{j,-j\}\) in \(\mathbb Z/n\), counting it once if the residues coincide. Let \(V_J\) be the real subspace with complex modes in \(J\) (mode \(j\) has eigenvalue \(e^{2\pi i j/n}\)). There is a rational unit \(w=\sum a_h t^h\) modulo \(t^n-1\), with \(a_h=a_{-h}\), depending only on \(n,J\), for which
\[
 \mathrm{sig}\,B(\cdot,w(T)\cdot)=\mathrm{sig}\,B-2\,\mathrm{sig}(B|_{V_J}).
\]
The regular circulant with weight \(w\) has signature \(n-2|J|\). For a nonreal pair the real signature of the pair is twice the Hermitian signature on one character, using \(B_\mathbb C(x,\bar y)\).

## Why it works

CHECKED reconstruction. Invert the finite Fourier transform of the function equal to \(-1\) on \(J\) and \(+1\) elsewhere. Its coefficients are real and even. Round symmetrically to rationals with error \(<1/(2n)\) each. Every Fourier value retains its sign and is nonzero, giving a rational unit. Distinct real mode pairs are orthogonal by invariance, and the weight multiplies each by a real scalar of the selected sign. This even works with a radical.

For the application suppose the closed cover has signature \(P\), weighted signature \(P_w\) satisfying \(nP_w=(n-2|J|)P\), and additivity over the cut pieces. If \(r'\) positive pieces and \(r\) reversed pieces give per-character signatures \(s_J,s'_J\), then \(r's_J-rs'_J=P/n\). Subtract the trivial-character equation to compare the two defects. For \(n=3\) the regular test \(w=2(1+t+t^2)/3-1\) gives signs \(+,-,-\), hence signature \(-1\).

## Limits

Rational **signs** suffice even when a rational projector onto the pair does not exist. The free smooth action identity above and additivity are CITED geometric inputs, not consequences of the weight lemma. RD 2.1 specializes away from exceptional roots, including \(\pm1\). Values at jumps need the averaged convention. I did not check the topological realization or the distinct slice-disc argument of §7.

## Tried on

- Yang–Mills (2026-12-28), ARGUED, failed for size control. A sign flip isolates a center sector of a finite pairing, but changing its positive eigenvalues preserves inertia and can change the trace arbitrarily. The two order-two characters each have multiplicity one in the regular representation.
- Slice–ribbon conjecture (2026-12-28), ARGUED. Twisted signatures can screen candidate slice examples, but a necessary condition shared by all slice knots cannot by itself distinguish ribbon discs. No such separation claimed.
