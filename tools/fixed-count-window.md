---
name: Conditioning a Gaussian limit on an exact count
does: Recover the fixed-count limit from a joint central limit theorem and a shared permutation coupling.
use_when: A lattice conditioning event has vanishing probability and changing the number of marks need not be monotone.
kind: concentration
field: Probability on random graphs
status: proved
checked: CHECKED the conditioning argument and an averaged sufficient increment bound by hand. The model-specific strict variance bound was not rebuilt.
source: https://hexagonmath.org/2612.08116v1 §6, A fixed number of choices and preceding variance argument
found: 2026-12-26
---

## Statement

PROVED in the paper’s application. CHECKED abstract form. Couple all counts \(k=0,\ldots,n\) by taking the first \(k\) entries of a uniform random permutation as the marked set, with any additional common randomness. Let the resulting real outputs be \(Y_{n,k}\). Independently draw \(K\sim\mathrm{Bin}(n,p)\), \(0<p<1\), \(v=p(1-p)\). Suppose
\[
 (Y_{n,K},(K-np)/\sqrt n)\Rightarrow(Z,W)
\]
is centered Gaussian with variances \(\sigma^2,v\) and covariance \(v\chi\). Let \((k_n-np)/\sqrt n\to s\). If
\[
 \lim_{h\downarrow0}\limsup_n E\max_{|k-k_n|\le h\sqrt n+1}|Y_{n,k}-Y_{n,k_n}|=0,
\]
then \(Y_{n,k_n}\Rightarrow N(\chi s,\sigma^2-v\chi^2)\).

## Why it works

Condition first on the entire \(h\)-window. Its limiting probability is positive and the endpoints have zero Gaussian mass. A bounded Lipschitz test incurs at most its Lipschitz constant times the displayed expectation in replacing the random count, since the maximum is independent of \(K\). The same independence leaves the fixed-count law unchanged. Then shrink \(h\).

CHECKED sufficient test. If \(E|Y_{n,k+1}-Y_{n,k}|\le C b_{n,k}/\sqrt n\) locally and \(\sum_k\Pr(K=k)b_{n,k}^2=O(1)\), summing the steps and applying Cauchy–Schwarz with the central binomial lower bound \(\Pr(K=k)\gtrsim n^{-1/2}\) costs \(O(\sqrt{h+n^{-1/2}})\). For insertion of a mark, condition once on the old set and once on the enlarged set. The changed site is uniform on the old complement or new set respectively.

## Limits

A joint CLT alone misses changes at a single count. A count-orthogonal statistic with nonvanishing covariance and bounded variance can certify nondegeneracy given covariance convergence. The paper uses a product of three centered marks on merging paths for its neutral start. I did not audit its derivative lower bound.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use seen. A prescribed number of independent marks is not the interacting constraint that defines the Wilson measure.
