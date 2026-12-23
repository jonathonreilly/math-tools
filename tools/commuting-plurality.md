---
name: Repair by commuting local predictions
does: Converts small average prediction error into exact agreement with a fixed large set of rules.
use_when: Predictions commute and the distribution of individual reads still mixes after deleting bad rules.
kind: local-to-global
field: Property testing
status: proved
checked: Reader checked the exceptional-set count and the common-rule choice at every stencil. The full verifier was not audited.
source: Low-degree test, steps 1–4 https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000184-pcp-by-determinants/tex/lowdegree.tex#L20-L82 | Bias after deletions https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000184-pcp-by-determinants/tex/directions.tex#L38-L57
found: 2026-12-22
---

## Statement

PROVED · Finite form of the correction step. On a finite abelian group \(X\), take a finite nonempty family of linear predictors on functions into a finite vector space. Each \(T\) is a fixed scalar linear combination of \(k\ge1\) translations. All probabilities are uniform. Put \(c=1/[4(k+1)]\), \(0<r\le c^3/8\). Suppose \(\Pr_{T,x}[Tf(x)\ne f(x)]\le r^2\). Retain exactly the rules with individual error at most \(r\). Suppose the average \(A\) of the \(k\) **unweighted** translation reads over the retained rules contracts centered real \(L^2\) by at most \(c^3/2\). There is \(f^*\) within Hamming fraction \(4r\) of \(f\) fixed by every retained rule. At most fraction \(r\) of the rules were removed.

## Why it works

CHECKED · For the current \(g\) put \(e_T=I-T,\ b_T=1_{\{e_Tg\ne0\}},\ b=\mathbb E_T b_T\), and let \(\delta=\max_T\mathbb E b_T\le r\) over retained rules. Replace \(g\) by the pointwise plurality \(g'\) of \(Tg\), breaking ties arbitrarily. It changes at most \(2\delta\) of the sites. For \(u=b,b_T\), Chebyshev gives \(\Pr(Au>c^2)\le c^2\delta\) since \(\operatorname{Var}(Au)\le c^6\delta/4\).

Where \(Ab\le c^2\), the chance a prediction misses the plurality is at most the disagreement of two independent predictions. Commutation gives \(Tg-Sg=T e_S g-S e_T g\), so this is at most \(2k c^2\le c\). Fix \(S\). Outside at most \((k+2)c^2\delta\) sites, this plurality estimate holds at the center and all \(k\) reads of \(S\), and \(Ab_S\le c^2\) at the center. Since \((k+1)c+kc^2<1\), one \(T\) agrees with \(g'\) on those sites and has \(T e_S g=0\) at the center. Then \(e_S g'=e_S T g=0\) there. Thus the maximum error halves. Integrality ends the iteration and changes sum to at most \(4r\).

## Limits

PROVED · In the note the rules interpolate from \(d+1\) points on a line. Small Fourier bias after trimming gives mixing. A rare extra direction of higher rank can falsify global low degree while the average test still passes. Do not reinstate deleted rules.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, no direct use. Neighboring conditional expectations generally do not commute. Test the commutator on a two-plaquette observable before attempting a repair iteration.
