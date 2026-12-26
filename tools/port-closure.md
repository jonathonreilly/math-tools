---
name: Conditional energy change under a random port closure
does: Bound the expected cost of eliminating a variable by the complex mean of its feedback coefficient.
use_when: A symmetric unitary scattering matrix has a hidden real parameter that can be revealed last.
kind: comparison
field: Random operators and scattering
status: proved
checked: Expanded the energy, checked the negative square and estimated the deleted arc (Codex, by hand)
source: OpenAI 261 [§3, common phase, conditional comparison and cutoff law](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Pure-Point-Spectrum-for-the-Two-Dimensional-Anderson-Model-at-Every-Positive-Disorder-September-23-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED. Fix a symmetric unitary $S=\begin{pmatrix}A&u\\u^\top&b\end{pmatrix}$ and real data $f$ on the ports, conditionally on the information available before the last port $a$ closes. Set

$$
 Q_S(f)=\tfrac12\sum_{ij}|S_{ij}|^2(f_i-f_j)^2,\qquad
 F=\operatorname{diag}_{i\ne a}(f_i-f_a).
$$

For a random $|z|=1$ with no mass at a pole, write $\gamma=z/(1-zb)$, $S_z=A+\gamma uu^\top$. If $|b|<1$,

$$
 \mathbb E[Q_{S_z}(f_{\ne a})\mid\mathcal F]\le Q_S(f)+2|\mathbb E[\gamma\mid\mathcal F]|\|Fu\|^2 .
$$

If $|b|=1$, then $u=0$ and there is no cost. Sum over components for Euclidean data.

PROVED. For $z=(\delta+i\sigma)/(\delta-i\sigma)$, take the conditional density proportional to $\chi(\delta)\sigma/(\delta^2+\sigma^2)$, with fixed smooth compactly supported $0\le\chi\le1$ equal to one near zero. For small $\sigma>0$ the mean has modulus $O_\chi(1)$, improving to $O_\chi(\sqrt\sigma)$ for $|1-b|>2\sqrt\sigma$. With no cutoff the mean vanishes.

## Why it works

CHECKED. Reinject the outgoing amplitude multiplied by $z$. Conservation of norm gives unitarity after cancellation of the equal incoming and outgoing last-port norms. Center at $f_a$, write the energy as the difference of two traces, and expand. Its change is

$$
 -2\Re(\gamma u^\top F A^* F u)-|\gamma|^2(u^*Fu)^2 .
$$

Discard the nonpositive term and use $\|A\|\le1$. The uncut phase is uniform by $\delta=\sigma\cot(t/2)$. All powers in the series for $\gamma$ are positive powers of $z$.

CHECKED. The deleted angular weight has support of length $O(\sigma)$ about zero, derivative $O(1/\sigma)$, and normalization loss $O(\sigma)$. Away from resonance use $|1-bz|\gtrsim\sqrt\sigma$ there. For the uniform bound, $|b|\le1/2$ is immediate. Otherwise use $b\gamma=(1-bz)^{-1}-1$. The real part of the inverse has bounded integral. For its odd imaginary kernel centered at $-\arg b$, subtract the weight at the center on a symmetric arc of radius $C\sigma$, integrating $O(1/|t|)\,O(|t|/\sigma)$. Outside that arc use support length times $O(1/\sigma)$.

## Limits

CHECKED. An exchange of two ports with data $0,1$ loses the entire unit energy under closure, even with zero mean. The result is one-sided. Revealing a shift while choosing $f$ can spoil the conditional mean. I did not certify the full hierarchy producing this conditional law.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, diagnostic only. A unitary dilation of a slab would have to reproduce the Wilson marginal after closure. Test one plaquette by comparing the first feedback moment conditional on its staples to zero. A mean of order one on high-mass configurations rules out a free elimination. No such law is supplied here.
