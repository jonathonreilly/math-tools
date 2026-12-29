---
name: Compressing separated zeros to a progression
does: Reduces positivity of a linear functional on separated root products to unit progressions spanning zero.
use_when: A reflected product depends affinely on each squared distance to a root.
kind: comparison
field: Real polynomials
status: proved
checked: CHECKED by Codex by deletion, including the one-sided case and the derivative comparison below.
source: https://hexagonmath.org/2612.07625v1 §§3–4, Remark 3.3 and Lemma 4.1, pp. 4–6
found: 2026-12-28
---

## Statement

**PROVED.** Let \(F:\mathbb R[s]\to\mathbb R\) be linear with \(F(1)\ge0\), and \(P_X=\prod_{x\in X}(x^2-s^2)\). Then \(F(P_X)\ge0\) for every finite subset of the line with mutual distances at least one iff it holds for all \(X=q+\{0,\ldots,n-1\}\), \(n\ge1,\ 1-n\le q\le0\). For an upper bound on cardinality, test every length up to that bound.

**PROVED application.** For a real nonzero polynomial \(p\) with only real, simple zeros separated by \(M>0\), set \(P(s)=p(x-s)p(x+s)\) at any real \(x\). Then \(P'(u)\ge P'(v)\) for \(0\le u\le v,\ u+v\le M/2\).

## Why it works

**CHECKED.** Moving \(y\) to a closer \(y'\) reduces the functional by \((y^2-y'^2)F(P_{X\setminus\{y\}})\), nonnegative by induction. Reflect so a closest point \(a\) is nonnegative. Move it to zero if leftmost or \(a\ge1\) (in the latter case any left neighbor is at most \(-1\)). Pack neighbors outwards in order at unit spacing from this anchor. All move inward, all gaps stay legal, and the new hull contains zero.

For the application scale by \(2(u+v)>0\), so the new arguments sum to \(1/2\). Take \(F(f)=f'(u)-f'(v)\) in these units. Reflection of gamma factors gives \(2\pi^2P_X=(\cos 2\pi s-\cos 2\pi q)G\), with \(G=\prod_{c=q+n,1-q}\Gamma(c+s)\Gamma(c-s)\) counting both factors even if equal. Its logarithmic derivative is \(2s\sum_c f_c(s^2)\), \(f_c(t)=\sum_{j\ge0}((c+j)^2-t)^{-1}\). Hence \(G,G'\) increase. Replacing \(\cos 2\pi q\) by \(-1\) lowers the derivative difference. It then equals \(\sin(2\pi v)[K(v)-K(u)]\) for interior arguments, where \(K=\pi G(2-\sum_c f_c/f_{1/2})\) at \(t=s^2\) by the tangent expansion. For each \(c\ge1\) the termwise ratio is below one and increases in \(j\), but decreases in \(t\). Increasing \(t\) also shifts normalized denominator weights toward smaller \(j\) by likelihood ratio, so the average ratio decreases. Endpoints follow by continuity.

## Limits

**CHECKED.** The reduction needs positivity after deletion. Testing the top degree alone loses exactly that premise. The special-function identities are CITED standard inputs. Sharpness examples in §5 were not checked.

## Tried on

- **Yang–Mills (2026-12-28), ARGUED, untested.** No direct use. First exhibit a real-rooted transfer polynomial with a mesh in physical units. Degeneracy or roots crowding at the relevant shift kills this comparison.
