---
name: Counting affine patterns through one mesh label
does: Bounds the incidence of a prescribed label without paying for the total mesh size or its thinnest interval.
use_when: A local lemma needs sparse dependencies for discretized paths and the dimension grows with the path length.
kind: counting
field: Ramsey theory
status: proved
checked: CHECKED by Codex — counted comparison signs including equality, derived the endpoint bounds and summed the local-lemma weights.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Quantitative-Superexponential-Bounds-for-van-der-Waerden-Numbers-September-23-2026/paper.pdf §§2–4, Local patterns through a specified label and Balanced outer coloring
found: 2026-12-27
---

## Statement

PROVED, with the incidence argument separated. Let $D,h\ge1$. For a fixed label made of $2D$ interval labels, enumerate at most $h^D$ discrete path types and $h$ possible occurrences $z_0$ of that label. In each scalar coordinate at each $0\le z<h$, suppose the output is determined by at most $B$ comparisons of
$$a+\tau_z+((z-z_0)/h)b$$
with fixed real breakpoints, respecting equality. Here the same two parameters $a,b$ serve that coordinate throughout, the offsets and breakpoint lists may depend on type, anchor, coordinate and target, and $a$ is in the specified anchor interval. The full word, including any mask, must be determined by these outputs. The number of pairs of type and literal word through the label is at most
$$h^{D+1}[9(Bh+1)^2]^{2D}.$$
For $B=16004D$ this is at most $(CDh)^{6D}$ with absolute $C$.

PROVED use. For independent fair label bits, a test on $l\ge100$ distinct labels asks for at least $l/4$ of each bit. If at every label the sum of $e^{-l/32}$ over incident tests is at most $1/500$, all tests in any finite such system can be met simultaneously.

## Why it works

CHECKED. Arrange $Bh$ lines in the two parameters. For a face of codimension $d$ choose $d$ independent equations of its affine hull, then count strict regions inside. The sum $\sum_{d=0}^2\binom{Bh}d\sum_{j=0}^{2-d}\binom{Bh}j$ is at most $9(Bh+1)^2$. Allow the coordinates to vary independently. Truncated positions are outputs of these signs, so there is no $2^h$ mask factor.

PROVED. In a uniform mesh of width $w$, $|b|\le w$ leaves at most four candidate endpoints. In the second mesh of [the return argument](return-mesh.md), stationary offsets are integers and $|b|\le w$ at the anchor. In its $w$-neighborhood the distance to the cut plus the floor drops by at most $2w$, so neighboring widths are at least $w/16$. A $3w$ arc sees at most 49 endpoints. In rotating coordinates ignore cut distance $<\eta=1/(1000D)$. The range is at most $4H$, surviving spacings at least $H\eta/4$, with at most two components and two threshold points. This gives $16/\eta+4\le16004D$ comparisons.

CHECKED. For $l\ge h/2$, local tests contribute at most $\sum_{h>D^2}(CDh)^{6D}e^{-h/64}=o(1)$ per label, since $\log(CDh)/h$ decreases there. Each event has probability $\le2e^{-l/8}$. Its neighbors have total assigned weight $\le l/500$, so the asymmetric local lemma applies by $2e^{-l/8}\le e^{-l/32-2l/500}$. Global tests with total weight $o(1)$ fit as well.

## Limits

A target-dependent breakpoint list is fine if fixed before varying the two continuous parameters. Arbitrarily fine stationary intervals need drift control relative to the actual anchor width. A single shared label tested repeatedly does not give independent bits.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED · No direct application seen. Local plaquette values are functions of shared links, with no two-parameter affine description of the sampled field.
- Growth of van der Waerden numbers (2026-12-27) · PROVED · The incidence bound permits growing dimension. ARGUED · For polynomial patterns try one arrangement parameter per coefficient. Count exceptional positions from its signs, or the exponential number of masks can destroy the estimate. Open.
