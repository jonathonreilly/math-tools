---
name: Synchronizing two exponents by commuting Euler derivations
does: Recover a unique common power making two one-variable functions affine from one intersection of multiplicative cosets.
use_when: A projective map preserves degree-p subfields but may distort lines by different powers.
kind: rigidity
field: Inseparable field theory
status: proved
checked: CHECKED by Codex using a bracket to recover the common eigenvalue, then differentiating the proposed normal form backwards. No formal check of the reconstruction theorem.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Reconstruction-from-Milnor-K-theory-modulo-the-characteristic-October-5-2026/paper.pdf (§3, Intersection and exponent) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Reconstruction-from-Milnor-K-theory-modulo-the-characteristic-October-5-2026/build/build/sections/03-intersection.tex#L14-L143
found: 2026-12-26
---

## Statement

**PROVED** Let \(F\) have characteristic \(p>0\), \(C=F^p\), \([F:C]<\infty\), and \([C(X,Y):C]=p^2\) for \(X,Y\in F^\times\). Take \(U\in C(X)^\times,\ V\in C(Y)^\times\). Exclude \(U\in C^\times X^j\) and \(V\in C^\times Y^j\) for every \(0\le j<p\). If
\[
 Z\in X\,C(Y/X)^\times\cap U\,C(V/U)^\times
\]
exists, there is a unique \(1\le n<p\) with
\[
 U^n=a+bX^n,\qquad V^n=c+dY^n,\qquad a,b,c,d\in C^\times .
\]
Each equality alone fixes \(n\). Thus along a connected graph of such comparisons the exponent is constant, provided each shared vertex keeps its pair of projective classes.


## Why it works

**PROVED** On the basis \(X^iY^j\), \(0\le i,j<p\), let \(D_X,D_Y\) multiply by \(i,j\) respectively. These are derivations since powers \(X^p,Y^p\) are constants. Put \(A=U/(D_XU)-1,\ B=V/(D_YV)-1\). An eigenvector in either one-variable field is a single monomial, so the derivatives are nonzero and neither \(A\) nor \(B\) is constant. Both \(\delta=D_X+D_Y\) and \(\eta=(1+A)D_X+(1+B)D_Y\) send \(Z\) to \(Z\) by annihilating the respective ratios.

**CHECKED** Apply \(\eta-\delta\) and \([\delta,\eta]\) to \(Z\). The two rows \((A,B),(D_X A,D_Y B)\) kill the same nonzero column \((D_X Z,D_Y Z)^t\), whose entries sum to \(Z\). Hence \(D_X A/A=D_Y B/B\in C(X)\cap C(Y)=C\). Distinct monomial eigenvalues give \(A=sX^m,\ B=tY^m\) for the same \(0<m<p\). Put \(n=p-m\). The logarithmic derivative of both \(U^n\) and \(X^n+sX^p\) is \(n/(1+sX^m)\). Their quotient lies in the kernel \(C\) on \(C(X)\). Repeat in \(Y\). Conversely \(U^r=a+bX^r\) implies \(A=a/(bX^r)\), fixing \(p-r=m\).


## Limits

Independence separates the two fields. Without the monomial exclusion, \(U=X,V=Y\) satisfy the intersection but cannot have nonzero constant terms. For producing \(Z\), an intersection of ordinary two-dimensional spans suffices. For example \(bX-aY=b(X+a)-a(Y+b)\) when \(a,b\in C^\times\). The argument does not use division by 2 and includes \(p=2\).


## Tried on

- **ARGUED** Yang–Mills (2026-12-26), no use identified. Even exact homogeneity of two observables supplies neither the finite eigenvalue list nor the disjoint constant-field condition.
