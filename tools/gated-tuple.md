---
name: Common support from a hidden tuple with selection
does: Lower-bound the size of an adaptively chosen set by deleting a whole hidden tuple from a reference experiment.
use_when: A list must contain several latent samples but observations were selected using those very samples.
kind: comparison
field: Probability and Ramsey theory
status: proved
checked: CHECKED by Codex by integration and a selective reporting example.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-hypercube-Ramsey-number-has-linear-order-September-23-2026/paper.pdf §3, gated posterior comparison and §4, bias versus purity, tuple deletion
found: 2026-12-26
---

## Statement

**PROVED (combined form).** Condition on earlier information. Draw \(Z\) from any prior \(\pi\) on \([N]^k,\ k\ge1\), with \(\max\pi\le(e^w/N)^k\). Let \(F_z(t)\) be the data density **including** success of a required test, and assume \(F_z(t)>0\) implies \(z\in S(t)^k\). For a probability density \(Q\) independent of the candidate, assume \(F_z(t)\le e^s Q(t)\) for every candidate, with all densities on a common measure. Then for \(0<\epsilon<1\),
\[
 \Pr\big(\text{success and } |S(T)|<N e^{-w-s/k}\epsilon^{1/k}\big)\le\epsilon.
\]
Writing \(m=\sum_z\pi(z)F_z\), except on data with joint successful mass at most \(\epsilon\), the posterior is bounded by \(e^s\pi/\epsilon\).

## Why it works

Delete all requirements tied to this tuple when constructing \(Q\). If one of at most \(R\) rules might be selected, average their tuple-free reference laws, paying \(\log R\) in \(s\). Recompute the actual selection for each \(z\) in \(F_z\). The successful data with \(m<\epsilon Q\) cost at most \(\epsilon\). Else divide by \(m\) and sum the posterior over \(S(t)^k\). Equivalently \(m(t)\le e^s Q(t)\pi(S(t)^k)\). The \(k\)-th root amortizes the cost of selecting the rule. When averaging posterior expectations back, multiplying by \(m\) restores the original success indicator.

## Limits

**CHECKED.** If \(Z\) is a fair bit, \(T\) constant, and success requires \(Z=0\), the posterior on success is a point mass. Freezing the observed decision for both candidate bits falsely restores the uniform prior. The exceptional bound is joint. Conditional on success it can cost \(\epsilon/\Pr(\text{success})\). I did not check every regime of the cube embedding.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26), open.** Use one boundary-independent reference for observations on the opposite slice, recomputing retained sets at each starting slice. A one-sided posterior cap alone gives poor constants. The [two-sided version](gated-slab.md) uses the actual and reference discarded masses. Test first for a conserved label that splits the two slice laws.
