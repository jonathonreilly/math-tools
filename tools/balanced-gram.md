---
name: Balanced products from a chain of positive moments
does: Turn an endpoint discrepancy into a discrepancy in a product of at most four factors whose signed frequencies nearly cancel.
use_when: A positive truncated moment functional is available but a realizing distribution is not.
kind: rigidity
field: Moment problems
status: proved
checked: CHECKED here by retaining the complex increment term and deriving the normalized witness bound. Scale schedule not audited.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-quasipolynomial-time-trace-reconstruction-October-5-2026/uniform-trace-reconstruction.pdf §3 Gram chaining and balanced product lemma, §5 correct-prefix slack
found: 2026-12-22
---

## Statement

PROVED · In a complex Hilbert space with inner product linear in the first argument let \(v_0,\ldots,v_J\), \(J\ge1\), satisfy \(\|v_0\|=1\), \(|\|v_i\|^2-1|\le\xi\) and \(|\langle v_i,v_{i-1}\rangle-1|\le\xi\) at every applicable index. Then
\[
 |\langle v_J,v_0\rangle-1|\le2J^2\xi.
\]

CHECKED · In the paper's application take a Hermitian functional \(L(1)=1\) on polynomial products with \([L(P_i\overline{P_j})]\succeq0\). Fix a point \(x\). Take \(P_0=1\), \(P_J=A(\lambda)\) and each interior \(P_i=A(t_i)\overline{A(t'_i)}\). Their signed frequencies \(0,t_i-t_i',\lambda\) change by at most \(b\) per step. Suppose \(\min_i|P_i(x)|\ge a>0\). If \(|L(P_J)-P_J(x)|=\delta>0\), some diagonal or neighboring product \(G=P_i\overline{P_j}\) of total absolute **net** frequency at most \(b\) satisfies
\[
 |L(G)-G(x)|\ge \frac{a^2\delta}{2J^2|P_J(x)|}.
\]

## Why it works

CHECKED · In the Gram space use \(v_i=P_i/P_i(x)\). If every product error is at most \(E\), the normalized errors are at most \(E/a^2\). For \(h_i=v_i-v_{i-1}\), \(\|h_i\|\le2\sqrt{\xi}\) but also \(|\langle h_i,v_{i-1}\rangle|\le2\xi\). Expanding against \(v_0-v_{i-1}\) adds at most \(4(i-1)\xi\). Sum to obtain the displayed bound without losing a square root.

PROVED · [Cauchy pairing](cauchy-pairing.md) supplies the interior frequency differences. Either a squared modulus already detects error, or \(|L(A)-A(x)|\le2|A(x)|+\sqrt E\) by positivity, giving the necessary denominator lower bounds from large discrepancies. For correct binary prefixes, mixing a small weight of uniform independent remaining signs into the true moments inserts that weight times the identity in the square-free sign moment matrix. This supplies strict positivity for rational feasibility.

## Limits

Control of the real part alone cannot propagate a complex phase at this rate. For \(v_1=e^{i\theta}v_0\), the real defect is quadratic while the complex defect is linear. Degree must cover all required products. Arbitrarily small \(a\) ruins the bound.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · A possible veto for gauge-invariant loop moment relaxations. Build a chain of normalized nearby smeared loops, bound adjacent complex products by reflection positivity plus separate estimates, and look for an endpoint mismatch. Kill if denominators vanish on the chosen reference or if \(J^2\xi\) grows with resolution. Untested. This does not control spectral multiplicity.
