---
name: Second moments from one-sided stationary jumps
does: Control squared displacement by a single directional bound and marginal spread.
use_when: A coupling preserves a law but may make long jumps in one direction.
kind: bound
field: Probability and Boolean analysis
status: proved
checked: CHECKED by Codex — rederived the signed-square certificate and tested the scaling on a directed cycle.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Average-Sensitivity-of-Polynomial-Threshold-Functions-September-25-2026/main.pdf §2, coupling lemma
found: 2026-12-26
---

## Statement

**PROVED.** Let real \(U,V\) have the same law, with mean \(m\) and finite standard deviation \(\sigma\). Suppose \(V-U\le a\) almost surely for a constant \(a\ge0\). Then
\[
  \mathbb E (U-V)^2 \le 8a\sigma .
\]
No invariance under swapping the two coordinates is needed.

## Why it works

**CHECKED.** Center both variables. Write \(F(t)=t|t|\). For \(x\le y\),
\[
 (y-x)^2/2\le F(y)-F(x)\le(y-x)(|x|+|y|).
\]
On the same half-line use difference of squares. Across zero use \(x^2+y^2\ge (y-x)^2/2\). Now \(\mathbb E(F(V)-F(U))=0\) in centered coordinates, so the expected absolute increment is twice its expected positive part. Only that part pays the jump bound. This gives the stronger right side \(8a\,\mathbb E|U-m|\), then Cauchy–Schwarz gives the statement.

**CHECKED extension.** The same proof with the positive jump left inside the expectation gives \(8\sigma\|(V-U)_+\|_2\) without the pointwise cap. This is useful for a small exceptional set only if its second moment is controlled.

## Limits

**CHECKED.** Take \(U\) uniform on \(0,\ldots,k-1\), \(V=U+1\bmod k\), \(k\ge2\). The squared cost averages to \(k-1\) at \(a=1\). A bound of order \(a^2\) alone fails. If laws differ, the uncancelled signed-square drift must be paid.

## Tried on

- **ARGUED — SU(2) Wilson theory (2026-12-26), failed for a reversible scalar jump.** On a stationary reversible transfer chain the pair is exchangeable. A hard one-sided cap then holds in both directions already. An oriented cyclic transport of representation labels could avoid this test, but its marginal identity and a cutoff-uniform spread would have to be proved. This upper increment estimate alone has the wrong direction for a Poincaré lower bound.
- **ARGUED — Sharp Boolean threshold sensitivity (2026-12-26), open as a refinement.** Optimize the cost for the symmetric binomial marginals in the companion grading argument. The cyclic example cautions against estimating both jump directions with the same cap.
