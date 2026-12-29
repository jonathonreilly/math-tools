---
name: Majority readout with random shared coordinates
does: Bracket the optimal distinction between correlated and anticorrelated counts using only mean overlap.
use_when: A hidden random subset of paired independent bits survives and only the two totals are observed.
kind: comparison
field: Probability and statistical decision theory
status: proved
checked: Codex checked the quadrant comparison and the orthogonal expansion by hand.
source: https://doi.org/10.5281/zenodo.25654041 (§9 Thm. 5, p. 17 and Appendix B, p. 23)
found: 2026-12-26
---

## Statement

PROVED. Fix \(N\ge1\) and a common random \(0\le L\le N\) integer. Given \(L=l\), take independent sums \(X,Y,Z\) of \(l,N-l,N-l\) independent fair signs. Observe \(A=X+Y,\ B=\pm X+Z\). With \(M\) a sum of \(N\) fair signs, \(Q=\mathbb E L/N\), and zero sign assigned at ties, the total variation distance of the two laws is
\[
 D=\mathbb E_+[\operatorname{sgn} A\operatorname{sgn} B],\qquad
 Q(\mathbb E|M|)^2/N\le D\le Q\Pr(M\ne0).
\]

## Why it works

CHECKED. Given \(j>N/2\) positive first signs, the hypergeometric mass of \(k>l/2\) shared positives dominates that of \(l-k\), by comparing the falling factorials for \(j\) and \(N-j\). For \(b>N/2\) second positives, \(b-k\) is nearer the binomial center \((N-l)/2\) than \(b-l+k\). Pairing these terms proves the likelihood difference is nonnegative there. Reflection handles all quadrants, including mixtures because their decision rule agrees. Thus the sign product attains total variation.

Expand majority in normalized sums of products of \(k\) distinct signs, an orthonormal basis for symmetric functions. Only equal shared subsets contribute. Degree \(k\) is multiplied by \(\mathbb E\binom Lk/\binom Nk\), equal to \(Q\) for \(k=1\) and at most \(Q\) thereafter. The first squared coefficient is \((\mathbb E|M|)^2/N\). Parseval gives the upper bound.

## Limits

ARGUED. This concerns the two totals. Dependence of survival on signs can destroy the hypergeometric rule. The deterministic choices \(L=1,N\) respectively give equality at the lower and upper ends.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct application. Conditional center signs with interacting plaquettes lack the independent shared-coordinate representation.
