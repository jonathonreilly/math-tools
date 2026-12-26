---
name: Smoothing powers by hidden chunk counts
does: Amplify a small common part for adjacent powers into large overlap for powers separated by a growing offset.
use_when: Output laws concatenate independently and the internal partition is unobserved.
kind: comparison
field: Probability and trace reconstruction
status: proved
checked: CHECKED here via the adjacent hypergeometric flux and the exact paired residual law. No global scale optimization checked.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/quantitative-lower-bounds-for-trace-reconstruction-September-24-2026/paper.pdf §3 Lifting adjacent-power overlap and paired hiding, §5 nested overlap
found: 2026-12-22
---

## Statement

PROVED · Fix an iid deletion channel on finite words at one deletion rate. Let \(P_j\) be the law of its output on \(w^j\), \(w\) nonempty. If \(k\ge1\) and \(1-\mathrm{TV}(P_k,P_{k+1})\ge\omega\) for \(0<\omega<1/8\), then for all sufficiently large integers \(P\) (absolute lower threshold) and integers \(F\ge C k P/\omega\), \(C\) a sufficiently large absolute constant,
\[
 1-\mathrm{TV}(P_{FP},P_{FP+P})\ge2/3 .
\]
Only independent concatenation and a common postprocessing that erases chunk boundaries are used. Total variation is half the \(L^1\) difference.

## Why it works

PROVED · Write \(g=2\lfloor FP/(2k+1)\rfloor\). Use \(g\) chunks of \(k\) or \(k+1\) copies plus the same tail of \(FP-g(k+1/2)\) copies. Uniformly choose \(m=g/2\) or \(g/2+P\) long chunks. In each chunk split off a common law of mass \(\omega\) with an independent flag, exposing the label on the residual event. Given \(M\) hidden labels, visible long count has mass
\[
 p_m(v)=\binom{g-M}v\binom M{m-v}/\binom gm.
\]
It suffices to compare this count because the visible sites are exchangeable conditional on flags.

CHECKED · Flip one uniform short label. The mass change is the first difference of \(a_v=p_m(v)(g-M-v)/(g-m)\). The sequence \(a_v\) is nonnegative and unimodal by the binomial ratios, so adjacent TV is exactly \(\max a_v\). When \(\omega g/2\le M\le2\omega g\), Stirling at the mode gives \(O((\omega g)^{-1/2})\). There are \(P\) steps, the omitted flags cost \(2e^{-c\omega g}\), and \(\omega g\gtrsim CP^2\).

PROVED · To hide a displacement without changing total length, orient a separated pair as short–long or long–short by a fair bit. Subtract \(\omega^2 U\otimes U\) from each product law when \(\omega U\) is a common part. On that common event the bit is still fair given both outputs. On failure reveal it and use the joint normalized residual. Independent pairs leave a binomial displacement.

## Limits

An extra reported position can reveal the hidden label. Conditioning on later layout success can bias the flags. Revealing original internal word boundaries destroys the construction.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No direct use. Wilson gluing integrates over shared boundaries and does not concatenate independent output laws. A test on a commuting wrapped flux preserved across all slabs would immediately expose the missing hypothesis. Untested.
