---
name: Purity from one symmetry block and a binary correlation
does: Control the full fourth-trace defect by the same-sign conditional defect and a single sign correlation.
use_when: A reflection-positive transfer kernel commutes with an involution exchanging two halves of the state space.
kind: decay-and-gaps
field: Transfer operators and information theory
status: claimed
checked: Hand proof, equality cases and failure without positivity. Rational algebra in Lean (Codex)
source: https://hexagonmath.org/2612.08048v1 §2, Lemmas 4–5 motivate the cut only. Extension here and in ../work/Fold.lean
found: 2026-12-26
---

## Statement

CHECKED by hand, derived here. Let $M$ be a real symmetric, entrywise nonnegative Hilbert–Schmidt kernel of norm one on a probability space. Use the pointwise square $M(x,y)^2$ as the joint density of $X,Y$. A measure-preserving involution $J$ obeys $M(Jx,Jy)=M(x,y)$ and flips a measurable sign $\sigma=\pm1$. Set
\[
 \rho=\mathbb E[\sigma(X)\sigma(Y)],\qquad L=1-\operatorname{Tr}M^4 .
\]
Identify the negative half with the positive half by $J$, using the **restricted** reference measure. In that decomposition
\[
 M=\begin{pmatrix}aU&bV\\ bV&aU\end{pmatrix},
 \qquad 4a^2=1+\rho,\quad4b^2=1-\rho .
\]
Here $a,b\ge0$, $U,V$ are symmetric of Hilbert–Schmidt norm one. A zero block can use any normalized symmetric placeholder. In particular $U$ is the square root of the density conditional on $++$ when this cell has positive mass. Put $r=\operatorname{Tr}U^4$, $s=\operatorname{Tr}V^4$, $\delta=1-r$.

If $M$ is **also positive semidefinite as an operator**, then $0\le\rho\le1$ and
\[
 \boxed{\quad\frac{\rho^2+\delta}{2}\le L
 \le\big((1+\rho)\sqrt\delta+\rho/\sqrt2\big)^2
 \le 2(1+\rho)^2\delta+\rho^2 .\quad}
\]
No minimum atom, lower spectral gap or dimension factor enters. For general symmetric $M$ under the first hypotheses the exact formula is
\[
 L=\frac{\rho^2}{2}
 +\frac{(1+\rho)(2-\rho)}4(1-r)
 +\frac{(1-\rho)(2+\rho)}4(1-s)
 +\frac{1-\rho^2}{8}\left(3\|U^2-V^2\|_{HS}^2+\|UV-VU\|_{HS}^2\right).
\]

## Why it works

CHECKED. Identical diagonal blocks and identical off-diagonal blocks follow from the involution. Their squared norms are the four cell masses. In the even and odd subspaces $M$ acts by $E=aU+bV$ and $O=aU-bV$. Add their fourth traces. With $c_0=\operatorname{Tr}U^2V^2$, $f_0=\operatorname{Tr}UVUV$ this gives
\[
 1-L=2a^4r+2b^4s+8a^2b^2c_0+4a^2b^2 f_0 .
\]
The two squared norms in the formula are $r+s-2c_0$ and $2(c_0-f_0)$, proving the identity. The lower bound follows for $\rho\ge0$.

For the upper bound, positivity gives $E,O\succeq0$. Put $x=\|E\|_{HS}, y=\|O\|_{HS}, p=xy$, so $x^2+y^2=1$, $2p^2\le L$ and $t=\operatorname{Tr}EO=\rho/2\ge0$. Three inequalities suffice.
\[
 k=\operatorname{Tr}(E^3O+EO^3)\le t,\qquad
 c=\operatorname{Tr}E^2O^2\le pt,\qquad
 f=\operatorname{Tr}EOEO\le t^2 .
\]
Indeed $0\le E^2\le xE$, $E^3\le x^2E$ and similarly for $O$. Take traces against positive factors, one substitution at a time. For the last bound use the positive trace-class operator $E^{1/2}OE^{1/2}$, whose squared trace dominates the trace of its square. Equivalently prove these finite-dimensionally and compress both operators along common increasing finite-dimensional subspaces of their separable joint support. Hilbert–Schmidt convergence preserves all the traces used here.

Now $E+O=2aU$. Expanding its fourth trace gives
\[
 (1+\rho)^2\delta=(1+\rho)^2-(1-L+4k+4c+2f)
 \ \ge\ L-2p\rho+\rho^2/2
 \ \ge\ (\sqrt L-\rho/\sqrt2)^2.
\]
The first upper bound follows, with equality for rank-one $E,O$ whenever their blocks satisfy the hypotheses. For example $E=xP,O=yP$ with $P$ a nonnegative rank-one orthogonal projection, $x\ge y\ge0$, $x^2+y^2=1$ gives $\delta=0,\ L=\rho^2/2$. The last bound uses $(u+v)^2\le2(u^2+v^2)$.

CHECKED scope. [Lean source](../work/2026-12-26/b12/Fold.lean) and kernel log verify the rational polynomial identities and bounds from the stated scalar trace relations, including the square-root step conditional on the square equations. Operator positivity, spectral facts, and the Wilson realization are hand arguments. No priority claim.

## Limits

CHECKED two failure cases, written as normalized matrices in counting coordinates. For zero correlation take $a=b=1/2$. If $U=V=I_2/\sqrt2$, a hidden common bit gives $L=1/2$ even with positivity. If $U,V$ project onto distinct coordinate axes, then $r=s=1$ yet $L=3/4$. The odd block has a negative eigenvalue. Even knowing both conditional purities fails without the missing hypothesis. A single block can still contain nearly all the original analytic difficulty.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Shortlist, open. On a periodic Wilson box use two slices half a period apart and a sign flipped by the same center transformation on both slices. Taking the short side divisible by four makes the half kernel an operator square. The sufficient condition per doubling is $1600[2(1+\rho)^2\delta+\rho^2]\le1$. Conversely the first axis alone vetoes the whole box when $4(\rho^2+\delta)>1/100$. Measure the conditional defect before investing in sign decorrelation. The [worked test](../coverage/2026-12-26.md) specifies the sign, Haar measure, four rectangular boxes and missing uniform input.
- Transfer-matrix models with a global spin flip (2026-12-26) — ARGUED. Tests whether a two-state fit hides a slow mode within one phase. A fair independent sign tensor a copied bit is the first countertest. No claim about the critical point of a specific model.
