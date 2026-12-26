---
name: Replacing a hidden row under a common change of measure
does: Remove dependence of a bounded-information output on a selected row while retaining dependent observations.
use_when: The row index is uniform only under an auxiliary law and the true labels must be restored.
kind: comparison
field: Information theory
status: proved
checked: CHECKED by Codex by factoring the selected-row likelihood and averaging Pinsker bounds
source: https://hexagonmath.org/2612.08360v1 · Price-list information section, fresh-copy lemma and restoration of labels
found: 2026-12-26
---

## Statement

PROVED (one hybrid step). Conditional on a record Z, let J be uniform over a specified set of $N(Z)>0$ indices, independent of a finite random table with independent rows $T_i$ and of the output randomness. Let P be a discrete output of the table and Z, with no extra access to J and conditional entropy at most $C(Z)$ bits at each Z. Compare $(Z,J,T_J,P)$ with the same record and selected row but output from an independent table copy and fresh randomness given Z. Change both laws by the same normalized density $0\le w(Z,J,T_J)\le L$. Append any common conditional kernel of the displayed variables. The total variation distance is at most
$$L\,E_Z\min\{1,\sqrt{(\log 2)C(Z)/(2N(Z))}\},$$
with expectation under the reference law.

## Why it works

CHECKED. Given Z, mutual information summed over eligible rows is at most the output entropy by independence and the chain rule. The resampled output has the same marginal and is independent of the original selected row. Apply CITED Pinsker in nats to each joint-versus-product law, then Jensen over J. The record including the selected row has the same distribution on both sides, so the normalization is unchanged. Multiplying the absolute difference costs at most L. Appending outputs by a common kernel contracts total variation. The paper repeats in increasing scale order, retaining only the needed portions of earlier rows.

## Limits

The conclusion can fail if P sees J directly. A large likelihood ratio can consume the entropy gain. I did not check the auction-specific density bound.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. A random seam position could play J only if competing seams carried independent reference data under the conditioning. Test the cost L first. An area-exponential density against polynomially many seams kills this use. No such reference law established.
