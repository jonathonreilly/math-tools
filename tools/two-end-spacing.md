---
name: Spacing tiny remainders by clearing both endpoint changes
does: Forces separation of representations of integers by a harmonic block plus a short remote block.
use_when: Entire denominators are huge but both endpoints of competing representations move little.
kind: bound
field: Diophantine approximation
status: proved
checked: Codex checked the short denominator and the endpoint lock for fixed totals.
source: https://github.com/jrusakie/erdos-288/blob/2e8c2301dd9145bea805f60b74c7baf42e51317b/288.pdf pp. 2–3, equation (5) and Theorem 1
found: 2026-12-26
---

## Statement

**PROVED** Write \(S(a,b)=\sum_{j=a}^b1/j\). For sufficiently large \(X\), integer \(K\ge1\), consider \(1\le a\le b<c\le d,\ X\le b\le2X,\ d-c+1\le K,\ S(a,b)+S(c,d)=m\in\mathbb Z\). For a fixed \(m\), distinct solutions have right endpoints \(b\) separated by more than \(\delta X/(K\log(2K))\) for an absolute \(\delta>0\). For all \(m\ge\log K+C\) together this separation holds between solutions with distinct upper intervals \([c,d]\), for some absolute \(C\).

## Why it works

**PROVED** Lemma 3 supplies \(a\le X,\ 0<U=S(c,d)<\min(X^{-3},e^{-X/(6K)})\). It uses CITED prime-gap and large prime factor estimates. **CHECKED** A length \(h\) difference \(H_{x+h}-H_x\) has common denominator dividing \(\binom{x+h}h\operatorname{lcm}(1,\dots,h)^2\). For \(1\le i\le h\), multiply the binomial by \(i\binom hi\). The result is divisible by \(x+i\), and \(i,\binom hi\) each divide the lcm by prime-power counting. For \(h=0\) use one. The log cost for \(x+h\le2X\) is at most \(h(2C_0+\log(2eX/h))\) with \(\log\operatorname{lcm}(1,\ldots,h)\le C_0h\).

If \(h=|b-b'|\) is below or at the threshold, equal totals give \(|a-a'|/X\le h/X+|U-U'|<(h+1)/X\). For large totals instead use \(a,a'\le2e^2Xe^{-\min(m,m')}\) and the lcm alone. Each endpoint thus costs at most \(X/(24K)\) in logs. A nonzero difference of remainders would exceed its size bound. CITED uniqueness of a harmonic interval from its sum gives the conclusions.

## Limits

I did not verify the deep prime estimates. The stronger multiplicity result assumes a further lower bound on approximation to integers. Spacing gives no finiteness conclusion.

## Tried on

- Erdős 288 (2026-12-26) — PROVED at most \(O(K\log(2K))\) solutions per total on a dyadic range.
- Yang–Mills (2026-12-26) — ARGUED no denominator separation for real partition functions at continuously varying coupling.
