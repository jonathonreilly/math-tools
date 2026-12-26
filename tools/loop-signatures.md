---
name: Transport of signed heights by separation vectors
does: Matching only loops that separate two test pairs transfers mixed height moments with a quantified exceptional-set error.
use_when: A coupling transports topology with orientation ambiguity and gives poor control of small loops.
kind: comparison
field: Planar loop ensembles
status: proved
checked: Codex, checked the exact moment polynomial and necessity of multiplicity by hand
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Conformal-Limits-of-Critical-Square-Lattice-Random-Cluster-Interfaces-October-5-2026/paper.pdf §16 · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Conformal-Limits-of-Critical-Square-Lattice-Random-Cluster-Interfaces-October-5-2026/build/sections/rotation-repair.tex#L385 | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Gaussian-free-field-limit-of-the-balanced-six-vertex-model-with-variance-multiplier-1-over-arcsin-c-over-2-September-23-2026/The-Gaussian-free-field-limit-of-the-balanced-six-vertex-model-with-variance-multiplier-1-over-arcsin-c-over-2-September-23-2026.pdf Appendix A · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Gaussian-free-field-limit-of-the-balanced-six-vertex-model-with-variance-multiplier-1-over-arcsin-c-over-2-September-23-2026/build/sections/09-endpoint-rotation.tex#L406
found: 2026-12-22
---

## Statement

**PROVED.** Take \(k\) pairs \((u_i,u'_i)\) of points off Jordan loops. Assume finitely many loops separate each pair almost surely. Define \(D_i(L)=1_{\mathrm{int}L}(u'_i)-1_{\mathrm{int}L}(u_i)\), \(X_i=\sum_L\epsilon_L D_i(L)\) with independent fair signs conditionally on the loops. For two coupled ensembles assume that except on an event of probability \(\delta\), loops with at least two nonzero coordinates are matched bijectively preserving the vector \(D\) up to a sign per loop. If the numbers of such loops in the two samples have \(L^{2k}\) norms at most \(B\), then the expectations of \(\prod_i X_i\) differ by at most \(2B^k\sqrt\delta\), provided the products are integrable. If endpoints in distinct slots are at distance at least \(d>0\), only loops of diameter at least \(d\) need matching.

## Why it works

**CHECKED.** In the sign average each label must occur evenly often. Equivalently sum over even-block partitions and injective assignments of loops to blocks, multiplying the entries in each slot. This is unchanged by a common sign on each loop, and bounded by the relevant count to power \(k\). Apply Cauchy–Schwarz on the exceptional event. A contributing loop encloses two separated endpoints and its convex hull has its diameter. For \(k=2\), duplicating a loop with vector \((1,1)\) changes the answer from one to two, despite identical sets of vectors.

## Limits

The bound concerns the conditional polynomials. Single-slot loops may still affect absolute integrability. The paper uses **CITED** homotopy transport around nearby marked points. It checks the partner is large by finding two separated enclosed marks before transferring back to the actual endpoints. I did not verify the construction of that coupling or the uniform moment estimates.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), no direct use.** An independent sign description of flux after conditioning would be needed. A plaquette parity constraint coupling the signs defeats the even-block calculation. Even matching moments of a few observables would leave the partition ratio open.
- **ARGUED · Double-dimer loop convergence (2026-12-22), untested.** Test whether a coupling transports winding signatures with multiplicity in a punctured domain. Loss of a second loop in one homotopy class already fails the second moment.
