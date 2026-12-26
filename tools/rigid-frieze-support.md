---
name: Certifying tropical exchange by rigid support
does: Reduce many max identities to sign tests on Euler sums and a zero block of the extension matrix.
use_when: Two competing exchange defects have nonnegative expansions through dual one-dimensional extension spaces.
kind: rigidity
field: Higher cluster theory
status: proved
checked: CHECKED by hand here, the dual factorization and the two-slack maximum for odd d.
source: https://arxiv.org/pdf/2612.39921 Setup 0.1, Lemmas 4.5 and 4.10, Theorem 6.1 and §7
found: 2026-12-26
---

## Statement

**PROVED, odd case.** Let \(d\ge1\) be odd and \(k\) algebraically closed. Work in an essentially small Hom-finite \(k\)-linear Krull–Schmidt triangulated category with suspension \(\Sigma\). Take a \(d\)-cluster tilting subcategory \(\mathcal S\) stable under \(\Sigma^{\pm d}\) with its standard \((d+2)\)-angles. Put \(T=\Sigma^d\). Assume finitely many indecomposables up to isomorphism, each with endomorphism ring \(k\), and Serre functor \(T^2\) on \(\mathcal S\).

For integer-valued additive \(f\) compute
\(w_s=f(s)+\sum_{j=1}^d(-1)^jf(e_j)+f(Ts)\)
from the Auslander–Reiten angle \(Ts\to e_d\to\cdots\to e_1\to s\to T^2s\). Then the following are equivalent.

1. All \(w_s\ge0\) and \(\operatorname{Hom}(s,Tt)=0\) whenever \(w_s,w_t>0\).
2. For every indecomposable pair \(a,b\) with \(\dim\operatorname{Hom}(a,Tb)=1\), take exchange angles \(b\to x_d\to\cdots\to x_1\to a\xrightarrow{\gamma}Tb\) and the reverse with \(y_j,\delta\), having nonzero connecting maps. Then \(f(a)+f(b)\) equals the maximum of \(\sum_j(-1)^{j+1}f(x_j)\) and its \(y\)-analogue.

## Why it works

**PROVED.** Lemma 4.5 writes the first slack as \(\sum_s w_s\operatorname{rank}\operatorname{Hom}(s,\gamma)\), by counting simple factors in the image of the representable map. The other slack uses \(\delta\). Conversely the Auslander–Reiten tests give nonnegativity and \(f(Tu)+f(u)=0\) at positive weight. Expand the angle ending in \(1_{Tu}\) to force rigidity.

**CHECKED.** If \(\gamma\xi\ne0\) for \(\xi:u\to a\) with \(w_u>0\), duality gives a nonzero map \(\operatorname{Hom}(b,Tu)\to\operatorname{Hom}(b,Ta)\). It is onto by dimension, so \(\delta\) factors through \(Tu\). Every positive-weight object kills that composite by rigidity. Thus the slacks are nonnegative and one vanishes, exactly the maximum rule.

## Limits

**ARGUED.** The proof needs the one-dimensional target for surjectivity. For even \(d\) the source instead obtains factorization through ordinary \(K_0\). I did not reconstruct the categorical index machinery or verify the higher-type examples.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED, no direct use.** No exchange angles or one-dimensional dual obstruction spaces are evident in the full Wilson trace.
