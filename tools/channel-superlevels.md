---
name: Variance from common superlevel sets
does: Bound variance within a factor of two using scalar amplitude fluctuations and direction tests only where both amplitudes are large.
use_when: A Hilbert vector splits into many channels with exceptional sets depending on the channel.
kind: bound
field: Hilbert space probability and transfer operators
status: conditional
checked: Codex derived this extension by hand and kernel-checked its pointwise estimate, finite sums, layer identity and constants.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Invariant-projection-counterexamples-for-every-irrational-rotation-September-27-2026/paper.pdf §§4–5, endpoint conditioning only. The variance comparison below is a local derivation.
found: 2026-12-22
---

## Statement

CHECKED · Local extension of [endpoint conditioning](endpoint-tail.md). The paper proves its convolution estimate. This variance test is derived here.

Let $F(X)=(f_i(X))_i$ be square integrable in a countable orthogonal sum of separable real or complex Hilbert spaces. Use independent copies $X,Y$. Write $a_i=\|f_i\|$, $p_i=a_i^2$, $d_i=f_i/a_i$ on positive mass, zero elsewhere, and
\[
 q_i(s)=\Pr(p_i>s),\quad
 R=\sum_i\operatorname{Var}(a_i),\qquad
 B=\sum_i\int_0^\infty q_i(s)^2
 \left(1-\|\mathbb E[d_i\mid p_i>s]\|^2\right)\,ds .
\]
Zero-probability integrands count as zero. For $V=\mathbb E\|F-\mathbb EF\|^2$ one has
\[
 R+B\ \le V\ \le 2(R+B).
\]
On each pair let $z_i=1-\Re\langle d_i(X),d_i(Y)\rangle$. If $z_i\le\epsilon$ off $H_i\cup J_i$ with $\Pr(H_i\mid X),\Pr(J_i\mid Y)\le\delta$ for each fixed $i$, then $B\le(\epsilon+4\delta)\mathbb E\|F\|^2$. Here $\epsilon,\delta\ge0$ and the bounds use the actual pair law. Additional random marks are allowed.

## Why it works

CHECKED. With $m=\min(a_i(X),a_i(Y))$, $t=|a_i(X)-a_i(Y)|$ and $z=z_i$, the squared block difference is $C=t^2+2(m+t)mz$. Compare with $L=t^2+2m^2z$. The two certificates are
\[
 C-L=2mtz,\qquad 2(2L-C)=(2-z)t^2+z(t-2m)^2 .
\]
Average and divide by two. Integrate the common indicators $1_{\{p_i(X)>s\}}1_{\{p_i(Y)>s\}}$ to recover $m^2$. Independence turns their directional cost into the stated integral. Tonelli applies since $0\le z\le2$. On $H_i$ charge $m^2$ to $p_i(X)$ and on $J_i$ to $p_i(Y)$ before summing. No union bound over channels enters.

CHECKED in [Lean](../work/openai/b20/channels.lean). The pointwise comparison, finite weighted aggregation and discrete layer identity are kernel proofs over ordered rings with the stated algebraic assumptions. The integral and conditional-expectation steps above are hand proofs.

## Limits

CHECKED. The upper factor is attained for one real block taking $3m$ and $-m$ with positive probabilities, $m>0$. Splitting orthogonal unit states into separate coordinate blocks can make $B=0$ with $R$ large. Every decomposition needs the amplitude test. With $X$ uniform on $n$ indices, $F=e_X$ and $H_i=\{X=i\}$, each probability is $1/n$ but the selected masked square sums to one. Marginal rarity alone does not justify the linear mask bound.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, open estimate. For a normalized Hilbert–Schmidt kernel use $F$ equal to the rank-one projector onto a normalized row, sampling rows by squared length. Then $V$ is exactly one minus purity. Resolve into fixed midpoint blocks and estimate the radial term first. A single label whose amplitude variance exceeds the allowed loss kills that box. The [box and neutral-sector tests](../coverage/openai.md) give different tolerances.
