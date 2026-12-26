---
name: Dyadic regularization paid from relative entropy
does: Condition an unbounded density into pieces with uniform descendant mass bounds while paying for every complement decision.
use_when: An iterative localization argument needs fresh spread at a random depth with no density cap.
kind: multiscale
field: Probability and information theory
status: proved
checked: CHECKED here by deriving a stronger depth budget from the stopping probabilities, including nontermination.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Localization-costs-and-information-growth-for-exact-Gaussian-observations-September-27-2026/paper.pdf §5 Regularization from finite relative entropy, finite expected regularization lemma
found: 2026-12-22
---

## Statement

PROVED · Let \(\mu_C\) be uniform probability on a half-open dyadic cell in \(n\) dimensions. Suppose \(P\ll\mu_C\) with \(K=D(P\|\mu_C)<\infty\) in nats. For sufficiently large \(n\) there is a countable label determined by a sample from \(P\), specifying a descendant \(C'\) (possibly the starting cell) and a conditional law \(P'\) such that every strict descendant \(E\) of \(C'\) of relative depth \(h\) satisfies
\[
 P'(E)\le2\,2^{-nh/2}.
\]
With \(H\) the total depth increase and \(A\) the attempt count,
\[
 \mathbb E A\le2(1+\mathbb E H)<\infty,\qquad
 \mathbb E D(P'\|\mu_{C'})+\tfrac14 n\log2\,\mathbb E H\le K+2/e .
\]

## Why it works

PROVED · At each attempt take all strict descendants of conditional mass greater than \(2^{-nh/2}\) with no earlier strict heavy ancestor. These are disjoint. If the sample belongs to one, descend there and condition. Otherwise condition on their complement, of mass \(q\), keeping the cell. Stop only upon taking a complement with \(q\ge1/2\). No previously heavy descendant survives that last step and renormalization costs at most two. Keep the entire history.

CHECKED · A descent reduces the log density relative to the new uniform law by at least \(nh\log2/2\). The expected increase from a complement at one active attempt is \(q\log(1/q)\). For \(q<1/2\) this is at most \((1-q)\log2\) since the ratio to \(1-q\) is increasing. For \(q\ge1/2\) it is at most \(q\log2\). Thus charge either a descent or a stop, giving the sharper bound for \(n>2\)
\[
 \mathbb E D(P'\|\mu_{C'})+(n/2-1)\log2\,\mathbb E H\le K+\log2.
\]
Indeed truncate after \(N\) attempts. The bound holds there with the current conditional law, since the expected charge is bounded by \(\log2\) times the expected number of descents plus one such unit. Expected active attempts are at most twice that count including one stop allowance, because a continuing complement has probability at most half. Nonnegative expected conditional KL bounds the depths uniformly. Monotone convergence gives finite mean attempts and almost sure termination. Fatou on the nonnegative history-wise KL plus depth proves the limit. At each finite stage the negative log-density part integrates to at most \(1/e\), and the path bound controls the positive part.

## Limits

Conditioning only on the final cell discards the earlier exclusions. Expected depth is not an exponential tail. Even finite mean depth need not pay for an inverse power of the cell diameter.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Worth testing on the seam law weighted by squared boundary response, after gauge reduction, to isolate cells requiring a different estimate. Check first for an entropy bound uniform in the cutoff and for an exponential depth moment before charging inverse diameters. Neither follows from this lemma. Open.
- Kakeya maximal estimates (2026-12-22) · ARGUED · Try the split on a directional measure before applying a multiscale estimate that assumes uniform cap growth. A factor exponential in the depth would defeat the mean budget. Untested.
