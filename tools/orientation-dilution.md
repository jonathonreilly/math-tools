---
name: Diluting one side before symmetrizing a kernel
does: Convert a negative correction in one orientation of an unbalanced pattern into a strict symmetric deficit.
use_when: Every correction needs all active vertices but the transposed density has unknown sign.
kind: comparison
field: Extremal graph theory
status: proved
checked: Author of this entry checked the product factorization, the two exponents and the collision estimate by hand.
source: §3.5 dilution and sampling https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-counterexample-to-Sidorenkos-conjecture-September-23-2026/build/sections/kernel.tex#L513-L678 | §8.2 fixed-density interpolation https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-counterexample-to-Sidorenkos-conjecture-September-23-2026/build/sections/consequences.tex#L48-L146
found: 2026-12-22
---

## Statement

**PROVED** for part sizes \(13,22\). **CHECKED** in the following generality. For a finite simple bipartite graph \(H=(I,J,E)\) with \(a=|I|<b=|J|,\ m=|E|>0\), write \(t(W)=\mathbb E\prod_{ij\in E} W(X_i,Y_j)\) with independent vertex labels. Suppose finite nonnegative mean-one kernels \(W_{q,\epsilon}\) satisfy for each sufficiently small fixed \(\epsilon>0\)
\[
 t(W)=1+A\epsilon^a+o_q(1),\qquad t(W^\top)=1+B\epsilon^b+o_q(1)
\]
where \(A<0,\ B\) are fixed real numbers. There is a finite symmetric \([0,1]\)-kernel \(U\) of mean \(p>0\) with \(\Delta=p^m-t(U)>0\), and a simple host with the same strict inequality relative to its own edge density \(2|E(G)|/|V(G)|^2\) at every order \(n>(\binom{a+b}{2}+mp^m)/\Delta\).

## Why it works

**PROVED.** Make a left label inactive with probability \(1-\epsilon\), setting its interactions to one. If every nonconstant limiting term needs every such draw to be active, it costs \(\epsilon^a\) forward and \(\epsilon^b\) backward. First fix \(\epsilon\) so \(A+B\epsilon^{b-a}+AB\epsilon^b<0\), then take \(q\) large. On independent pair labels use \(V((x,y),(x',y'))=W(x,y')W(x',y)\). The two coordinate families are disjoint across the product over edges. Thus \(t(V)=t(W)t(W^\top)<1\) and \(\mathbb EV=1\). Scale by \(\max V\).

**CHECKED.** Draw \(n\) labels independently, then independent edges conditionally with probabilities \(U\). Collisions cost at most \(\binom{a+b}{2}/n\) in expected homomorphism density. The expected \(m\)-th power of edge density is at least \(((1-1/n)p)^m\ge(1-m/n)p^m\), proving existence.

**PROVED.** For cyclic \(H\), interpolate on independent coordinates between the deficit kernel and \(p+\delta st\) on fair signs with \(0<\delta\le\min(p,1-p)\). Even subgraphs give a strict excess at the second endpoint. Orthogonality of the centered summands keeps variance positive at every intermediate point, including an exact density match.

## Limits

**ARGUED.** Equal part sizes can leave the opposite sign dominant. Partial activations may destroy the exponents. The construction gives no prescribed density or small host. The matrix estimates supplying the expansions need separate checks.

## Tried on

- ARGUED · Yang–Mills (2026-12-22) — No direct use. Geometric doubling preserves orientations and does not furnish an independent activity parameter. Introducing one would require a uniform removal estimate.
