---
name: Bounding periodic denominators by the largest repeated prime
does: Bounds the base-coprime part of every rational input denominator from a weighted digit sum.
use_when: A linear digit weight introduces a period factor and a squared geometric denominator.
kind: algebraic
field: Number theory
status: proved
checked: Codex checked the valuation argument by hand and enumerated binary prefixes and cyclic fractional parts independently. No Lean project replay.
source: https://doi.org/10.5281/zenodo.25648324 §§2–4, pp. 2–4, especially Theorem 4
found: 2026-12-26
---

## Statement

**PROVED.** Let \(g\ge2\) be an integer, \(0\le y<1\), and \(x=\sum_{i\ge0}g^{-i}\{g^iy\}=a/q\) in lowest terms with \(q>1,\ (q,g)=1,\ 0<x<g/(g-1)\). If \(y\) is rational then \(q\) has a square prime divisor. For \(R=\max\{p\text{ prime}:p^2\mid q\}\), the part \(b\) of the reduced denominator of \(y\) coprime to \(g\) divides
\[
 N=\operatorname{lcm}\big(q/\operatorname{rad}q,1,2,\ldots,R-1\big).
\]
Here \(\operatorname{rad}q\) multiplies the distinct primes of \(q\). If also \(g\mid a\), rational solvability is equivalent to finding a reduced \(0<u/b<1\) with \(b\mid N,\ (b,g)=1\) giving \(x\).

## Why it works

**CHECKED.** With canonical digits \(e_i\), each digit contributes \(i e_i g^{-i}\). Extend the eventual period backwards, obtaining \(y_*=u/b\) and \(x_*\). Finite edits change both values by base-power fractions, preserving \(b\). A terminating tail is impossible. For period \(P=\operatorname{ord}_b g\), put \(Q=g^P-1,\ V=\sum_{i=1}^P e_i^*g^{P-i},\ U=\sum_{i=1}^P i e_i^* g^{P-i}\). Then \(u/b=V/Q,\ x_*=(U+Pu/b)/Q\). Thus \(x-x_*\) is integral, since both denominators are coprime to \(g\).

For \(p^e\Vert b,\ v_p(P)<e\), the nonintegral term cannot cancel and \(v_p(q)=v_p(Q)+e-v_p(P)\ge e+1\). For the largest \(p\mid b\) this case is forced, since \(P\mid\operatorname{lcm}_{r^f\Vert b}r^{f-1}(r-1)\) over primes. All \(p\mid b\) are consequently at most \(R\). Every exception to the valuation test needs a larger \(r\mid b\) with \(p^e\mid r-1\), explaining the second list in \(N\). Finally \(UQ+PV\equiv0\bmod g\). When \(g\mid a\), the integer difference is divisible by \(g\) and strictly smaller than \(g\) in modulus.

**PROVED · closing an infinite digit search.** For \(g=2,q=9\) the bound leaves \(b=3\), with reference values \(8/9,10/9\). For the four possible numerators \(1,8,10,17\), retain all binary prefixes with \(R_j=9\cdot2^j(x-\sum_{i\le j}i e_i2^{-i})\in[0,9(j+2)]\). At depth ten all survivors have \(R_j=3j+8\) or \(6j+10\). The next residual \(2R_j-9(j+1)e_{j+1}\) forces respectively digit zero or one, switching lines forever since the wrong choice misses by \(3j-7>0\). Both alternating tails realize the residual. **CHECKED** all 1024 words and separately all 3072 grid points by summing eventual cycles of fractional parts, giving \(2,6,6,2\) solutions in order. See work/residues.log.

## Limits

Coprimality of the output denominator is essential for the integer difference. The periodic test alone misses prefixes when \(g\nmid a\), as at \(1/9\). The exclusions for the other eight ninths concern rational inputs. A residual search must retain multiplicities.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No use seen. A base expansion of a measured partition ratio gives neither an exact rational target nor the periodic input relation.
- **ARGUED · inverse weighted digit sums (2026-12-26), open.** For higher powers of the index, first check whether lower-order terms can cancel the putative largest-prime obstruction. The linear argument alone does not cover them.
