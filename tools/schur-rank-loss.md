---
name: Recovering a rank loss from a Schur complement
does: Bounds a linear residual block using only the generic rank of a rational Schur complement.
use_when: A pivot block carries a free scalar parameter and the side blocks share variables.
kind: algebraic
field: Noncommutative rank and tensor rank
status: proved
checked: CHECKED by independent elimination and rank-nullity over the coefficient field.
source: https://hexagonmath.org/2612.05737v1 §2, Laurent series lemma and Schur compression proposition, §3
found: 2026-12-22
---

## Statement

PROVED, in reduced notation. Over any field $K$ take compatible matrices $P$ square of order $h$, $U$ with $h$ rows, $B$ with $h$ columns and $C$ the size of $BU$. Set
$$S=C-B(tI+P)^{-1}U,\quad \sigma=\mathrm{rank}_{K(t)}S,\quad d=\mathrm{rank}_K\binom UC.$$
For any linear projection of the output $\rho$,
$$\mathrm{rank}_K[\,\rho B\ \ \rho C\,]\le h-d+\sigma+\mathrm{rank}_K(\rho C).$$
Here one may take $K$ to be a rational function field in the other variables. Zero columns of $\rho C$ can be dropped. The resulting block can still be a linear pencil.

## Why it works

CHECKED. Put $z=1/t$. Reduce $C$ to a rank-$c$ identity corner. Eliminating this corner of $S$ over $K[[z]]$ costs only order $z^2$ in the bottom right because both off-diagonal blocks vanish at zero. Its first coefficient is $-BU$ from $\ker C$ to $\mathrm{coker}\,C$, of rank at most $\sigma-c$ by a leading minor. Projection modulo $\mathrm{im}(\rho C)$ can only lower this. Since $\dim U(\ker C)=d-c$, at least $d-\sigma$ dimensions of the pivot space map under $\rho B$ into $\mathrm{im}(\rho C)$. Adding back that image gives the bound.

PROVED application. Expose a row and column cover of $C$, project away the covered rows and recurse on this smaller linear block. The paper inducts on the defect from doubling. For a linear pencil of generic rank $r\ge1$ over an arbitrary field it obtains noncommutative rank at most $2r-\tfrac34 r^{1/4}$, also bounding the slice rank of its coefficient tensor. Generic rank is measured over the algebraic closure.

## Limits

ARGUED. The lost term is zero if $d=\sigma$. A coefficient-field kernel need not have a constant basis. Pass through a rank bound for the new pencil before using constant covers. I did not audit the induction constants or the CITED descent and tensor results.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. No direct use. A generic full-rank finite transfer truncation gives no saving and a near-zero singular value need not vanish.
- Asymptotic noncommutative versus ordinary rank (2026-12-22). ARGUED, open. Test for a proportional loss $d-\sigma$ in the balanced near-extremal case before expecting a linear defect.
