---
name: Bounding source cuts before summing primitives
does: Upgrades death at every fixed filtration weight to an actual primitive in a single completed lattice.
use_when: Solving a cochain equation one leading term at a time may require poles of increasing order.
kind: multiscale
field: Formal geometry
status: proved
checked: Reader checked the source bound and the convergence argument separately. The local jet argument is checked separately in jet-concentration.md. The duality input was not rederived.
source: §5, Laurent vanishing criterion https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Abundance-in-numerical-dimension-one-for-terminal-threefolds-in-positive-characteristic-September-24-2026/paper.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Abundance-in-numerical-dimension-one-for-terminal-threefolds-in-positive-characteristic-September-24-2026/build/sections/laurent.tex#L105-L125) | §5, convergence https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Abundance-in-numerical-dimension-one-for-terminal-threefolds-in-positive-characteristic-September-24-2026/paper.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Abundance-in-numerical-dimension-one-for-terminal-threefolds-in-positive-characteristic-September-24-2026/build/sections/laurent.tex#L283-L368)
found: 2026-12-26
---

## Statement

PROVED · The paper applies this to Laurent Čech complexes. CHECKED · Here is the sufficient filtered version. Let \(F_i C^\bullet\), \(i\in\mathbb Z\), be increasing exhaustive subcomplexes, separated towards \(-\infty\), with each cut complete for the lower-cut topology. For each \(l\) assume the following for closed degree-one cochains in \(F_x,\ x\le l\).

1. Each such cochain is a coboundary modulo \(F_{x-1}\) from some finite cut. Write \(z\) for the **least cut at least \(x\)** allowing this.
2. For \(z>x\), either \(s=z-x<S\), or \(z=v+jM\) with \(|v|\le A,\ j\) a nonzero integer, \(M>A+C+l\) positive and \(s\le M+C\). The constants \(S,A,C\ge0\) may depend on \(l\).
3. After increasing \(S\) if necessary, no case \(s\ge S\) occurs for \(-A-C\le x\le l\). This follows if the leading boundary spaces exhaust the closed leading terms in finite dimension at every fixed cut.

Then each such cocycle has a primitive in cut at most \(\lfloor\max(l+S,(l+A+C)/2)\rfloor\).

## Why it works

CHECKED · For a late source \(j\ge2\) implies \(x\ge M-A-C>l\). For \(j=1\) use condition 3. Thus \(z\le A-M\), and \(x\ge z-M-C\ge2z-A-C\). The upper bound \(\max(x+S,(x+A+C)/2)\) tends to minus infinity. Subtract a boundary killing the leading term and iterate down the integer cuts. The primitives sum in one complete cut and the residual tends to zero.

PROVED · The manuscript obtains condition 1 from vanishing of the middle rank at each fixed weight and condition 2 from the positions and widths of incoming differentials, with \(p\nmid j\).

## Limits

CHECKED · Eventual solvability at each weight alone supplies no uniform cut. For example a continuous map from finite sequences filtered by largest positive index to formal series can send the \(n\)-th basis vector to \(t^n\). Every truncation lifts. A lift of the all-ones series would need infinite support. The source is discrete and complete in each finite cut.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, untested. For a scale-by-scale correction to a local observable, record the finest support or derivative cost needed for the correction at each order. Unbounded loss kills this proposal. Even a filtered primitive would need a physical norm estimate and a comparison with the trace.
