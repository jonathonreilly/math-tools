---
name: Gaussian exclusion by a Fourier moment gap
does: Bound the mass of a set avoiding a bilinear incidence independently of how close it comes to incidence.
use_when: A dimension cost comes from a tensor rank but concentration depends on singular-value spread.
kind: concentration
field: Extremal geometry
status: proved
checked: Codex checked the determinant bound, Fourier flatness and exponential interpolation. The random signed construction was not fully checked.
source: https://hexagonmath.org/2612.05775v1 §2 Lemma on the quadratic matrix map, §3 signed translations
found: 2026-12-22
---

## Statement

PROVED. Let $E$ be a real subspace of $k\times k$ matrices containing $I$, with orthogonal projection $P$ for the Frobenius product. For an integer $1\le r\le k$ require $\sum_{i=1}^r s_i(T)^2\le\|T\|_F^2/2$ for every $T\in E$ (decreasing singular values). Let $k$ be sufficiently large, $\ell=k^4$. In the set $\|XX^t/\ell-I\|_F\le1/2$ of $k\times\ell$ real matrices, any compact $A$ with $P(XY^t)\ne0$ for all $X,Y\in A$ has standard Gaussian probability $\le e^{-c r\ell}$ for an absolute $c>0$.

If $E$ is spanned by $A_j$ with $M=\sum A_j\otimes A_j$ positive semidefinite of rank $D$, there is a compact spherical set in dimension $D\ell^2$ requiring at least $e^{c' r\ell}$ parts of smaller diameter for an absolute $c'>0$.

## Why it works

For independent Gaussian $X,Y$, put $Z=P(XY^t)$ and $\phi(T)=\mathbb E[1_A(X)1_A(Y)e^{i\langle T,Z\rangle}]$. Two Cauchy–Schwarz steps removing indicators give $|\phi(T)|^4\le\det(I+4TT^t)^{-\ell/2}$. With $a=\|T\|_F^2/r$, either the first $r$ factors exceed $1+a$ or the tail contributes at least $r\log(1+a)$ to log determinant by the chord bound on $[0,a]$ and spread.

Integrate $\phi(\sqrt r U)e^{-z\|U\|^2}$ over $E$. The Fourier formula gives $(\pi/z)^{\dim E/2}\mathbb E[1_{A\times A}e^{-r\|Z\|^2/(4z)}]$. Compact avoidance makes this flat at $0^+$, however small the separation. Hence **every integrable Taylor coefficient vanishes**. At $j=\lfloor r\ell/16\rfloor$ the remainder is bounded by $\pi^{\dim E}z^j/j!$ using $(1+\|U\|^2)^{-r\ell/8}$. Take $z=r\ell/512$. Interpolate the resulting negative exponential with the positive Gaussian moment at $1/(8\ell)$, bounded by $2^{\dim E/2}$ on the covariance shell. CHECKED weights $1/1025,1024/1025$ cancel the exponent.

Normalize the array $M^{1/2}(X_a\otimes X_b)$ over all column pairs. Inner products before normalization are $\sum_j\langle A_j,XY^t\rangle^2$. Thus the forbidden pair realizes diameter $\sqrt2$. The shell has probability at least one half for large $k$.

## Limits

The rank of the Kronecker sum is distinct from the dimension of the matrix span. The paper uses signed translations so their product signs disappear from outer products while affecting spread. I did not verify the entire probabilistic spread proof. A null event of exact incidence does not imply flatness without separation.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct gap implication. Test the spread assumption on the smallest representation sector first. If the span contains a rank-one projector it fails for every $r\ge1$. Compact avoidance of vacuum overlap would also need separate proof.
- Borsuk's problem — ARGUED, optimize $r/\sqrt D$ by constructing other sign systems with the same product supports.
