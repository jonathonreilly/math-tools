---
name: Conditional probability exponents from possible predecessors
does: Transfer a typical conditional mass exponent through a many-to-many relation without choosing random ancestors.
use_when: Cancellation prevents a path coupling, but a small input set can feed only a small output event.
kind: comparison
field: Wave packets and information theory
status: proved
checked: CHECKED by Codex by pulling back heavy atoms and pushing forward a typical list
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Critical-local-smoothing-for-the-three-dimensional-wave-equation-September-24-2026/paper.pdf §3, rarity transport and transfer of conditional profiles, §5 changes of law
found: 2026-12-22
---

## Statement

**PROVED** (finite-label form). Let $s\downarrow0$ and let two probability spaces of rows be related by a correspondence preserving common side data $y$. Write $P_i,P_j$ for the laws. For every measurable output event $U$ whose possible predecessors lie in measurable $S$, suppose
$$
 P_j(U)\le s^{-o(1)}P_i(S)^{2/3}+O_N(s^N)
$$
for every fixed $N$, uniformly. At fixed $y$, conditioning labels $C_i,C_j$ on related rows determine each other up to measurable lists of size $s^{-o(1)}$. At fixed $y,C_i,C_j$ the same holds for output labels $D_i,D_j$. Use finite labels with specified conditional versions and lists valid on all connecting paths. If $\log_s P_i(D_i\mid y,C_i)$ is within every fixed $\epsilon>0$ of $z$ except on probability $O(s^{c_\epsilon})$, $c_\epsilon>0$, the same holds at $j$, possibly with different positive exponents.

## Why it works

**CHECKED** At the output there are at most $s^{-z+\epsilon}$ atoms above $s^{z-\epsilon}$. Pull back both lists. Typical input atoms cost at most $s^{z-\epsilon/4}$ each, giving exceptional mass $s^{3\epsilon/4-o(1)}$ plus the input exception. Transport it. Conversely push the input atoms above or at $s^{z+\epsilon/4}$ forward. Missing their list requires an exceptional predecessor. Output atoms on the list below $s^{z+\epsilon}$ again cost at most $s^{3\epsilon/4-o(1)}$ in total.

**PROVED** In the source, restricting synthesis to all possible predecessors preserves the specified outputs up to tails. Hölder gives $\sum m\le(\sum m^{3/2}/\sqrt w)^{2/3}(\sum w)^{1/3}$, so saturation of the weight and energy bounds supplies the transfer exponent.

## Limits

**ARGUED** A chosen representative predecessor is insufficient. The argument controls powers of $s$, so constant density ratios disappear. I did not verify all operator locality estimates.

## Tried on

- **ARGUED** Yang–Mills (2026-12-22), untested for sparse label support. Check the predecessor relation of the positive transfer kernel first. If every boundary state can feed every other one, the hypothesis yields no useful sparsity without a quantitative tail estimate.
