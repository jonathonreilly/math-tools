---
name: Analytic displacement of rare pins around an insertion
does: Extends a vanishing reflected matrix element to surrounding obstacles by individually normalized one-sided moves.
use_when: Reflection positivity controls a separated insertion but boundary events surround it and their probabilities shrink with the mesh.
kind: local-to-global
field: Random fields and reflection positivity
status: proved
checked: CHECKED by Codex by the squared normalization, the holomorphic domain and the projection geometry. Gap closure and model-specific uniform moments not independently verified.
source: https://github.com/openai/math/blob/25d68c071b/preprints/The-Gaussian-free-field-limit-of-integer-Lipschitz-heights-with-two-arc-boundary-data-October-6-2026/paper.pdf §7, normalized reflection, analytic translation and separated gaps | https://github.com/openai/math/blob/25d68c071b/preprints/Gaussian-free-field-limits-of-weighted-integer-Lipschitz-heights-October-6-2026/paper.pdf §5, separated insertion
found: 2026-12-22
---

## Statement

**PROVED.** In a family of translation-invariant reflection-positive laws, suppose a normal lattice step \(\tau_\delta\to0\) induces a positive self-adjoint contraction \(S_\delta\). Two groups of localized factors have a fixed strictly positive projection gap along that normal. Translate the entire higher group by \(t\) steps in physical units (\(t\in\tau_\delta\mathbb Z\)). Divide the expectation by the product of the individual obstacle probabilities \(p_i>0\). Assume the following for either side after reflecting it into the positive half-space, also after reducing the gap by a small fixed amount.

- Each side is \(A\,1_P/\prod p_i\) for its joint pin event \(P\). Reflection preserves individual probabilities, \(\Pr(P\cap\vartheta P)\le C\prod p_i^2\), and \(E[|A\,\vartheta A|\mid P\cap\vartheta P]\le C\) when the conditioning event has positive probability.
- Translation is represented by powers of \(S_\delta\) across the gap, and these bounds hold uniformly for the placements used.

If the normalized expectation tends to zero for every rounded sequence approaching any point of an open interval of positive \(t\), it tends to zero at \(t=0\). This conclusion iterates over finitely many moves if each has an open range and the assumptions hold along the converging placements.

## Why it works

**CHECKED.** The reflected squared norm has exactly the numerator \(E[1_{P\cap\vartheta P}\overline{\vartheta A}A]\). The probability estimate cancels the **square** of the small denominator. Start the moving side at displacement \(-\eta_\delta\to-\eta<0\) still inside the gap. The two bounded vectors give
\[
 f_\delta(z)=\langle A_\delta,S_\delta^{(z+\eta_\delta)/\tau_\delta}B_\delta\rangle .
\]
Set the power to zero on the kernel. The functions are bounded holomorphic on \(\Re z>-\eta/2\) eventually. Subsequence compactness and the identity theorem force every limit to vanish. The initial backstep makes zero interior.

**PROVED application.** For a central insertion \(K\), use vertical normal \(e\) and normals \(u,u'\) at \(\pm60^\circ\) to \(e\). Top and bottom groups are vertically extreme. Among the remaining groups, right and left lie strictly above and below \(K\) in \(u\)-projection. Move top up and bottom down far enough to join right and left in that order. Move top-right along \(u\), bottom-left along \(-u\), then bottom-left along \(u'\). Since \(u\cdot u'=-1/2,\ e\cdot u=e\cdot u'=1/2\), the last group can become extreme in \(u'\) before its final move. All factors now lie above \(K\). Reflection Cauchy–Schwarz applies if the insertion has vanishing reflected norm. Undo moves in reverse order. For integer relative offsets use the integral of \(e^{is(t_i-t_1)}\) against uniform \(s\) to project onto equality, after carrying the balanced phase factors with their pins.

## Limits

This propagates a zero limit. It supplies no uniform smallness rate for a nonzero target. The reflected norm is different from ordinary variance. Rigid translation of an arbitrary subset across another factor is unjustified. [Rare-pin comparison](rare-pin-comparison.md) and conditional moment bounds must survive all intermediate clearances.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, open.** Test whether a *spectrally filtered* word has a zero reflected norm against separated local words and bounded normalized side norms. First test the reflected joint-to-product ratio for the proposed boundary constraints across a fixed physical collar. Growth with the cutoff defeats this use. Axial reflections alone do not license the triangular moves.
