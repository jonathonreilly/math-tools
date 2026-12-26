---
name: Exponential suppression from an activation inequality
does: Bound the total pressure of newly added tests by the entropy budget of their predecessors and the surplus on active pieces.
use_when: A differentiable convex pressure assigns nonnegative marginal degrees to many competing affine tests.
kind: bound
field: Analytic number theory
status: conditional
checked: Codex checked the entropy optimization, common baseline and zero-degree cases. The arithmetic activation inequality is an input.
source: "[Activation inequality and pressure budget](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/build/main.tex#L6000-L6050) · [New sensor corollary](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/build/main.tex#L6172-L6203)"
found: 2026-12-26
---

## Statement

PROVED reduction. For a finite list of new tests take nonnegative masses $k_i$ (sums of the derivatives on their active pieces), sizes $D_i>0$, costs $h_i\in\mathbb R$ and lower gains $\Gamma_i$ valid on every active piece. Suppose old tests have budget $U\ge0$ and a single comparison gives, in natural logs,
$$\sum_i k_i\Gamma_i\le U+\sum_i k_i(h_i+\log(eD_i/k_i)),\qquad 0\le B\le\sum_i P_i k_i,$$
where $P_i\ge0$ bounds the uncovered profile height and terms of mass zero vanish. For any $a>0$,
$$a\sum_i k_i\le U+\sum_i D_i e^{h_i+a-\Gamma_i}.$$
For $\Gamma_i-h_i\ge r>0$ take $a=r/2$, giving $B\le(2\max P_i/r)(U+e^{-r/2}\sum D_i)$.

## Why it works

CHECKED. Move $(\Gamma_i-a)k_i$ across and maximize each remaining concave function of $k_i$ at $D_i e^{h_i+a-\Gamma_i}$. A weighted version follows by putting $aP_i$ in place of $a$ separately, giving $aB\le U+\sum D_i e^{h_i+aP_i-\Gamma_i}$. PROVED in the manuscript by lowering the new intercepts down to the old envelope, then comparing the same characteristic-zero sector against separate local certificates. Differentiability makes the changes in intercepts read as marginal degrees.

## Limits

The first inequality is the hard hypothesis. It is insufficient for just the most favorable piece to have high gain. The previous cost $U$ need not decay exponentially. I did not audit the prime-excess construction, local certificates or digit lower bound for the claimed zeta result.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, worth a test on a positive sector decomposition of the normalized excited trace. Count total sector weights $D_i$ and bound the previous budget before taking the cutoff away. If $D$ grows as $a_{\rm lat}^{-4}$, a fixed surplus cannot suffice. Test whether the gain is strictly larger for noncommuting transport than for the abelian control.
- Riemann hypothesis (2026-12-26) · CITED use to contradict a positive filtered digit increment under a persistent excess of primes.
