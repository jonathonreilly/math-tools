---
name: Killing higher base cohomology by detecting harmonic classes on fibers
does: A vertical curvature kernel on one open set gives vanishing after every continuous semipositive base twist.
use_when: Strict horizontal curvature is only available locally and smoothing the varying coefficient could destroy the estimate.
kind: local-to-global
field: Complex geometry
status: proved
checked: CHECKED by Codex for the wedge-factor implication, weak product limit and dimension comparison
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cohomological-transfer-and-equivariant-anticanonical-sections-September-26-2026/build/source/sections/harmonic-restriction.tex#L9-L168 (§ on harmonic restriction)
found: 2026-12-26
---

## Statement

**PROVED.** Let $f:V\to Y$ be a surjection of smooth connected complex projective varieties. Give $D$ on $V$ a smooth semipositive line metric with curvature $\theta$, and $Q$ on $Y$ a positive continuous line metric with plurisubharmonic weights. On some nonempty ordinary open subset of the submersion locus assume $\ker\theta\subseteq\ker df$. For all integers $p>0$, $q,k\ge0$,
$$H^p(Y,R^q f_*(K_V+D)\otimes Q^k)=0.$$

## Why it works

**PROVED.** Smooth only the base metric with uniform convergence and curvature loss tending to zero. For fixed $k$, take harmonic representatives $u_j$ of a class in degree $\ell$ on $V$ with coefficient $K_V+D+kf^*Q$. The Bochner–Kodaira estimate forces the curvature energy for $\theta$ and the squared norm of $\bar\partial(*u_j)$ to tend to zero. Write $u_j=\omega^\ell\wedge v_j$ up to normalization. The weak limit $v$ is holomorphic, and fixed-metric harmonic projection preserves the class.

**CHECKED.** In a diagonal frame every positive-curvature direction must be absent from the antiholomorphic indices of the limit, hence present in $v$. The base covectors annihilate the kernel, so each wedges to zero with $v$ on the patch and thus everywhere by holomorphy. Factor out a full base canonical form. The equation $\partial(h_jv_j)=0$ passes to distributions by uniform times weak convergence. Only vertical derivatives remain, killing dependence on the continuous base factor. The resulting fiber form is harmonic. A nonzero class is detected on a general fiber, giving injectivity of the Leray edge map. Smooth-coefficient derived decomposition (**CITED**, Fujisawa) for $D$, followed by tensoring downstairs, writes the source dimension as a sum over $p+q=\ell$. Injection into the $p=0$ summand forces the rest to vanish.

## Limits

Restriction is of a $(0,\ell)$-form with canonical values, retaining the constant base canonical line. Ordinary pullback of a top-degree form would be zero. Pointwise positivity in only some base directions is insufficient. I did not reprove the smoothing and decomposition results.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED.** A kernel argument can exclude exact null vectors without quantitative separation. Even $\operatorname{diag}(0,1/n)$ has a fixed nullspace and no uniform positive gap. No direct application.
