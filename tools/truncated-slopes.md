---
name: Slope control by complementary truncated powers
does: Control every graded slope with an additive error independent of characteristic and degree.
use_when: A Frobenius diagonal gives symmetric powers truncated at p and tensor semistability is unavailable.
kind: bound
field: Vector bundles
status: proved
checked: CHECKED by Codex for the limiting slope estimate and top-line pairing
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-Pluricanonical-Iitaka-Fibrations-October-3-2026/build/sections/diagonal.tex#L71-L155 (truncated-power lemma) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-effective-log-Iitaka-fibrations-for-fourfolds-September-26-2026/build/sections/frobenius.tex#L62-L178 (curve version)
found: 2026-12-26
---

## Statement

**PROVED.** On a smooth projective curve of genus \(g\) over an algebraically closed field of characteristic \(p>0\), let \(E\) have rank \(\rho\ge1\) and least Harder–Narasimhan slope \(\mu_{\min}(E)\ge0\). Write \(A(E)=\operatorname{Sym} E/(v^p:v\text{ a local section})\), \(u=\rho(p-1)\) and \(G=\max(0,2g-2)\). For every \(0\le j\le u\),
\[
 -j(\rho-1)G/(p-1)\ \le\ \mu_{\min}(A_j)
 \le \mu_{\max}(A_j)\le(p-1)\deg E+\rho(\rho-1)G.
\]
The total rank is \(p^\rho\).

## Why it works

**PROVED.** For a rank-\(\rho\) bundle \(U\), cut the filtration of \(F^*U\) at the last gap exceeding \(G\). The second fundamental map from the upper subbundle to the quotient tensored with differentials is zero by slopes. In an identity-minor chart the remaining coefficients have zero differential, so the subbundle descends. The tail quotient has mean slope at least \(p\mu_{\min}(U)\), with all gaps at most \(G\). This gives a one-step loss \((\rho-1)G\), also when no cut is needed.

After \(e\) pullbacks twist by a line of degree \(\lceil2g-\mu_{\min}(F^{e*}E)\rceil\) to ensure generation by Serre duality. A quotient of the \(j\)-fold tensor becomes generated after \(j\) such twists. Divide degrees by \(p^e\) and pass to the limit. Pair degree \(j\) against \(u-j\) by multiplication into \((\det E)^{p-1}\).

## Limits

**CHECKED.** The divided geometric loss tends to \((\rho-1)G/(p-1)\), cancelling the factor \(p-1\) in the maximum degree. In coordinates a monomial has just one complement, with exponents \(p-1-a_i\). Elementary changes of basis fix the top monomial, and a diagonal matrix acts by the stated determinant. This duality needs the truncation. I did not recheck the geometric restriction theorem producing \(E\) in the application.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No use seen. The perfect top degree depends on an algebraic truncation which is absent for the Wilson character series.
- **PROVED · Uniform canonical index (2026-12-26).** Supplies the error uniform in the graded degree of the Frobenius diagonal. The rank must be fixed before varying the prime.
