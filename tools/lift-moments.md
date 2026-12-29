---
name: Conditional square functions for rational Fourier lifts
does: Bound every fixed even moment after retaining arbitrary complete squarefree denominator classes.
use_when: A signed lift from an interval to independent residues has no useful pointwise bound and will later be restricted on fibers.
kind: bound
field: Harmonic analysis
status: proved
checked: Codex checked the conditional Parseval estimate, overlap recursion and transversal loss by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-power-saving-for-square-difference-free-sets-September-24-2026/paper.pdf (§5, uniform moments of Fourier lifts) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-power-saving-for-square-difference-free-sets-September-24-2026/build/sections/lifts.tex#L68-L338
found: 2026-12-28
---

## Statement

PROVED. For finite primes \(\mathcal P\), \(Q\ge1\), a consecutive integer interval \(I\) of length \(N\ge10Q^6\), and \(f:I\to\mathbb C\), set \(q_B=\prod_{p\in B}p\). On the uniform product of \(\mathbb F_p\), identify \(z\) with its Chinese remainder class. For \(\xi\in\mathbb Q/\mathbb Z\) write \(q(\xi)\) for its reduced denominator, \(e(t)=e^{2\pi it}\). Put
\[
 f_B(z)=\sum_{q(\xi)=q_B}e(z\xi)N^{-1}\sum_{x\in I} f(x)e(-x\xi).
\]
For every subfamily \(\mathcal F\) of supports with \(q_B\le Q\), integer \(r\ge1,\epsilon>0\),
\[
 \left\|\sum_{B\in\mathcal F}f_B\right\|_{2r}
 \le 2\|f\|_\infty(u+1)A_r^u
 \le C_{r,\epsilon}\|f\|_\infty Q^\epsilon,
\]
where \(u=\max\{|B|:q_B\le Q\}\) and
\(A_r=2e\,[(2r)!/(2^r r!)]^{1/(2r)}2^{(r+3)/4}\), with \(e\) here Euler's number.

## Why it works

Normalize \(\|f\|_\infty\le1\). For any fixed \(z_J,\ q_J\le Q\),
\(\sum_{B\supset J}\mathbb E(|f_B|^2\mid z_J)\ll4^{|J|}\), including equality of supports. Conditional Parseval separates the remaining denominators. Summing the fixed nonzero characters inserts \(\prod_{p\in J}(p1_{x=z_p\bmod p}-1)\). Each expanded term is a normalized Fourier vector on a progression of step dividing \(q_J\). Remaining denominators are coprime to that step. Spacing at least \(Q^{-2}\) and at most \(Q^2\) characters give Gram row sum at most \(1+Q^4/(2N')\) on progression length \(N'\ge .9N/Q\). The triangle inequality costs \(2^{|J|}\) before squaring.

Expand the square-function moment, group the final support by intersection with the preceding union, and apply this estimate. With \(u=\max|B|\) allowed, the recursive cost is \(O(2^{(r-1)u}4^u)\). For size \(j\), color primes independently into \(j\) classes. A support is transversal with probability \(j!/j^j\). Replace its function by its mixed difference between two independent copies at its coordinates. Averaging the spare copies recovers it. Random swaps multiply the difference by a product of signs. Iterate the sign moment bound once per color, then expand the \(2^j\) copy choices consistently across supports.

## Limits

CHECKED. The reciprocal transversal probability is at most \(e^j\), so total loss is \(C_r^{1+u}=O_{r,\epsilon}(Q^\epsilon)\) since \(u!\le Q\). This is not uniform in moment order. Partial frequency classes lose the exact progression expansion. Fixing residue coordinates of product \(b\) can cost \(b^{1/(2r)}\) by restriction. No audit of every later truncation.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, untested for a product reference law. Look for the conditional energy bound on spin labels after gauge constraints. Reject if conditioning a few shared links forces the rest, or if the resulting subpower loss survives in the physical estimate.
- Polynomial recurrence (2026-12-28) — PROVED use. Completeness by denominator survives the support grouping required for shorter progressions.
