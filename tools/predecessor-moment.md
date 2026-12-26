---
name: Passing rare exceptions backwards through many choices
does: Bound the density of states from which every available descent reaches an exceptional set.
use_when: One good child suffices, the number of choices shrinks like the size ratio, and worst inverse degrees are too large.
kind: multiscale
field: Egyptian fractions
status: proved
checked: CHECKED by reader for the normalized double count, depth dependence and the weighted version. The shifted divisor estimate was not fully checked.
source: §5 https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Short-Egyptian-fractions-September-25-2026/Short-Egyptian-fractions-September-25-2026.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Short-Egyptian-fractions-September-25-2026/build/descent.tex#L77-L256 | §3 https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Short-Egyptian-fractions-September-25-2026/Short-Egyptian-fractions-September-25-2026.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Short-Egyptian-fractions-September-25-2026/build/divisors.tex#L1-L36
found: 2026-12-26
---

## Statement

PROVED · The counting step, in portable notation. Level \(j\) has states in \([1,X]\cap\mathbb Z\), the next has bound \(Y=\rho X\), \(0<\rho\le1\). Let \(H_j\) be bad states and \(\delta_j=|H_j|/X\), with denominator \(Y\) at the next level. Bad states up to \(Y\) must already lie in \(H_{j+1}\). Except for at most \(\epsilon X\) states, each larger bad state has at least \(c\rho |I|\) edges, one per available index of a nonempty finite list \(I\), all ending in \(H_{j+1}\). Suppose for every index \(i\), its inverse degrees \(d_i(h)\) satisfy \(\sum_{1\le h\le Y}d_i(h)^r\le Y M^r\), \(r>1,c>0\). Then
\[
 \delta_j\le\epsilon+\rho\delta_{j+1}+(M/c)\delta_{j+1}^{1-1/r}.
\]
For \(d\) steps with common bounds, \(\delta_d=0,\ \alpha=1-1/r,\ 0\le\epsilon\le1,\ A=1+M/c\), one gets \(\delta_0\le d A^r\epsilon^{\alpha^d}\).

## Why it works

CHECKED · Count edges with indices even for duplicates. Hölder bounds the sum into the bad set at each index by \(Y M\delta_{j+1}^{\alpha}\). Division by \(c\rho X\) cancels the shrinking scale. Subadditivity of the \(\alpha\)-power gives a sum of \(d\) terms with powers of \(A\) bounded by \(\sum_{s\ge0}\alpha^s=r\). For \(d\le K\log S,\ r\ge\max(2,8K)\), \(\alpha^d\ge S^{-1/4}\). Thus \(\epsilon=\exp(-c_0 S/\log S)\) beats \(\log A=O(S^{1/4})\) for fixed \(c_0>0\).

PROVED · With \(t\mid M_0\), the child of \(u\) is \(h=uz-Ct,\ z=\lceil Ct/u\rceil\). Then \(u/(M_0 C)=1/((M_0/t)z)+h/(zM_0 C)\). Predecessors divide \(Ct+h\). The paper bounds the \(r\)-th moment of the number of divisors at most \(X\) of \(N+h\) by \(Y\exp(S^{1/4})\) summed over \(1\le h\le Y\), for fixed \(D,r\ge1\), sufficiently large \(S\), \(S/(2\log S)\le\log X\le DS,\ \sqrt X\le Y\le X,\ 0\le N\le e^{DS}\) integral.

## Limits

CHECKED · A weighted version needs no independence. For probabilities \(\mu,\nu\), a nonnegative kernel \(K\) sending mass at least \(b\) into \(H'\) from each point of \(H\) outside a set of mass \(\epsilon\), and \(\|d(\mu K)/d\nu\|_r\le L\), integration gives \(\mu(H)\le\epsilon+(L/b)\nu(H')^\alpha\). Charge inherited states separately if needed. A fixed \(r\) loses the exponent at large depth. A good child must actually certify the parent.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, open. Bound the discarded periodic slice probability in the library's compressed-trace test by varying the location of a blocking cut. Test the normalized incoming density under the **periodic** target law and whether every allowed cut sends a bad slice to a bad coarser slice. A product of per-link likelihood ratios with fixed moment loss across a growing face breaks the budget. A separate compressed gap is still needed.
