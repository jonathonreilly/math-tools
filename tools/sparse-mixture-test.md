---
name: Sparse tests against mixtures of locally distinguishable laws
does: Disprove a small absolute expansion of a likelihood difference by testing every possible location while reading few of each term's active coordinates.
use_when: Each alternative changes a different group of local observations, and multiplying a term by a test costs exponentially in their support overlap.
kind: comparison
field: Probability on product spaces
status: conditional
checked: CHECKED by Codex by a sampling calculation without replacement and by an explicit application to mixtures of Wilson cuts. Independent of a solution of the mass gap.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-mean-analytic-rank-of-quadratic-twists-of-elliptic-curves-October-6-2026/paper.pdf (§5, degree control as motivation only. Conditional extension derived in this card and in ../work/yang-mills.md §2, sparse test. The manuscript does not state this result) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-mean-analytic-rank-of-quadratic-twists-of-elliptic-curves-October-6-2026/build/sections/model.tex#L115-L198
found: 2026-12-26
---

## Statement

**CHECKED** Let \(\mu\) be a probability law on a finite list of coordinates and \(r_c\ge0\) densities of mass \(q>0\) relative to \(\mu\), \(1\le c\le D\). Write \(\mu_c=r_c\mu/q\). For each \(c\) take \(N\) real observations \(X_{cj}\in[-1,1]\). Their coordinate sets have size at most \(b\) and are pairwise disjoint over **all** \(c,j\). For fixed \(c\), assume the row law under \(\mu\) is invariant under every separate sign flip. Under \(\mu_c\) require \(E_{\mu_c}(1-X_{cj})\le\eta\) for every \(j\). No independence between rows is required.

Take deterministic \(w_c\ge0,\ \sum w_c=1\) and a finite expansion \(1-\sum w_cr_c=e+\sum_\nu F_\nu\) in \(L^1(\mu)\) with \(\|e\|_1\le A\). Suppose for some \(B\ge1,\ \lambda>0\) and sets \(S_\nu\) of sizes \(k_\nu\ge k\), every \(|Y|\le1\) reading only coordinates in \(T\) satisfies
\[
 |E_\mu F_\nu Y|\le C_\nu e^{-\lambda k_\nu} B^{|S_\nu\cap T|},\qquad C_\nu\ge0.
\]
For integer \(1\le h\le N\) with \(\gamma=\lambda-(B^b-1)h/N\ge0\), necessarily
\[
 1-D e^{-h/8}-2q\eta\le A+e^{-\gamma k}\sum_\nu C_\nu.
\]


## Why it works

**CHECKED** Sample \(h\) observations uniformly without replacement in each row, independently across rows. Let \(Y\) be the indicator that all sample means are at most \(1/2\). For each fixed sample, randomizing the signs bounds the moment generating function of a row sum by \(e^{ht^2/2}\) using \(\cosh(tX)\le e^{t^2/2}\). Take \(t=1/2\) and sum over rows. This gives \(E_\mu Y\ge1-D e^{-h/8}\). Under alternative \(c\), the event implies that row's average shortfall is at least \(1/2\). Thus \(E_{\mu_c}Y\le2\eta\) by Markov. Together these bound the pairing with the likelihood difference from below.

At most \(k_\nu\) observation sets meet \(S_\nu\). For any \(a\) of them the probability of sampling them all is at most \((h/N)^a\) by falling factorials in each row. Each chosen set costs at most \(B^b\). Expand the product of \(1+(B^b-1)\mathbf1_{\rm chosen}\) over the sets meeting \(S_\nu\). The expected overlap cost is at most \((1+(B^b-1)h/N)^{k_\nu}\). Average the upper bound term by term and use \(1+x\le e^x\).

**CHECKED** [Sampling.lean](../work/openai/b34/Sampling.lean) verifies the falling-product comparison and the weighted subset expansion bound with integral excess cost \(B^b-1\), including the Wilson value 15. The kernel does not check the probability model.


## Limits

A good test of one row may lose the mixing weight \(1/D\). Sampling all rows avoids this when \(h\) is a few times \(\log D\) and \(h/N\) is small enough. Repeated use of a coordinate across observations would charge it several times in the proof. With the same observation copied inside a row, even the sign tail can fail completely. Small *signed mean* of \(e\) does not bound its pairing with \(Y\).


## Tried on

- **CHECKED** Yang–Mills (2026-12-26), [worked as a rejection test](../work/openai/b34/yang-mills.md#a-sparse-test-against-every-mixture-of-cuts). Crossed plaquettes at different cuts give \(b=4\). [Compression of ordered products](damped-unitaries.md) gives \(B=2,\ \lambda=9/(16(4+6\beta))\). A sparse observer distinguishes the unmodified path law from every deterministic mixture of reconnections. This rules out the proposed absolute expansion of the raw difference in the stated degree and cost range. It leaves both the mean and the result after integrating out the interior open.
