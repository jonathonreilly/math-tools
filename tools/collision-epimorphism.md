---
name: Gluing a comparison by testing the boundary cokernel
does: Propagate a low-degree comparison across a divisor without requiring a fully faithful ambient pairing in all degrees.
use_when: Two theories agree on each stratum via a common target and closed restriction has one extra cohomology degree.
kind: local-to-global
field: Derived categories
status: proved
checked: Codex checked the truncation ranges, boundary epimorphism and cokernel contradiction.
source: [Manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Global-quantum-geometric-Langlands-at-irrational-level-October-4-2026/quantum-langlands.pdf) §9, extension across collisions, boundary map in the one-slot comparison [TeX lines 373–505](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Global-quantum-geometric-Langlands-at-irrational-level-October-4-2026/build/sections/09-local-comparison.tex#L373-L505)
found: 2026-12-22
---

## Statement

PROVED (one gluing step). Use stable categories with cohomological t-structures and functorial localization triangles $i_*i^!M\to M\to j_*j^!M$ for closed and open pieces. In each of two sources suppose $i_*,j_*,j^!$ are t-exact, $i_*$ fully faithful with essential image the kernel of $j^!$, and $i^!$ has amplitude $[0,1]$ on hearts. On the whole and both pieces suppose exact functors $F_r$ from source $r=0,1$ into a common target have right adjoints $R_r$. Require these adjunctions, including units and counits, to commute with the four localization operations. Put $U=R_1F_0$.

On each piece assume for heart inputs that both unit cones lie in degrees $\ge3$, $U$ is connective in the sense of degrees $\ge0$, $H^1U=H^2U=0$, and $H^0U$ gives an exact equivalence of hearts with $F_1H^0U\simeq F_0$ via adjunction. Then on the whole the unit cones still lie in degrees $\ge3$, and $UM$ for a heart object has degrees $\ge0$ with $H^1=H^2=0$. In particular $H^0U$ is exact on the heart.

## Why it works

CHECKED. Write $B=j^!M,E=i^!M$. The two pieces of $E$ are $H^0E$ and $H^1E[-1]$. Applying the unit cones and the exact pushes gives the asserted lower bound. Thus degree-zero maps between heart objects are recovered in the common target by adjunction. The piecewise bounds give $H^aUE=H^0U(H^aE)$ for $a=0,1$ and $H^2UE=0$. Truncating the triangle of $E$ at degree one gives the comparison $F_1\tau_{\le1}UE\simeq F_0E$ by the two heart comparisons.

Only the cokernel of $j_*H^0UB\to i_*H^1UE$ can give $H^1UM$. Under the Hom identifications through the common target this map corresponds to the original epimorphism $j_*B\to i_*H^1E$, by naturality with $E[1]\to H^1E$. The new cokernel is closed, hence of the form $i_*H^0UD$. Its quotient arrow transports back to an arrow to $i_*D$ annihilating the original epimorphism, so is zero. The long exact sequence gives the other degrees and exactness.

## Limits

This only propagates the degree assertions. Extending to an equivalence of derived categories takes extra realization and generation or retract arguments. I did not check these or the point calculation. Amplitude two would introduce another boundary obstruction.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no use seen. The cohomological degree gap is unrelated to a lower bound for excitation energies.
- Factorization versions of geometric Langlands — ARGUED, untested beyond the source. Test the closed restriction amplitude first.
