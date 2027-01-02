---
name: Subtracting the twisted ground level before squaring
does: Convert a full-period twist ratio to a bound on the leading twisted eigenvalue with only quadratic half-time contamination.
use_when: Twisted and ordinary transfer powers are positive and ordered in trace at two times.
kind: bound
field: Lattice gauge theory
status: proved
checked: Codex checked both branches and the residual square by hand
source: https://github.com/altair-veyr/su2-3d-lattice-gap/blob/5c88519c8559e01e7922325afd29680813f8ca6d/paper-new-2026-v3/paper.pdf §5.2, pp. 14–15, Lemma 5.3(A)–(D)
found: 2026-12-26
---

## Statement

PROVED. For even $h\ge4$, let $a_0=1\ge a_i\ge0$ and $1\ge b_0\ge b_i\ge0$ be ordinary and twisted spectra divided by the ordinary top. Suppose the power sums converge and $\sum b_i^t\le\sum a_i^t$ for $t=h/2,h$. Put $R_t=\sum_{i>0}a_i^t$, $r=R_{h/2}$, $1-2z=\sum b_i^h/(1+R_h)$ and $u=1-b_0^h$. Then
\[
 2z\le u+R_h,\qquad
 u\le U=1-\left(\frac{1-2z}{1+r}\right)^2,\qquad u(1-2r-u)\le2z+r^2 .
\]
If $2r+U<1$, use $u\le(2z+r^2)/(1-2r-U)$.

## Why it works

CHECKED. Keeping the top gives the first bound. Pull the largest half-power from the sum of squares to get $1-2z\le\sqrt{1-u}(1+r)$. Now remove this half-power **before** squaring. The remaining half-sum is at most $1+r-\sqrt{1-u}\le r+u$. Thus $1-2z\le1-u+(r+u)^2$. The preliminary ceiling selects the useful branch.

## Limits

A signed insertion by itself is not a positive twisted spectrum. The pressure comparison in the other axis and subsequent area-law constants in the paper are additional steps outside this check.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Open as a diagnostic of a proposed vortex estimate. Fail it by tensoring both spectra with the same gapless neutral sector. The ratio stays fixed but $r$ need not be small. This direction cannot establish the ordinary seed from flux alone.
