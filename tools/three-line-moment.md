---
name: Higher moments through three conditional separators
does: Upgrades two marginal load bounds on a product tilt to a dimension-free moment and a common flattening weight.
use_when: Between a full random object and one sampled location there are three complementary observations.
kind: concentration
field: Probability and proof complexity
status: proved
checked: Reader verified conditional factorizations, zero cases, exponent accounting and scaling by hand. No check of the full proof-system result.
source: Three lines lemma https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000176-lovasz-schrijver-exponential-length/tex/cells.tex#L84-L113 | Scaling lemma https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000176-lovasz-schrijver-exponential-length/tex/cells.tex#L121-L144
found: 2026-12-22
---

## Statement

PROVED · Let \(U\) consist of independent random arrays, each with independent uniform entries in a finite alphabet and locations \((\mathbb Z/q)^2\), \(q\ge2\). Independently sample one uniform location in each array. Let \(V\) report the locations and their entries. For nonnegative \(\alpha(U),\beta(V)\) with
\[
\alpha\,\mathbb E[\beta\mid U]\le1,\qquad
\beta\,\mathbb E[\alpha\mid V]\le1
\]
one has \(\mathbb E[(\alpha\beta)^{12/11}]\le1\).

CHECKED · The proof works on any finite law admitting three \(Z_i\) for which \(U,V\) are independent given each \(Z_i\), the three \(Z_i\) are jointly independent given \(V\) and pairwise independent given \(U\). For the arrays use the horizontal, vertical and slope-one lines through the chosen locations and all entries on each such line. Given a line the location is uniform on it and the remaining entries are fresh. Given the point and value, the remaining lines use disjoint entries. Given the array, any two line indices are independent because they determine one point.

## Why it works

PROVED · Write \(a_i=\mathbb E[\alpha\mid Z_i]\), \(b_i=\mathbb E[\beta\mid Z_i]\). The seven quantities
\[
A_i=\alpha\beta/(a_i b_i),\quad A_0=\beta^3\prod_i a_i,\quad
B_{ij}=\alpha^2b_i b_j\quad(i<j)
\]
each have expectation at most one. Condition respectively on \(Z_i,V,U\), using \(\mathbb E[a_i\mid V]=\mathbb E[\alpha\mid V]\) and its reverse. A zero denominator contributes zero. The product of two copies of each \(A\) and one of each \(B\) is \((\alpha\beta)^{12}\). Apply AM–GM to eleven factors.

PROVED · A useful corollary works with either endpoint called \(y\), the other \(C\), and \(\mu_C\) the conditional law of \(y\). Given finitely many \(f(y)\ge0\), each with \(M_f\ge1\), a single \(0\le\pi(y)\le1\) differs from one on probability at most \(\sum_f1/M_f\). For each \(f\), outside a set of \(C\)'s of probability at most \(1/M_f\), all sets \(A\) satisfy
\[
\mu_C(f\pi 1_A)\le M_f^2\mu_C(A)^{1/12}\mu_C(f\pi).
\]
Start at \(\pi=1\). Replace it by the reciprocal of
\(\max(1,\Lambda_\pi(y))\), where \(\Lambda_\pi=\sum_f M_f^{-1}\mathbb E[f(y)/\mu_C(f\pi)\mid y]\) and zero terms are skipped. The iterates decrease. At each finite iterate the load \(\pi\Lambda_\pi\) is at least one wherever the weight was cut, and its mean is at most \(\sum_f1/M_f\). In the limit the load is at most one by continuity at each positive weight. Apply the moment bound to \(f\pi\) and \(1/(M_f\mu_C(f\pi))\), then Markov and Hölder.

## Limits

CHECKED · Two marginal budgets alone fail. Take fair bits with \(\Pr(U=V=0)=2^{-24}\). Take \(\alpha=2^{23}1_{\{U=0\}}\), \(\beta=1_{\{V=0\}}\). Both conditional loads are one on the respective active rows or columns, yet the moment is \(2^{12/11}>1\). The two missing joint atoms of unequal bits each have mass \(1/2-2^{-24}\).

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, open. Look for different intermediate observations of a time slab. Three conditionally independent bridge draws given both ends need not be independent given just one. Test one slow eigenfunction before attempting a product tilt. CHECKED · For a centered unit singular pair \(F(U),G(V)\) of correlation \(0\le r<1\), with \(\mathbb E[F\mid V]=rG,\ \mathbb E[G\mid U]=rF\), let \(p_i=\mathbb E[F\mid Z_i]-rG\) and \(q_i=\mathbb E[G\mid Z_i]-rF\). Assume each \(Z_i\) separates the endpoints. If \(\sum_{i<j}\mathbb E[p_ip_j]\le\delta\sum_i\mathbb E[p_i^2]\) and likewise for \(q\), with \(0\le\delta<1/4\), then \(r\le(1+2\delta)/(2-2\delta)\). Indeed \(\langle F-rG,p_i\rangle=\|p_i\|^2\), so Cauchy–Schwarz on the sum bounds each triple’s energy by \((1+2\delta)(1-r^2)\). Their combined energy is at least \(6r(1-r)\) by separation. See sharpness and the obstruction for nested time cuts and the midpoint comparison.
