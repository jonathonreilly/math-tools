---
name: Recovering a tight chain from a rank table
does: Forces nested extremal sets from the top two diagonals of a rank enumerator.
use_when: Counts are available but the sets realizing the ranks are hidden.
kind: rigidity
field: Matroids and lattice paths
status: proved
checked: CHECKED by Codex by a shadow count. Submodularity separately checks closure of tight sets.
source: https://hexagonmath.org/2612.07627v2 Lemmas 2–3, pp. 2–3 and §4
found: 2026-12-28
---

## Statement

**PROVED** in the path setting, with this rank-table version by the same argument. On \(2n\) elements take a matroid of rank \(n\). For all nonnegative integers \(a,c\) let \(N(a,c)\) count subsets \(A\) with \(n-r(A)=a,\ |A|-r(A)=c\). If \(N\) depends only on \(a+c\), including zero counts, then
\[
N(a,c)=\binom{2n}{n+a+c}-\binom{2n}{n+a+c+2}
\]
with zero out of range. Every set has size at most twice its rank. At each rank \(k\) there is precisely one equality set \(D_k\), and they form a chain. It suffices that the Tutte polynomial has coefficients constant along each total degree.

## Why it works

**CHECKED.** Multiply the Tutte polynomial by \(x-y\). Under the coefficient hypothesis all mixed terms telescope away. Shifting both variables by one preserves the absence of mixed terms in that difference, proving the hypothesis on \(N\). Summing \(N(a,a+d)\) for \(d\ge0\) counts all size \(n+d\) sets. Subtract the same sum at \(d+2\) to isolate its first term. The diagonals \(a+c>n,=n,=n-1\) thus give zero, one and \(2n\).

The \(2k+2\) single deletions from \(D_{k+1}\) and \(2n-2k\) single additions to \(D_k\) all have rank \(k+1\) by the size bound and unit rank increments. They must overlap since there are just \(2n\) eligible sets. This gives inclusion.

## Limits

**CHECKED.** Tightness is closed under intersection and union by submodularity of \(2r-|A|\). This by itself allows incomparable sets, so use the shadow count. Conversely, that count works even for a monotone integer rank with unit increments and just these three diagonal data. The paper's boundary recovery needs the additional noncontact condition on the two paths. Its Lean project was not replayed.

## Tried on

- **Yang–Mills (2026-12-28), ARGUED.** No use seen. Even a matroid of plaquette incidences would need the special rank counts and a relation to Wilson weights.
