---
name: Dyadic continuation from tapered signed increments
does: Restore both ends of a smoothed increment by its own shorter-interval estimate and exclude escape at a divergent sequence of doubling times.
use_when: Cancellation needs a time cutoff, but throwing away the edges would require a much stronger absolute integral bound.
kind: multiscale
field: Relativistic kinetic theory
status: conditional
checked: CHECKED by Codex by deriving a sufficient version using a finite supremum instead of the source continuity bootstrap.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Global-classical-solutions-of-the-three-dimensional-relativistic-Vlasov-Maxwell-system-September-23-2026/paper.pdf §§ 2, 8–9, signed increments, weighted impulse and closure
found: 2026-12-22
---

## Statement

PROVED in the paper for its bootstrap. CHECKED sufficient version. Let $V_i$ be continuously differentiable vector paths on $[0,T)$ with derivatives uniformly bounded over $i$ on each compact prefix. Suppose $Q(t)=\max_i\sqrt{1+|V_i(t)|^2}$ is attained, continuous and initially bounded. For all sufficiently large $R=2^n$, on any prefix where $Q\le R$, take all intervals $J$ where a single trajectory stays at energy $\ge w=R/2$. Let $I=|J|$, $S=R^2L_n/w$ with $L_n\ge1$, $\sum_n1/L_n=\infty$. Fix $0<\eta\le1/256$. Let $\psi$ equal one except for linear ramps from zero at each endpoint of length $\eta I$.

Suppose $|\int_J\psi V_i'|\le C_\eta(R\sqrt I+(M+\sqrt A)IS)$ for every such interval, with fixed $C_\eta>0$, $M\ge8 C_\eta$, $A\ge\max(1,16 C_\eta M,256 C_\eta^2)$ independent of $n$. Then $|\Delta V_i|\le MR\sqrt I+AIS$ and $Q$ cannot be unbounded at finite $T$. Alternatively, the untapered bound alone suffices without differentiability or ramp conditions for continuous paths and continuous attained envelope.

## Why it works

CHECKED. On one compact prefix let $B$ be the supremum ratio of actual increments to $MR\sqrt I+AIS$ over eligible positive lengths, zero for an empty family. It is finite by the derivative bound. Integrate each removed ramp by parts after subtracting the nearest endpoint value. Each costs at most $B(MR\sqrt{\eta I}+A\eta IS)$ because the ramp has variation one. The bulk costs at most one eighth of the denominator by the choices of $M,A$. Thus $B\le1/8+B/8$. The paper instead derives its bulk bound under an assumed bootstrap and uses strict improvement and continuity.

Take the attaining trajectory at the first crossing of $R$ back to its last $R/2$ crossing. Then $1/2\le M\sqrt I+2A L_n I$, forcing $I\ge\min(1/(16M^2),1/(8A L_n))$. Sum over disjoint doubling intervals.

## Limits

The bulk estimate is an input for this abstract version. Do not use the supremum shortcut if the bulk estimate is only available assuming the desired conclusion. The logarithmic threshold is sharp for this test since $\sum n^{-1-\epsilon}$ converges. The [source-specific version](doubling-clock.md) has its own $P,w$ normalization.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested for coupling interpolation. Test the **signed** integral of the difference of plaquette expectations on nested coupling intervals. A bound on absolute increments allows a constant excess, so a separate signed lower drift would be necessary. See the [finite interval test](../work/box-test.md) in §6.
- Three-dimensional Euler regularity (2026-12-22) — ARGUED, untested. Try a tapered vorticity increment along the particle attaining each new maximum. A quadratic rate without a compensating denominator permits summable doubling times.
