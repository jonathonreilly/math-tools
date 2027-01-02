---
name: Divisor stratification of a Fourier pullback
does: Bound multiplicity variance in a prescribed matrix entry by counting constrained pairs in annihilator cosets.
use_when: A frequency parametrization repeats over a composite modulus but a remaining product equation has unit factors.
kind: counting
field: Finite harmonic analysis
status: proved
checked: Codex checked the determinant elimination, Fourier normalization and both zero-coordinate strata.
source: https://arxiv.org/pdf/2612.35930v1 §1 Thm. 1.3, §4 Lemmas 4.1–4.2, §6 Prop. 6.2
found: 2026-12-26
---

## Statement

PROVED. In $R=\mathbb Z/n$, $n\ge3$ odd, take nonempty $A\subset R^\times$. Use all determinant-one matrices with entries $11,12,21$ in $A$. For a unit $t$ let $\nu(\alpha,\beta)$ count ordered products from this family with those entries $t,\alpha,\beta$. Write $D=\{(a,b,c,d)\in A^4:ab+cd=t\}$ and $M=\sum_{g,h\mid n,\ (g,h)\ne(n,n)}\min(g,h)$. Then
$$
\sum_{\alpha,\beta}|\nu-|A|^2|D|/n^2|^2\le n^2|A|^2 M|D|.
$$
For $D\ne\varnothing$, at least $n^2/(1+Mn^4/(|A|^2|D|))$ different products occur in this slice.

## Why it works

CHECKED. Use first row $(a,c)$ and second factor first column $(b,d)$. The two still free entries $x$ (first lower left), $y$ (second upper right) satisfy $ty+c=\alpha b,\ tx+d=\beta a$ by the determinant. With unitary Fourier transforms of indicators and $E=A^2$, orthogonality gives
$$
\nu=n\sum_{u,v}\widehat D(-\beta v,-\alpha u,u,v)\widehat E(tv,tu).
$$
Remove the origin, apply Cauchy–Schwarz, and use $\sum|\widehat E(tv,tu)|^2=|A|^2$.

Group by $g=(u,n), h=(v,n)$ including $(0,n)=n$. Repetition costs $gh$. Enlarge the frequencies to $hR\times gR\times gR\times hR$. Subgroup Plancherel gives the number of pairs in $D$ congruent coordinatewise modulo $(n/h,n/g,n/g,n/h)$, divided by $g^2h^2$. Per first point there are at most $hg$ choices for the next first two coordinates. For the last two, either fixes the other, giving $\min(g,h)$ choices. This cancels the repetition cost. Apply the second moment inequality to the total $|A|^2|D|$.

## Limits

No promise for an empty slice. Nonunits can invalidate both cancellation and the last matching bound. I did not check the separate representation-degree bounds.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Untested. The useful step would be to stratify repeated representation labels before paying a multiplicity cost. The unique completion already fails for unrestricted SU(2) tensor products with several output spins. No lattice estimate follows.
