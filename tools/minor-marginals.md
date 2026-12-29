---
name: Determinantal concentration with prescribed column marginals
does: Replace a mixture of large minors by a law with identical column means and simultaneous count concentration.
use_when: Cancellation holds only on average over different minors and a single minor must satisfy many balance constraints.
kind: concentration
field: Random matrices and determinantal processes
status: proved
checked: CHECKED by Codex by verifying the entropy comparison, boundary-marginal limit and selection loss.
source: https://doi.org/10.5281/zenodo.25645242 §5, Lemma 5.1, pp. 8–9.
found: 2026-12-28
---

## Statement

**PROVED** in the paper for boundary holes. **CHECKED** finite form. In a full-row-rank complex matrix let \(\mathcal B\ne\emptyset\) be all nonsingular maximal column minors containing a fixed required set and avoiding a fixed forbidden set. Given any probability \(\mu\) on \(\mathcal B\), there is a law \(\pi\) with the same individual inclusion probabilities and
\[
 E_\pi\log|\det A_I|\ge E_\mu\log|\det A_I|-\tfrac12\log|\mathcal B|,
\quad
 \pi\{|X_J-E X_J|\ge t\}\le2e^{-2t^2/|J|},
\]
for every nonempty column set \(J,\ t>0,\ X_J=|I\cap J|\). For several tests whose tail bounds sum to \(\epsilon<1\), if \(U\) bounds every log magnitude above and \(b\) is the displayed lower bound on its mean, some simultaneously good minor has log magnitude at least \((b-\epsilon U)/(1-\epsilon)\).

## Why it works

Maximize \(2E\log|\det A_I|+H\) at fixed marginals with natural-log entropy \(H\). Comparing to \(\mu\) gives the loss. Mix \(\mu\) first with a vanishing fraction of full support. For these marginals the maximizer has positive weights by the infinite entropy derivative at zero. Stationarity gives probabilities proportional to \(|\det A_I|^2\prod_{i\in I}w_i\), \(w_i>0\).

**CHECKED.** Project away required columns, delete forbidden columns, rescale by \(\sqrt{w_i}\) and orthonormalize rows to get \(Q\). Required columns contribute a constant volume factor. Cauchy–Binet gives \(E z^{X_J}=\det(I+(z-1)Q_J Q_J^*)\) after removing any fixed count. This is a product of Bernoulli generating functions with at most \(|J|\) nonzero parameters. Hoeffding gives the tail. Compactness on the finite family gives a limit with the original means and bounds, including boundary means. Removing exceptional mass \(\epsilon'\le\epsilon\) costs at most \(\epsilon' U\) before renormalization.

For arbitrary square subminors of \(A\) apply this to \([I\mid A]\), choosing identity columns for omitted rows. On a patch the selected count is its size minus the excess of deleted columns over deleted rows.

## Limits

Arbitrary further restrictions on allowed bases can destroy the determinant generating function. Concentration is about the given means. The entropy budget can dominate a small target. I did not verify the whole spectral-law proof.

## Tried on

- Yang–Mills (2026-12-28), ARGUED. Discard as a direct small-defect estimate. Even two possible minors give worst-case loss \((\log 2)/2\), already larger than the full pressure allowance. No determinant representation with a canceling cost was found.
- Constrained maximum-volume submatrices (2026-12-28), ARGUED. Test whether the entropy loss is subleading relative to log volume and whether the simultaneous tail sum is below one.
