---
name: Separating arbitrary residue lifts by conductor splitting
does: Upgrades uniform twisted bounds for one small fraction to a modulus-dependent maximum over its lifts.
use_when: The deleted divisor need not be coprime to the retained modulus but the repeated-prime part is usually small.
kind: bound
field: Analytic number theory
status: proved
checked: CHECKED by Codex — CRT identity, cutoff and loss count by hand
source: https://hexagonmath.org/2612.09709v1 §§1, 8–9, central dilation and character splitting for lifts
found: 2026-12-28
---

## Statement

PROVED, finite core. Let $E_{q,F}(n;r)$ be $\varphi(q)^{-1}\sum_{\chi\bmod q,\ \mathrm{cond}(\chi)>F}\chi(n)\overline{\chi(r)}$ for a unit $r$. Let $U,V\ge1$, $F\ge UV$, and $c_n$ finitely supported. In $Q\le q<2Q$ retain moduli with product $e(q)$ of exact prime powers of exponent at least two at most $V$ (empty product one). Maximize over units $r$ admitting $d\mid q$, $d\le U$, $r\equiv a/b\bmod q/d$, $1\le|a|,b\le U$, $(ab,q/d)=1$.

Suppose for every integer $D\le UV$, character $\chi\bmod D$, and such small $a,b$,
$$\sum_{\substack{Q/D\le m<2Q/D\\(m,Dab)=1}}
\left|\sum_n c_n\chi(n) E_{m,F/\mathrm{cond}(\chi)}(n;a/b)\right|\le B.$$
Then the sum over retained $q$ of $\max_r|\sum_n c_n E_{q,F}(n;r)|$ is at most $2U^3VB$.

## Why it works

CHECKED. Enlarge $d$ to the full prime powers in $q$ at its primes, giving $D\le d e(q)$ and $m=q/D$ coprime to $D$. On $m$ the fraction survives. Split the character by CRT. Conductors multiply, giving exactly the displayed smaller cutoff, averaged with phase $\overline{\chi(r)}$ and weight $1/\varphi(D)$. Remove the phase after taking absolute values. Sum over $D,a,b$ before the dyadic estimate. The number of characters cancels the normalization.

## Limits

The discarded moduli still need a separate bound. Choose the underlying estimate before twisting. A constant interval weight may be destroyed by a twist. In the central convolution the paper moves $b$ onto the shorter factor so the longer one still clears the minimum-size threshold. I did not check the cubic uniformity or prime estimates.

## Tried on

- Yang–Mills (2026-12-28). ARGUED — No direct use. A coprime conductor splitting law for Wilson boundary sectors is missing.
- Elliott–Halberstam conjecture (2026-12-28). ARGUED, open for restricted classes only. Compare the saving to $2U^3V$ before lifting.
