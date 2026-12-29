---
name: Keeping a generic section nonzero on every reduced fiber
does: A projectivized multiplication map extends one generic section line with uniform two-sided fiber supremum bounds.
use_when: The dimension of a space of sections jumps so its direct image cannot safely be treated as a bundle.
kind: construction
field: Algebraic geometry
status: proved
checked: CHECKED by Codex for factorization through evaluation and the role of reducedness
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Metric-descent-and-rank-preserving-contractions-September-26-2026/build/source/sections/reduced-flat.tex#L18-L90 (§ on extending a generic line) | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cohomological-transfer-and-equivariant-anticanonical-sections-September-26-2026/build/source/sections/alteration.tex#L108-L166 (§ on the Hom line)
found: 2026-12-26
---

## Statement

**PROVED.** Let $g:W\to T$ be flat projective with geometrically reduced fibers over a smooth integral complex projective base. Let $P$ be a line on $W$ and $\tau$ a nonzero section of $P$ on the generic fiber. After a smooth projective birational modification of the base and base change, there are a line $J$ on the new base, rational frame $e$ and map $a:g^*J\to P$ with $a(g^*e)=\tau$ generically and $a|_{W_t}\ne0$ for every fiber. For continuous positive metrics, $\sup_{W_t}|a|^2$ has positive lower and finite upper bounds independent of $t$.

## Why it works

**PROVED.** Choose a sufficiently high relatively ample power $A$ so $g_*A,g_*(A\otimes P)$ are bundles commuting with base change and $g^*g_*A\to A$ is surjective. Take the graph closure of the line of multiplication by $\tau$ in the projective bundle of maps between these two bundles. Resolve it. The tautological line $J$ is nonzero in every fiber of the Hom bundle.

**CHECKED.** The induced evaluation into $A\otimes P$ kills the kernel of evaluation onto $A$ generically. Flatness over an integral base and local freeness extend that equality. Cancel $A$. If $a$ vanished as a section on a fiber, base change would kill the Hom map there. On a reduced fiber a nonzero section is nonzero at some smooth point, giving a continuous positive lower bound along a local section through that point. Compactness gives the global bounds.

## Limits

A nilpotent section on $\operatorname{Spec}\mathbb C[t]/(t^2)$ can be nonzero with pointwise norm identically zero. No quantitative lower bound over a changing family. I did not check the subsequent finite norm descent.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED.** No use identified. Nonvanishing at a point of each fiber gives no uniform lower bound for an integral over growing fields.
