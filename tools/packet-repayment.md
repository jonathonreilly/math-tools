---
name: Charging coherent concentration to a finite information layer
does: Combine total and pointwise mass estimates so the number of compatible hidden states cancels and persistent excess growth consumes a bounded entropy budget.
use_when: A positive representation exists for compatible labels but replacing the original superposition by absolute values loses a power at each scale.
kind: multiscale
field: Oscillatory integrals and information theory
status: proved
checked: CHECKED by Codex, chain rules, sign of incoming information and finite iteration
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Bochner-Riesz-Multipliers-in-Three-Dimensions-September-24-2026/Bochner-Riesz-Multipliers-in-Three-Dimensions-September-24-2026.pdf §11, packet coherence through backward iteration
found: 2026-12-26
---

## Statement

**PROVED** Finite entropy step of §11, in one fixed class. Use logarithms to any common base \(>1\). Let \(Q\) be a function of finite \(Z\), and let \(C\) be determined by both \(Q\) and a label \(D\). Given the endpoint sample, choose \(T\) uniformly among \(N_Q\ge1\) candidates depending only on \(Q\). Suppose \(H(Q\mid T,C)\le a,\ H(Z\mid T,D)\le b\), and positive masses \(m_z\) satisfy
\[
 \sum_{z\mapsto q}m_z\le A N_q m,\qquad m_z\le B N_q m
\]
for constants \(m,A,B>0\). Then
\[
 H(Z)+\tfrac12 H(Z\mid D)+\tfrac32 E\log m_Z
 \le H(T)+\tfrac12 H(T\mid D)+H(C\mid T)+\tfrac32\log m
       +\log A+\tfrac12\log B+a+b/2.
\]
This version isolates the proved step from the packet geometry.

## Why it works

**CHECKED** Set \(U=E\log N_Q\). Both \(H(T\mid Z)\) and \(H(T\mid Z,D)\) equal \(U\). Thus \(H(Z)\le H(T)-U+H(C\mid T)+a+H(Z\mid Q)\), and \(H(Z\mid D)\le H(T\mid D)-U+b\). Conditional log-sum pays \(H(Z\mid Q)+E\log m_Z\le U+\log(Am)\), and the pointwise cap pays the other half. All \(U\) terms cancel.

**PROVED** The paper obtains the cap by sorting velocities into normal bins. For a single bin, tangential integration by parts makes the Gram matrix summable in tangent separation, using a definite mixed phase derivative. Cauchy–Schwarz across bins costs their count. In base \(1/\epsilon\), resolving \(d=1,2\) directions through depth \(h\) gives \(\log B=k-dh+\text{errors}\), where the number of bins is at most \(\epsilon^{-k}\) up to losses. The resulting \(k\) is regularized into a conditional probability ceiling for the next cut.

## Limits

**CHECKED** A shared fine label \(W\) at coarse label \(F\) supplies
\(I(T;D\mid F)\ge H(W\mid F)-H(W\mid D,F)-H(W\mid T,F)\). Include the class in \(F\) and average under the preserved endpoint law. Do not assume a prior ceiling holds separately in each class. **PROVED** After the paper's geometric and classical estimates, each backward cut gives \(k_{\rm out}\ge k_{\rm in}+(4b_q-2\gamma)h-e\), \(k_{\rm out}\le2h+e\). Choose finitely many cuts \(r(4b_q-2\gamma)>2\) before shrinking errors. I did not audit the selection of that chain, uniform tails or the full positive transport theorem.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) · Untested. For two consecutive slab decompositions use boundary representation labels as \(Q\) and intermediate fusion channels as candidates. First derive total and single-channel squared return estimates under one law and test whether both cuts recover a common multiplicity label. If each cut needs a fresh independent label, the gain cannot accumulate. A cutoff power loss in the physical observable also kills this use.
