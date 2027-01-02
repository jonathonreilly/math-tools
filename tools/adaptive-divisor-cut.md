---
name: Matching forced prime supply to divisor prefix length
does: Forces a large product of primes outside the denominator range and bounds its reciprocal cost at a scale depending on the cut.
use_when: A later cutoff gives exponentially more sums but also removes a longer harmonic prefix.
kind: bound
field: Multiplicative number theory
status: proved
checked: CHECKED by Codex — the Euler-product subtraction, exponent 3/5 and weighted tail
source: https://github.com/Javilop/erdos-468-divisor-prefixes/blob/35347bc0ccf8836bb6eefadd0f86f46d423e640b/paper.pdf §§3–5, Lemma 4 and (8)–(10), pp. 4–7
found: 2026-12-26
---

## Statement

PROVED in the collision setting, CHECKED with the needed numerical inputs isolated. Write $E=e^{\gamma_{\rm Euler}}$, $D=y\log y$, $u=y^{1/10}$, $K=\lfloor\kappa D/(\log y)^E\rfloor$, and fix a prime $d\in(\log y,2\log y]$. Suppose $m=bq$ with $q>D$ prime, $\sum_{p\mid m,p>D}1/p\le C/\log D$. From $\sigma(m)$ remove $m/i$ for an initial segment of the divisors $i\mid m$ in increasing order. Let $T$ remain, $a$ the last removed denominator (1 for empty), $A\le a<2A=Q$ dyadic. If
$$T/m\ge E\log y-\log K-C,$$
then for sufficiently small fixed $\kappa>0$ depending on $C$ and large enough $y$, $z=D(A/D)^{3/5}$ satisfies $D^{2/5}\le z\le D$, $Q\le10^{-7}z$, and the product of primes $p\mid b$ with $\max(u,Q)<p\le D,\ p\not\equiv1\bmod d$ is at least $e^z$.

## Why it works

CITED Mertens and Brun–Titchmarsh give the full Euler product through $x$ as $E\log x+O(1)$ and reciprocal cost $O(1/\log y)$ for the excluded progression in $(u,D]$. Include all primes through $D$ plus larger primes of $m$. Subtract all reciprocals through $\min(a,D)$, since even nondivisors were included in this majorant (restore 1 for an empty cut). This forces $a\le C'\kappa D$, hence $Q/z\le2(C'\kappa)^{2/5}$.

If the product were smaller than $e^z$, only $z/\log z$ eligible primes above $z$ could occur. Repeat with all primes through $z$ and larger factors of $m$ to get $T/m\le E\log z-\log A+O(1)$. CHECKED. The lower bound exceeds this by $(3E/5-1)\log(D/A)-\log\kappa-O(1)>0$. For fixed $\eta>0$ the reciprocal sum of squarefree products $f\ge e^{\eta z}$ of eligible primes is at most $e^{-\eta z/4}\prod_{p\le D}(1+p^{-3/4})=e^{-\eta z/4+o(z)}$.

## Limits

Choose $\kappa$ after fixing the error constants. The reciprocal saving must still dominate enumeration of $2^Q$ subsets and congruence losses. The diagonal where the congruence degenerates needs a different argument.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use seen. The scale trade depends on positive harmonic mass lost at each cutoff.
- Erdős 468 (2026-12-26) · ARGUED. Changing the exponent to $\theta$ retains this comparison for $1/E<\theta<3/4$ with the same tail estimate. The full collision proof would need rechecking.
