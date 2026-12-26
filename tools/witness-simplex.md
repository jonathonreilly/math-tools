---
name: Counting overlapping tail witnesses by slack maxima
does: Recover distinct prefix volumes and control repeated images while retaining exact discrete tails.
use_when: Several discrete realizations of one label constrain a long continuous prefix by the same triangular inequalities.
kind: counting
field: Distribution of totients
status: proved
checked: CHECKED by reader for intersection volume, the two exceptional counts and the exact-phase argument. Prime-box errors and sieve collision estimates remain unchecked.
source: §6 finite tails https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-asymptotic-formula-for-the-number-of-totients-September-25-2026/An-asymptotic-formula-for-the-number-of-totients-September-25-2026.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-asymptotic-formula-for-the-number-of-totients-September-25-2026/build/source/limits.tex#L173-L251 | §5 prefix counting https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-asymptotic-formula-for-the-number-of-totients-September-25-2026/An-asymptotic-formula-for-the-number-of-totients-September-25-2026.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-asymptotic-formula-for-the-number-of-totients-September-25-2026/build/source/collisions.tex#L330-L404 | §6 uniform limit https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-asymptotic-formula-for-the-number-of-totients-September-25-2026/An-asymptotic-formula-for-the-number-of-totients-September-25-2026.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-asymptotic-formula-for-the-number-of-totients-September-25-2026/build/source/limits.tex#L435-L488
found: 2026-12-26
---

## Statement

PROVED · In the paper's triangular calculation let \(R\ge1,\ u_0=B>0,\ t_i=u_i-\sum_{j=i+1}^R a_{j-i}u_j\) for \(0\le i\le R\). The paper takes \(a_j=\int_j^{j+1}\log x\,dx\). The calculation works for arbitrary \(a_j\ge0,\ a_1>0\). Set \(g_0=1,\ g_j=\sum_{l=1}^j a_l g_{j-l}\). A label \(d\) has finitely many witnesses \(w\), each admitting the region \(t_i\ge C_i(w)\ge0\) for all \(i\). The volume of prefixes admitting the label is
\[
 \sum_{\varnothing\ne T\subseteq W_d}(-1)^{|T|+1}
 \frac{(B-\sum_{i=0}^R g_i\max_{w\in T} C_i(w))_+^R}
 {R!\prod_{i=1}^R g_i}.
\]
Count a prefix-label pair just once. For a finite set \(P=G\sqcup D\) of such discrete pairs mapping to values in \(V\), assume coverage outside \(E\subset V\). Let \(K\) count ordered pairs of distinct members of \(G\) mapping to the same value. Removing \(E\), the images of \(D\) and the multiply covered good images removes at most \(|E|+|D|+K/2\) values and \(|E|+2|D|+K\) pairs. The remaining map is bijective.

## Why it works

CHECKED · Invert the triangular relation to get \(\sum g_i t_i=B\). On positive indices the Jacobian is one. Intersect first by coordinatewise maxima, translate and scale to a standard simplex. In the discrete step a good fiber of size \(r\) has at most \(r(r-1)/2\) surplus points and a repeated fiber uses at least two ordered collisions. Thus the possible surplus over removed values costs at most a second \(K/2\) plus the discarded pairs. No uniqueness of the witnesses follows.

PROVED · A useful way to take the limit with jumping tail sets is to have one comparison \(C(x)\) with \(\limsup_{x\to\infty}|C(x)-A_H(\theta(x))|\le e_H\to0\). If **each** phase occurs exactly at arbitrarily large arguments then \(\|A_H-A_J\|_\infty\le e_H+e_J\) by comparison along that phase. Continuity is unnecessary.

## Limits

CHECKED · Dense phase sampling alone fails for an indicator of a missed singleton. The volume formula does not itself justify replacing a prime sum by Lebesgue measure. In the paper a whole box crossing the union boundary can be charged to a shell for one of its witnesses, with separate estimates for total shell mass.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no use seen for the full trace. A discrete mesh sequence need not hit a physical phase exactly and spectral multiplicities must not be collapsed.
- Counting distinct values of the divisor-sum function (2026-12-26) · ARGUED, untested. Check whether a long shifted-prime prefix admits a comparable ordered collision bound before computing a tail coefficient.
