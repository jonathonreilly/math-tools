---
name: Midpoint cancellation on parallel intervals
does: Bound two endpoint quadrature defects by a single directional derivative cost and a weight mismatch.
use_when: Two sources can be sliced into intervals whose centers are unrelated.
kind: bound
field: Elliptic systems and potential theory
status: proved
checked: CHECKED by Codex by pairing the signed overlap density. Generalized here to even decreasing kernels.
source: https://github.com/openai/math/blob/25d68c071b/preprints/The-Subcritical-Henon-Lane-Emden-Conjecture-September-24-2026/paper.pdf §4, weighted interval comparison, §5.3
found: 2026-12-22
---

## Statement

**PROVED** For $n\ge3$, $\lambda>0$, let $K(h)=c_n(\lambda^2+h^2)^{(2-n)/2}$, $c_n>0$, and $h=s-s'$. For nonempty open intervals $I,J$ and weights $a,b\ge0$, require each interval with positive weight to be bounded. Write $K_I$ for the average of $K(s-s')$ at the two $s$ endpoints, $K_J$ for the analogous $s'$ average, omitting zero-weight terms. Then, integrating each side over $I\times J$,
\[
 \int(a+b)K
 \le\int\left[aK_I+bK_J+|a-b|K+
 (n-2)\min(a,b)\frac{h^2}{\lambda^2+h^2}K\right].
\]
**CHECKED** More generally, for any nonnegative even locally absolutely continuous function $K$ nonincreasing on the positive axis replace $(n-2)h^2 K/(\lambda^2+h^2)$ by $-hK'(h)$.

## Why it works

**CHECKED** With two positive weights, integrate by parts in each interval about its midpoint. Writing $d=m_I-m_J$ gives
\[
 \int(2K-K_I-K_J)=\int -hK'(h)+d\int K'(h).
\]
The density of $h$ is $\rho(h)=|I\cap(J+h)|$, a nonincreasing function of $|h-d|$. For $h>0$, $d(\rho(h)-\rho(-h))\ge0$. The derivative is odd and nonpositive on the right, so the last term is nonpositive. Multiply by the smaller weight and bound the leftover defect by its bulk integral. If a weight vanishes the unsubtracted inequality holds pointwise. This avoids any subtraction of infinite quantities.

## Limits

Midpoint symmetry without unimodality is insufficient. An increasing or signed kernel can reverse the sign. For a singular kernel one must justify the diagonal separately. The derivative bound may be large even if the endpoint defect is small.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22).** For a positive spectral mixture of $e^{-E|t|}$, the cost becomes the mixture of $E|t|e^{-E|t|}$. **CHECKED** A zero-energy component costs zero and has zero quadrature defect. Thus the estimate alone cannot remove slow mass. The same argument applies to U(1). No direct transfer.
- **ARGUED · Fractional Lane–Emden systems (2026-12-22), open.** A Riesz potential with power $\alpha-n$, $0<\alpha<n$, gives factor $n-\alpha$ on separated lines. Check the localized virial identity at the diagonal before using the layer argument.
