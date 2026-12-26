---
name: Capturing heavy small-lcm edges in one valuation pattern
does: Turn failure of a power saving into squarefree deviations from a common integer in a single dense box.
use_when: Weighted denominator pairs have small lcm, multiplicative inflation, and correlated prime exponents.
kind: counting
field: Metric Diophantine approximation
status: proved
checked: CHECKED by reader for the stripping exponent, entropy sign and common-pattern extraction. The full hierarchy of small-power losses and applications were not checked.
source: §6 lcm estimate https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-weak-inhomogeneous-Duffin-Schaeffer-conjecture-September-25-2026/paper.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-weak-inhomogeneous-Duffin-Schaeffer-conjecture-September-25-2026/build/sections/arithmetic.tex#L243-L413 | §6 extraction https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-weak-inhomogeneous-Duffin-Schaeffer-conjecture-September-25-2026/paper.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-weak-inhomogeneous-Duffin-Schaeffer-conjecture-September-25-2026/build/sections/arithmetic.tex#L418-L727 | §2 concentration https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-weak-inhomogeneous-Duffin-Schaeffer-conjecture-September-25-2026/paper.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-weak-inhomogeneous-Duffin-Schaeffer-conjecture-September-25-2026/build/sections/preliminaries.tex#L167-L236
found: 2026-12-26
---

## Statement

PROVED · Let \(0\le f(v)\le\varphi(v),\ 0\le g(w)\le\varphi(w)\) on finite sets of positive integers. Write \(h(n)=\prod_{p\mid n}h_p\), with bounded \(h_p\ge1\) tending to one and \(\prod_p(1+(h_p^m-1)/p)<\infty\) for every fixed \(m>0\). With \(d=(v,w)\), assume \(0\le e(v,w)\le f(v)g(w)h(v/d)h(w/d)\). For edges with \([v,w]=\mathrm{lcm}(v,w)\le Z\), total weight is \(\ll_{u,h} Z^{2(1-u)}(\sum f\sum g)^u\) for \(1/2<u<1\). Fixing exponent pairs \((i_p,j_p)\) on any subset of primes adds a factor \(h(K)K^{-(1-u)}\) using the restricted vertex sums, \(K=\prod p^{|i_p-j_p|}\).

Now put \(F=r_1\sum f,\ G=r_2\sum g,\ E=r_1r_2\sum e\) with \(r_i>0,\ F,G\le1,\ r_+=\max r_i,\ R=r_+/\min r_i\). Require all positive edges to have lcm in \([c_-\eta/r_+,c_+\eta/r_+]\) for fixed \(0<c_-\le c_+\). For each sufficiently small fixed \(\theta>0\) there exist \(u\in(1/2,1),\chi>0,\eta_0>0\) such that for \(0<\eta<\eta_0\) either
\[
 E\le\eta^{1+\chi} R^{-1/10}(FG)^u
\]
or \(R\le\eta^{-\theta}\) and a subfamily has
\[
 v=NUa/b,\quad w=NTc/d',\quad [v,w]=NUTac.
\]
Here \(N,U,T\) are fixed positive integers, \((U,T)=1,\ UT\le\eta^{-\theta}\), \(a,b,c,d'\) pairwise coprime squarefree positive integers prime to \(UT\), \(b,d'\mid N\). For fixed dyadic \(A,C\) one has \(a\in[A,2A), c\in[C,2C)\) and \(D_1=r_1NUA^2,\ D_2=r_2NTC^2\) both in \([\eta^{2+\theta},\eta^{-\theta}]\). Captured normalized edge mass is at least \(\eta^\theta D_1D_2\).

## Why it works

PROVED · Strip a fixed prime, reducing \(Z\) by \(p^{\max(i,j)}\). Rescaling the two totient capacities costs at most \(p^{(1-u)(i+j-2\max(i,j))}\) besides inflation. In the induction for the first bound, failure gives a probability array dominated by \(p^{-(1-u)|i-j|}h_p^{1_{i\ne j}}(\alpha_i\beta_j)^u\) using vertex fractions. Dominance forces a common atom with combined off-mass \(d_p\ll1/p\). Indeed the diagonal loses order \(d_p\), while off-diagonal recovery is \(O(p^{-(1-u)}d_p^u+d_p^{2u})\). Double deviations and single jumps by two are summable. After discarding them, dyadic capacities \(NA^2,Z^2/(NA^2)\) and Hölder with high moments sum geometrically.

For extraction maximize \(E'K^{1-u-.02}H^{\#\text{fixed small primes}}/(F'G')^u\) over exponent cells, with \(u\) just above \(1/2\) and \(H\) large. The weaker price can leave too many double deviations to discard. Record their entire joint pattern, blank elsewhere. CHECKED · For an edge law \(m\) and vertex laws \(\alpha,\beta\), the entropy term from the log majorant is
\(H(m)-u\,{\rm CE}(m_1,\alpha)-u\,{\rm CE}(m_2,\beta)\le(1-u)(H(m_1)+H(m_2))\)
by cross-entropy and subadditivity. Independence is unnecessary. PROVED · The manuscript uses the joint cell price to make both pattern entropy and expected log-ratio arbitrarily small multiples of \(|\log\eta|\). CHECKED · If each is at most \(\rho|\log\eta|/4\), Markov leaves at least half with both costs at most \(\rho|\log\eta|\). Each such pattern has probability at least \(\eta^\rho\). Even after a further discard of at most a quarter, some one pattern retains at least \(\eta^\rho/4\). Fold its minima into \(N\) and surpluses into \(U,T\). PROVED · A geometric capacity tail removes oversized dyads.

## Limits

CHECKED · The bound for all small lcms alone falls short of the extra power above one. Vertex fractions need not be edge marginals. The captured box gives no independence of phases conditioned on an edge.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct application seen. A spin label has no established totient capacity or geometric charge for disagreement at each prime.
- Inhomogeneous metric approximation with denominator restrictions (2026-12-26) · ARGUED, untested. Check that restricting the list preserves the inflated edge majorant and that phases can actually be varied in the extracted box.
