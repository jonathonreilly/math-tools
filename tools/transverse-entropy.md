---
name: Recovering entropy when two transfer times move together
does: Turns a purity bound on one periodic box into a gap on larger rectangles by retaining the cost of growing a transverse side.
use_when: Positive transfer spectra give the same partition function on exchanging any time and space axis.
kind: multiscale
field: Spectral theory and statistical mechanics
status: proved
checked: CHECKED the one-side identity and the log-convex extrapolation by hand. CITED the paper's constants and Lean checks.
source: https://github.com/rgbeast/pc141-purity/blob/822c8f8000a00cc6bdd1eb2629b5e7045dd0e9fe/paper.pdf · G. I. Rubtsov, Theorem 1 and (7)–(10), 1 January 2027.
found: 2027-01-01
---

## Statement

**PROVED.** For discrete nonnegative transfer spectra with positive top, finite trace at time one, spatial cyclic symmetry and equality of periodic partition functions on axis exchange for all integer sides at least three, let $P=Z(2n;(2n)^3)/Z(n;(2n)^3)^2$. If $n\ge3\,500\,000$ and $P\ge15/16$, then on every spatial rectangle with sides $L_i\ge2n$,
$$
 -\log(\lambda_1/\lambda_0)\ge 1/(200n),\qquad
 \sum_{i>0}(\lambda_i/\lambda_0)^v\le e^{-v/(200n)}\quad(v\ge\max L_i).
$$
At $P\ge19/20$ replace 200 by 2.

## Why it works

**CHECKED.** Let $U=\log Z$ and $J(t,k)=U(t)-U(kt)/k$. This equals the integral of $tH(y)/y^2$ from $t$ to $kt$, with $H$ the decreasing entropy of the normalized spectrum. Set $h=4m,s=7m,k=1+1/m,a=h/s$ and grow a spatial side $s\to ks$. Subscripts 0 and 1 record the two shapes. Axis exchange cancels the starting long cost and gives
$$
 U_1(kh)-aU_1(ks)=k[U_0(kh)-aU_0(ks)]+akJ_1(s,k)-kJ_{\perp,kh}(s,k).
$$
**PROVED.** Bound the cooled first term by the two-level extremal comparison of §2. When simultaneous growth would exceed the budget, an earlier cube gives an upper bound on the transverse excited trace at $t_0$, while axis exchange gives a lower bound at $t\in(t_0,ks)$. Extrapolate the chord of its convex logarithm to $ks$ for a lower bound on the entropy in the subtracted term. The difficult case has three growing sides. Freeze each side on reaching its target.

## Limits

**ARGUED.** Hold the coupling fixed through all exchanges. The extrapolation uses one transverse spectrum at all three times. Distinct volumes can have arbitrarily unrelated slopes. A gap estimate alone cannot replace the earlier trace bound.

## Tried on

- Yang–Mills mass gap (2027-01-01) · **ARGUED · Applicable conditionally.** Test $h_n\le\log(16/15)$ in the actual four-dimensional SU(2) Wilson family. The threshold is looser than $0.01$. The premises still require a bounded physical scale.
