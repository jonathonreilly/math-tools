---
name: The common constant in a first-order node smoothing
does: A nonzero Levi pairing excludes infinitesimal smoothing with two endpoints fixed and recovers one missing evaluation direction.
use_when: Two horizontal free rational curves meet, and the nodal evaluation already has corank one.
kind: construction
field: Contact geometry and deformation theory
status: proved
checked: CHECKED by Codex for the Laurent constants and the coordinate change by a symmetric Hessian.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Contact-Fano-manifolds-and-the-LeBrun-Salamon-conjecture-September-23-2026/build/sections/smoothing.tex#L147-L280 (§4, fixed ends and evaluation)
found: 2026-12-26
---

## Statement

**PROVED.** In a smooth complex projective contact manifold with quotient \(\theta:T_X\to L\), take two free maps \(f_i:\mathbb P^1\to X\) of \(L\)-degree one meeting at parameter zero with tangents \(a,b\) at \(x\). Free means \(f_i^*T_X\) is globally generated. In a local frame write \(\theta=\alpha\) and assume \(d\alpha_x(a,b)\ne0\). Glue at zero, mark both infinities and smooth by \(uv=s\) with those endpoint sections fixed in the two charts. No first-order map deforming this map with \(s=\epsilon,\ \epsilon^2=0\) can fix both endpoint images. If the relative space of maps submerses to \(s\) and evaluation at \(s=0\) restricted to vertical tangents has corank one, total evaluation is submersive at this smooth point.

## Why it works

**CHECKED.** In common target coordinates subtract the two branch maps with constant term zero. What remains is \(\epsilon R(u,v)\). Substituting \(v=\epsilon/u\) and conversely gives velocities \(A=b/u+c+O(u)\) and \(D=a/v+c+O(v)\) with the same \(c=R(0,0)\). A coordinate change adds the Hessian on \((a,b)\) or \((b,a)\), which agree. Endpoint zeros cancel the poles at infinity of \(uA,vD\). Their node jets are \((b,c)\) and \((a,c)\).

**PROVED.** Freeness integrates these two global velocities on their separate maps. Such maps are horizontal because \(\mathcal O(2)\to\mathcal O(1)\) vanishes. Differentiating gives \((\partial_b\alpha)(a)+\alpha(c)=0\) and the swapped identity. Subtraction contradicts the Levi pairing. Any smoothing direction whose evaluation lies in the vertical image could be corrected by a vertical tangent to fix both ends, proving the last assertion.

## Limits

**CHECKED.** The horizontal variations are on the two lines. A conic can have nonzero contact derivative. No existence of a smoothing follows from obstruction alone. I did not check the moduli smoothness or vertical cokernel construction.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No application seen. A known nonzero Lie bracket is insufficient without a common deformation parameter and the shared jet.
- **ARGUED · LeBrun–Salamon problem (2026-12-26).** In the paper this supplies precisely the missing direction after [cone addition](legendrian-sums.md). A larger cokernel would stop this inference.
