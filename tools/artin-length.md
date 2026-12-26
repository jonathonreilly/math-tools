---
name: Opposing length bounds from a first-order obstruction and a Fitting ideal
does: Rule out a proposed congruence by keeping its nilpotent parameter through the extraction of extensions.
use_when: Classes would have to lift beyond first order while an independent presentation forces many extensions.
kind: algebraic
field: Galois cohomology
status: proved
checked: CHECKED by Codex by a kernel filtration and a vector-space duality argument. Theta lifting and the arithmetic injection were not verified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Selmer-converse-for-elliptic-curves-at-every-prime-October-7-2026/main.pdf (§9 extension extraction and §3 exact length bound https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Selmer-converse-for-elliptic-curves-at-every-prime-October-7-2026/build/sections/03-tame-deformation.tex#L621-L678) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Selmer-converse-for-elliptic-curves-at-every-prime-October-7-2026/build/sections/09-extension-extraction.tex#L525-L609
found: 2026-12-26
---

## Statement

**PROVED** In the following algebraic form of the two comparisons let \(R_j=k[t]/t^j\) for a field \(k\). Let \(H_j\) be finite \(R_j\)-modules, \(1\le j\le b\), with compatible reductions and, for \(2\le j\le b\), \(R_j\)-linear maps \(u_j:H_{j-1}\to H_j\) whose images are the kernels of reduction to \(H_1\). Require the reductions to \(H_1\) to factor through \(H_2\) for \(j\ge2\), with \(H_2\to H_1\) zero if \(b\ge2\). If \(b>\dim_k H_1\), there cannot be both a finite \(R_b\)-module \(M\) with \(\operatorname{Fitt}_0(M)=0\) and a \(k\)-linear injection \(\operatorname{Hom}_{R_b}(M,R_b)\hookrightarrow H_b\).

In the paper \(u_j\) is induced by multiplication by \(t\) on coefficients. In the obstructed case \(b=3,\ \dim H_1=2\). The vanishing-base case uses \(b=1\).

## Why it works

All \(u_j\) are onto, so the composites force \(tH_b=0\) and length at most \(\dim H_1\). Elementary divisors \(R_b/(t^{a_i})\) give Fitting ideal \((t^{\sum a_i})\), hence length at least \(b\) if it vanishes.

**CHECKED** For the dual step take the coefficient of \(t^{b-1}\) in a homomorphism. Any \(k\)-functional \(f\) lifts back by \(x\mapsto\sum_{i=0}^{b-1} f(t^{b-1-i}x)t^i\). This is \(R_b\)-linear by shifting the index, so no length is lost. The paper uses block idempotents to detect splitting and a unit minor to enforce the local splitting condition over the whole ring.

## Limits

The kernel identity belongs to a coefficient sequence of complexes. Flatness of cohomology cannot be assumed. Specializing immediately to \(k\) makes the two modules \(R_b\) and \(k\) look the same modulo \(t\). Equality \(b=\dim H_1\) need not contradict anything, as \(M=k^b\) shows with all \(H_j=k^b\) and identity transition maps upwards, taking all strict reductions zero.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), no direct use. A truncated twist response would need a vanishing first lift and an injection from a large dual. A constant family with a persistent mode lifts to every order.
- **ARGUED** Higher-corank Selmer converse, open. First seek a deformation obstructing the entire base kernel, then check whether congruence depth exceeds its dimension.
