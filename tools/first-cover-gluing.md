---
name: Filling a random region from independent copies
does: Produce a stationary competitor with exact pair laws and an entropy lower bound from one selected phase.
use_when: The favorable region is irregular and one needs a full-volume trial without assuming independence inside the phase.
kind: construction
field: Statistical mechanics
status: proved
checked: Codex derived the finite-alphabet version and checked all mixture weights and entropy conditioning
source: https://mathpreprints.org/MGTJT.GJFMH/v2.pdf §4, Proposition 4.2 and (4.2)–(4.3), pp. 10–11
found: 2026-12-26
---

## Statement

PROVED mechanism before particle removal. CHECKED discrete version. On \(\mathbb Z^d\) take a stationary pair \((X,A)\) with \(X\) a finite-alphabet field, \(A\) a random subset, and \(\theta=P(0\in A)>0\). Take i.i.d. copies, define \(N(b)=\min\{n\ge1:b\in A_n\}\), \(Y_b=X_{N(b),b}\). This is stationary with marginal \(\mathcal L(X_b\mid b\in A)\). Fix \(k\) and put \(\sigma=P(0\in A,k\notin A)\). Write \(P_{11}\) for the law of the original pair conditional on both selected, \(P_{10}^0,P_{01}^k\) for the respective single-site laws when only that site is selected, and \(P_+^b\) for its selected marginal. Then
\[
\mathcal L(Y_0,Y_k)=
\frac{\theta-\sigma}{\theta+\sigma}P_{11}+
\frac{\sigma}{\theta+\sigma}
(P_{10}^0\otimes P_+^k+P_+^0\otimes P_{01}^k).
\]
Drop zero-weight terms. For every finite \(\Lambda\), fix lexicographic order, condition on all of \(A\) and the earlier selected \(X\)'s at the origin, and let \(h_0\) be the entropy of that conditional distribution (a random number). Then
\[
 H(Y_\Lambda)\ \ge\ |\Lambda|\,E[1_{\{0\in A\}}h_0]/\theta .
\]

## Why it works

CHECKED. The first copy hitting either site hits both with probability \((\theta-\sigma)/(\theta+\sigma)\). If only one hits, the other starts afresh. For the entropy, reveal all selection sets for free in a lower bound. Earlier outputs then reveal at most the earlier selected sites of the winning copy plus independent data from other copies. Its own selected-past entropy is multiplied by \((1-\theta)^{n-1}\) for the first \(n-1\) misses. Sum over \(n\). In a bilinear interaction subtract a phase center before comparing pairs. The linear terms match exactly by the marginal identity, leaving only products of deviations.

## Limits

The pair mismatch probability is \(2\sigma/(\theta+\sigma)\). Rare phases cost a factor \(1/\theta\). No support constraint is preserved automatically. The source deletes particles near mismatched hard-core boundaries and bounds their entropy loss by deleted volume using its reference measure. That correction is specific to its model. The full pressure kink argument was not audited.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED Failed for raw link selection by gauge-invariant data. The companion copied-link-obstruction forces an area cost in relative entropy or in changed links. Open for a conditional resampling of the seam. Check the selected face energies after repair, then the joint law across both sides before charging any bulk cancellation.
- Continuum liquid–vapor coexistence (2026-12-26) · ARGUED open for shorter-range attractions. The seam error must be dominated by a wall price without the source's scale separation.
