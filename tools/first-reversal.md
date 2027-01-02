---
name: Isolating the first reversal between Farey slopes
does: Proves a weighted increment series differs from a short-period rational surrogate by a controlled nonzero amount.
use_when: Close linear orders agree until a sparse family of adjacent transpositions with a common direction.
kind: rigidity
field: Diophantine approximation
status: proved
checked: Codex rederived the swap and cone. Lean checked two boards, the tail margin and integer bounds for both slopes. One printed interval is wrong.
source: https://github.com/jrusakie/erdos-168/blob/85662f47c387be0606e493379952fd5772392279/density.pdf pp. 1–4, Theorem 1 and Lemmas 2–3
found: 2026-12-26
---

## Statement

**PROVED** Put \(\alpha=\log_2 3\). For a finite down-set in \(\mathbb N_0^2\) write \(\ell_j\) for row lengths, \(d_j=\ell_j-\ell_{j+1}\). Count points by \(a-b\bmod3\). If \(d_0=2\) subtract one from colour \(\ell_0-1\). If \((d_0,d_1,d_2)=(1,2,2)\) subtract one from colour \(\ell_0\). Let \(G\) be the least corrected count. In increasing order of \(a+\alpha b\), let \(f\) be each point's increment of \(G\) and \(\rho=1-\frac13\sum 2^{-a}3^{-b} f(a,b)\). Its identification with the maximal density avoiding \(\{n,2n,3n\}\) is CITED from Li, Li and Yang.

For positive integers \(p,q,u,v\), set \(r=p+u,s=q+v,\epsilon=pv-qu\). Require
\[
 |\epsilon|=1,\quad 19/12<p/q,u/v<8/5,\quad p\ge1024,\quad 6p+17<r<p^2,
\]
\[
 3\nmid p+q,\quad 3\mid r+s,\quad
 \epsilon(u\log2-v\log3)<0,\qquad 1/2<s\epsilon(r\log2-s\log3)<2 .
\]
Order instead by \(qa+pb\), breaking ties by the true order, and use the same weights to get \(R\). Then \({\rm den}(R)<2^{6p+15}\) and \(0<|\rho-R|<2^{-r+2}\). Hence rational \(\rho\) has denominator greater than \(2^{r-6p-17}\).

## Why it works

**PROVED** A cube-root-of-unity sum records the three counts modulo common translation. Added columns in three blocks of \(p\) rotate by a nontrivial third root, likewise rows in blocks of \(q\). After columns 0–5 or rows 0–3, even the boundary correction repeats. Sum the periodic tails geometrically.

**CHECKED** A reversed difference \((h,-k)\), \(h,k>0\), has slope between \(p/q\) and \(\alpha\), strictly inside the Farey cone. In the unimodular basis both coefficients are positive integers. The first vector is \((r,s)\) before changing the sign of its second coordinate. For \(0\le i,j<M=\lfloor p/8\rfloor\) the adjacent pair is \(L=(r+i,j), U=(i,s+j)\). For any cost on predecessor sets \(A\), swapping the two increments changes their weighted sum by
\[
 \pm(w_L-w_U)[G(A+L+U)+G(A)-G(A+L)-G(A+U)].
\]
The linear terms disappear identically.

**PROVED** For reproduction take the board \(sa+rb\le s(r+i)+rj\), remove both points to get \(A\) and evaluate the bracket. Its modulus is at most one since adding \(U\) leaves the correction alone. The \(5\times5\) scores with weights \(2^{-i}3^{-j}\) are \(236/1296,-318/1296\) for \(r\equiv1,2\pmod3\). **CHECKED** The omitted weight is at most \(3/32+3/243\), leaving more than \(1/16\) even for the smaller modulus. Other reversals start above grade \(T=r+M-1\) with error at most \(4(2T+5)2^{-T}<2^{-r}/(128s)\) before the factor \(1/3\). This is below the isolated contribution since \(|2^{-r}-3^{-s}|>2^{-r}/(4s)\).

**CHECKED · Correction to §4, p. 4.** The larger tuple has \(\epsilon=-1\). With the natural logs specified on p. 1,
\[
 0.6585547366 < s\epsilon(r\log 2-s\log 3)<0.6585547367 .
\]
The paper's interval \((0.95,0.96)\) holds after division by \(\log 2\). The correct interval still satisfies (3). The denominator conclusion \(B>2^{10^{49}}\) conditional on rationality survives.

**CHECKED · Reproduction.** In [Numbers.lean](../work/2026-12-23/b02/Numbers.lean) the kernel checks the two exact tuples, signs, congruences, sizes and scaled comparisons. To see why the integer brackets work, put \(H_n=\log((n+1)/(n-1))\). Integrate the geometric series for \(2/(1-x^2)\) from zero to \(1/n\). For \(n=5,7\), floor each of the first 88 terms \(2\cdot10^{114}/((2k+1)n^{2k+1})\), starting at \(k=0\). All floors together lose less than 88 and the remaining series is below one unit by the geometric bound in `tails`. Use \(\log 2=H_7+H_5,\ \log 3=H_7+2H_5\). The calculus here is by hand. The window check counts rows in absolute colours on the two closed boards \(46/29,35/22\), deleting endpoints explicitly. The argument passing to general slopes still needs the paper's count reduction. [Forest.lean](../work/2026-12-23/b02/Forest.lean) checks the exchange identity for integer data.

## Limits

The separation uses a signed score. Generic mixed differences can cancel. The existence of infinitely many suitable pairs is open in the source. I did not verify the cited finite cover formula.

## Tried on

- Erdős 168(ii) (2026-12-26) — PROVED denominator criterion. One needs unbounded \(r-6p\) for irrationality by this route.
- Yang–Mills (2026-12-26) — CHECKED the [two-time reduction](separated-swaps.md). The same-time version has a large mixed term on every successful weak-coupling sequence. ARGUED test the signed sum for separated insertions. An absolute per-pair error without spatial decay must beat the square of the number of blocks. The required uniform bound is open.
