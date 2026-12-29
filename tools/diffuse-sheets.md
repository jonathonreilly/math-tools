---
name: Excluding diffuse graph measures at a minimum
does: Show that almost every non-atomic sheet carrying positive second derivative has negligible contact with the zero set.
use_when: A Hessian is distributed over a continuum of ordered interfaces, and a maximum principle requires positivity somewhere on each typical sheet.
kind: rigidity
field: BV functions and geometric measure theory
status: proved
checked: Codex checked the slicing quantifiers and examples showing why atoms, injectivity and the background condition matter.
source: OpenAI math [260.11 §4, diffuse part of the multiplier on lapse zeros](https://github.com/openai/math/blob/25d68c071b/preprints/Equality-and-rigidity-in-the-spacetime-Penrose-inequality-September-27-2026/paper.pdf) and [260.02 §8, diffuse mass at a zero lapse](https://github.com/openai/math/blob/25d68c071b/preprints/A-Charged-Reduction-of-the-Spacetime-Penrose-Inequality-in-Spatial-Dimensions-at-Least-Four-October-5-2026/paper.pdf)
found: 2026-12-28
---

## Statement

**PROVED** On $V\times I$, $V\subset\mathbb R^k$ open and $I$ an open interval, let $u\ge0$ be locally Lipschitz. For a finite positive Borel measure $\sigma$ on a Borel parameter set $A\subset\mathbb R$, take a Borel family of uniformly smooth graphs $h_a$ with $a\mapsto h_a(y)$ injective for every $y$. Assume measurable weights $w(y,a)$ locally uniformly bounded above and away from zero on contributing graph portions. In distributions suppose
\[
 \partial_t^2u=b(y,t)\,dy\,dt+
 dy\int_A w(y,a)\,\delta_{h_a(y)}(dt)\,d\sigma(a)
\]
with Dirac masses restricted to $I$, $b$ locally bounded and zero a.e. on $\{u=0\}$. For the nonatomic part $\sigma_d$, for $\sigma_d$-almost every $a$,
\[
 |\{y:h_a(y)\in I,\ u(y,h_a(y))=0\}|=0 .
\]
Countably many such assertions for pushforwards can be pulled back to one full-measure family, excluding the atomic parameters in each assertion.

## Why it works

**PROVED** Test with a countable dense family in the vertical coordinate to obtain one exceptional set of base points. On each good line the derivative $v=\partial_t u(y,\cdot)$ is BV. At a minimum its two traces straddle zero, thus coincide at zero off the countable jump set. The diffuse part of $Dv$ gives no mass there. Indeed apply the **CITED** scalar BV chain rule to a primitive of $\eta(v/\epsilon)$ for a fixed compactly supported smooth cutoff with $\eta(0)=1$. The primitive tends uniformly to zero, the jump terms vanish by domination by the summable jump sizes, and the diffuse part converges to its restriction to common trace zero. Injectivity preserves nonatomicity on each line. Positivity and Tonelli now exchange the line and graph quantifiers.

## Limits

**CHECKED** $u=|t|$ permits an atom on the zero graph. Giving every parameter of a uniform distribution that same graph with weight 2 breaks the conclusion without injectivity. With $h_a=a$ on $(0,1)$, uniform parameter, $w=1$, $u=0$ and $b=-1$, the background cancels the entire diffuse measure. I did not check every geometric graph chart.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — No direct estimate. A limit of pressure derivatives may have atoms at coexistence, exactly the case left out. Testing a cusp already defeats an inference from nonnegativity alone.
