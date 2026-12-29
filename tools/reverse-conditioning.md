---
name: "Charge a failed test at the parent scale"
does: "A decreasing family of visible sigma fields turns local failure probabilities into a geometrically weighted bound along a branching path."
use_when: "Hiding more randomness improves mixing but makes the first bad conditional test depend on the chosen path."
kind: local-to-global
field: "Percolation and conditional probability"
status: proved
checked: "CHECKED by Codex. Reconstructed the parent conditioning and the total branching cost independently of the Poisson model."
source: "https://hexagonmath.org/2612.07431v1 §§5–6, divided blocks, nested information and charging a failure to a chain"
found: 2026-12-28
---

## Statement

**PROVED** in the paper for branching three. **CHECKED** abstract form. Give a rooted tree levels \(1,\ldots,g\), at most \(B\) children per node, and fields \(\mathcal H_c\subseteq\mathcal H_{p(c)}\) at child \(c\) and parent \(p(c)\). Let \(G\) belong to every field, \(R_c\in\mathcal H_c\), and let events \(A_c\) satisfy
\[
 \Pr(A_c\mid\mathcal H_c)\le e^{-r|c|}
 \quad\text{on }G\cap R_c^c,\qquad r>0,
\]
where \(|c|\) is the level. On \(U\cap G\) suppose some full path has all its \(A_c\) true. Then
\[
 \Pr(U\cap G\cap R_{\rm root}^c)
 \le B^{g-1}e^{-rg}+
 \sum_{a=2}^g e^{-r(a-1)}\sum_{|c|=a}\Pr(G\cap R_c).
\]
For \(R_c=\{\max_{i\in D_c}\Pr(E_i\mid\mathcal H_c)\ge t\}\), finite deterministic \(D_c\) and \(t>0\), replace \(\Pr(G\cap R_c)\) by \(t^{-1}\sum_{i\in D_c}\Pr(G\cap E_i)\) on the right.

## Why it works

**CHECKED.** A good terminal node costs at most \(e^{-rg}\). Otherwise take a first failure after the root. Its indicator, the good parent indicator and \(1_G\) are measurable at the parent. Condition there to pay for \(A_{p(c)}\) before summing over candidate children. The last substitution is conditional Markov followed by integration.

**PROVED.** In the source a common split of the marked points must continue in the left, right or middle half. If neither outer half splits, opposite majorities occupy the inner quarters by regularity. Each extension hides another layer of marked edges. A bad test means conditional chance at least \(1/2\) of a bad half.

## Limits

**CHECKED.** Using a field that reveals more at the child can destroy the product estimate, since the child failure may then select exactly the rare parent event. Counting paths naively needs \(r>\log B\) for a decaying geometric factor. Charge the root and \(G^c\) separately. The library’s first-bad-prefix entry addresses independently tested witness paths. Here the essential hypothesis is the reverse inclusion of information, which can hold even for highly dependent tests.

## Tried on

- **Yang–Mills (2026-12-28)** **ARGUED, open.** A candidate for controlling exceptional boundaries in a block contraction. Specify a gauge-invariant event forcing a path of failed separations and prove a conditional prefix bound on regular histories. First check measurability by changing only a hidden interior while holding the parent information fixed. A child test that changes, or a rate \(r\le\log B\) with no pruning, defeats this use. Test the rate on nearly commuting boundary data at successive cutoffs.
