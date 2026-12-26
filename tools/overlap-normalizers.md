---
name: Cancellation of conditional normalizers off a route overlap
does: Bound a product of two change-of-law densities by their near factors and shared labels alone.
use_when: Resampling a long chain preserves the exterior marginal but the acceptance normalizers depend on that exterior.
kind: comparison
field: Probability and Bose condensation
status: proved
checked: Codex reconstructed the cancellation including the union denominator and checked a noninteracting limit. Gas insertion estimates not certified.
source: OpenAI math, [§8, cancellation lemma](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Ground-state-condensation-in-the-dilute-hard-sphere-gas-September-24-2026/build/sections/comparison.tex#L241-L419), [§9, primary and auxiliary factors](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Bose-Einstein-condensation-at-positive-temperature-in-the-dilute-hard-sphere-gas-October-5-2026/build/sections/comparison.tex#L276-L466)
found: 2026-12-22
---

## Statement

**PROVED.** On finitely many standard Borel probability spaces let $\lambda$ be the product of $P_i$ conditioned on finitely many unary or pair checks of positive joint probability. A change on $S$ keeps the exterior marginal, draws independent fixed factors $\Pi_{S,i}$ with primary marginal $g_{S,i}P_i,\ 0\le g_{S,i}\le G,\ G\ge1$, plus optional auxiliary coordinates, conditions on proposal checks including all primary reference checks touching $S$, then forgets auxiliaries. Use the same definition on $T$ and denote the primary likelihood ratios by $L_S,L_T$.

Fix individual full-measure allowed sets for every coordinate and its relevant laws. Assume inserting any reference coordinate in $S\cup T$ or any entire proposal factor passes all its incident checks with probability at least $a>0$ uniformly over all other individually allowed coordinates, even after any deletions. Deletion removes just that factor's coordinates and incident checks. Assume $S=C_S\sqcup F_S,\ T=C_T\sqcup F_T$ with $F_S\cap T=F_T\cap S=\varnothing$. No far factor of either change interacts by a check with the other change's factors or original primary coordinates. The far reference sets have no mutual checks. These conditions may be imposed after fixing almost every admissible exterior of $S\cup T$. Then
$$
 E_\lambda L_S L_T\le G^{|S\cap T|}a^{-2(|C_S|+|C_T|)} .
$$

## Why it works

**CHECKED.** Fix the exterior of $U=S\cup T$. Denote conditional reference and proposal normalizers by $Z,Y$, and the unnormalized proposal density after auxiliary integration by $H$, all against product references. On admissible data $L_S=Z_SH_S/Y_S$. With $c=|C_S|+|C_T|$, insertion gives $Z_U\ge a^cZ_{F_S}Z_{F_T}$, $Y_S\ge a^{|C_S|}Y_{F_S}$, while deleting near checks gives $Z_S\le Z_{F_S}$. The other side is identical. Dropping near checks in the numerator leaves $Y_{F_S}Y_{F_T}$ after far integration. Single densities integrate to one, paired ones cost at most $G$. All four far normalizers cancel, including the ones from $Z_U$.

For a mixture of changes average the bound over two independent choices made at the same fixed exterior. With no cross checks and disjoint supports $c=0$, the product mean is exactly one by conditional independence.

## Limits

**CHECKED.** Deleting every instance of a label when only one factor was removed is invalid. The insertion bound must survive mutually incompatible opponents. Route choices depending on unexposed variables need extra selection factors. A common measure of mass $m$ with squared density integrals at most $C_P,C_Q$ against two laws gives affinity at least $m^2/\sqrt{C_PC_Q}$ by Hölder with exponents $4,4,2$. This can give a lower bound even when near-one affinity is needed.

## Tried on

- **CHECKED · Yang–Mills (2026-12-22), failed for direct Haar insertion.** Three positive and three negative central staples on the six incident plaquettes give the constant acceptance probability $e^{-6\beta}$, so no cutoff-independent $a$ exists for this proposal. **ARGUED · Open.** Try two gauge-invariant changes of a replica seam on blocks of fixed physical size, exposing the common exterior first. Test insertion against conflicting neighbors before counting intersections. See the [exact comparison budgets](../coverage/openai.md). Bounded second moments alone do not force high purity.
- **ARGUED · Bose condensation at critical scaling (2026-12-22), untested.** Compare the encounter exponential rate with $2\log(1/a)$ times the number of affected factors per contact.
