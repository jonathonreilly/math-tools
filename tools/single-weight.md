---
name: One plurisubharmonic weight testing all extension estimates
does: Deduce uniform weighted extension in all codimensions from qualitative line extension for one locally constructed weight.
use_when: Successful weights are closed under local integral limits and passing to smaller weights up to constants.
kind: local-to-global
field: Several complex variables
status: proved
checked: Codex by hand, local finiteness, domination and the boundary mean estimate
source: https://hexagonmath.org/2612.08143v1 §4 one-weight theorem and §6 closedness lemma and single test theorem
found: 2026-12-26
---

## Statement

PROVED. In a bounded domain $D\subset\mathbb C^n,\ n\ge2$, exhaust by compacta $K_j\subset\operatorname{int}K_{j+1}$. Take a sequence $u_j$ dense in the non-identically-minus-infinity plurisubharmonic functions for $L^1_{\rm loc}$, and $a_j>\sup_{K_j}u_j$. Set $v=\sum_j\max(u_j-a_j,0)$. Suppose on every complex affine line meeting $D$, every holomorphic function on the section with finite $\int |f|^2 e^{-v}$ extends holomorphically to $D$. Then for every plurisubharmonic $\phi$, affine section of codimension $1\le k\le n$, and holomorphic $f$ there of finite weighted norm, an extension exists with
$$
 \int_D |F|^2 e^{-\phi}\le C(k,\operatorname{diam}D)\int_{D\cap H}|f|^2 e^{-\phi}.
$$
Use Euclidean volumes, point mass for a point, and the pseudoconvex Ohsawa–Takegoshi constant. The converse holds.

## Why it works

CHECKED. On $K_i$ all summands from $i$ onward vanish. Thus $v$ is locally bounded and nonnegative and its test includes the unweighted one. PROVED in §§3–4. Under the unweighted test a weight passes precisely when it extends plurisubharmonically to the envelope, equivalently when locally bounded above near the missing set. In a cylinder of discs with boundary circles inside $D$, use CITED planar extension from $p$ with value 1. Qualitative line extension and the maximum principle give a boundary point with modulus at least 1. If a radius-$\rho$ collar has $\phi\le M$, the mean inequality gives $\phi(p)\le M+\log(C(1,\operatorname{diam}D)/(\pi\rho^2))$.

CHECKED. Bounds on collar $L^1$ norms give uniform upper bounds on circles by the mean inequality, hence on the discs by extension. This gives closedness under local $L^1$ convergence. Since $u_j\le v+a_j$, all $u_j$ pass and so do their limits. The paper transfers the CITED pseudoconvex estimate back to $D$.

## Limits

I did not verify the complete cylinder construction, removability argument or singular example. Local boundedness of the chosen test is weaker than a global upper bound. The paper shows globally bounded-above tests can miss a failure.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Fails as a direct way of combining dense spectral tests. An additive constant can absorb any bounded test, while the spectral inequality requires a common multiplicative constant strictly below one.
