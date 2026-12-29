---
name: Resumming weakly decaying cosine products
does: Evaluates the tail of a conjugate-pair cosine product by fifteen geometric sums with a uniform eighth-order error.
use_when: A characteristic function contains a mode very close to the unit circle and direct truncation loses more than the available margin.
kind: computation-to-proof
field: Harmonic analysis and validated computation
status: proved
checked: CHECKED by Codex — derived the remainder and reproduced the finite fixed-point sums and tail budgets in a local integer implementation. Rounding propagation is not formally verified.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Arithmetic-classification-and-non-Pisot-singularity-for-Bernoulli-convolutions-October-3-2026/paper.pdf §6 and Appendix A, geometric moments and analytic remainder
found: 2026-12-27
---

## Statement

PROVED. Let $a,U\in\mathbb C$, $|a|<1$, and $2\pi |U|\le b\le0.11$. Put $z_n=\pi(Ua^n+\overline{Ua^n})$ and $P=\prod_{n\ge0}\cos z_n$. For $d=2,4,6$ set
$$\mu_d=\sum_{j=0}^d\binom dj\operatorname{Re}
\frac{U^j\overline U^{d-j}}{1-a^j\bar a^{d-j}},\qquad
H=\frac{\pi^2\mu_2}{2}+\frac{\pi^4\mu_4}{12}+\frac{\pi^6\mu_6}{45}.$$
Then $P>0$ and
$$|-\log P-H|,\quad |P-e^{-H}|\ \le\ \frac{b^8}{10(1-|a|^8)}.$$
For a pair of shifted fields with coefficients $u_A a^m$ and $\sigma u_B a^{m+k}$ plus conjugates, begin the tail at $m=h$, set $U=a^h(u_A+\sigma u_Ba^k)$ and check the smallness bound on this combined amplitude before summing.

## Why it works

CHECKED. Expanding the even powers and summing first in $n$ gives $\sum z_n^d=\pi^d\mu_d$. For $y=z^2\le.0121$ write $v=1-\cos z$ and $v_0=y/2-y^2/24+y^3/720$. The remainder $|v-v_0|\le y^4/40320$. In $v+v^2/2+v^3/3$ the replacement costs less than $.00004y^4$ for $y>0$. The omitted logarithm tail is at most $v^4/[4(1-v)]\le.016y^4$. The polynomial in $v_0$ through cubic order in $y$ is $y/2+y^2/12+y^3/45$ and the sum of absolute higher coefficients is below $.03$. This leaves slack in $0.1z^8$. Sum geometrically and use the unit Lipschitz bound of $e^{-x}$ on $x\ge0$.

PROVED application. The inverse of the weakly expanding root has modulus below $.9999$. At $b=.11$ the bound is below $3\cdot10^{-6}$. Thus 100 positive-index terms before the tail already suffice for the weak pair, with other modes estimated separately. CHECKED. The [local arithmetic audit](../work/degree31.py) uses monomial evaluation at the tabulated centers, reconstructs the arrays, and matches 753 nonzero rows and the three aggregate sums in the [log](../work/degree31.log). It also reproduces the finite products for [Walsh restriction](walsh-gram.md).

## Limits

Near resonance the divisors can be as small as $1-|a|^d$. Absolute errors in their inputs need explicit propagation. This estimate does not apply to a tail containing large angles or an undamped unit root. Matching the manuscript's rounded integers checks consistency of that computation, leaving the passage to exact moments as a separate analytic argument.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED · No direct use seen. Independent signs with geometric phase coefficients are missing. A collection of transfer eigenvalues close to one alone supplies no product of cosines.
- Singularity for further non-Pisot Bernoulli convolutions (2026-12-27) · ARGUED · Try summing all weak conjugate modes at once by the multinomial theorem. Check the eighth-power budget against the margin over the extra expanding volume before searching for a predictor. Open.
