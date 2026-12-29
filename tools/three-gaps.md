---
name: Recovering reflected prefixes from three unordered gaps
does: Recover a reversal ambiguity from aggregated mixed interval differences, then align all further observations.
use_when: Two disjoint marked intervals are visible but only the multiset of intervening and exterior gap lengths is known.
kind: rigidity
field: Combinatorial reconstruction
status: proved
checked: Codex checked the folded eliminations and outer-product inference by hand, not all unequal-order cases.
source: https://doi.org/10.5281/zenodo.25653902 (Lemma 6 and §§3.1–3.2, pp. 4–5)
found: 2026-12-26
---

## Statement

PROVED. Let \(n=7\) or \(n\ge9\). A symmetric matrix \(R\) over a rational polynomial ring indexed by \(0,\ldots,n\) has row zero vanishing and \(R_{ij}=R_{n-i,j}=R_{i,n-j}\). It is determined by the following data for integers \(x,y\ge2\), \(a,b,c\ge0\), sum \(n\). Sum
\[
 R_{a+x,c+y}-R_{a+x,c}-R_{a,c+y}+R_{a,c}
\]
over all six permutations of the gaps \(a,b,c\), including repeats.

## Why it works

PROVED. Subtract solutions. Zero gaps kill the interior diagonal. Gaps \(0,0,z\) give \(R_{xy}=R_{xz}+R_{yz}\) for \(x+y+z=n,\ z>0\). Cycling kills all triples with each length at least two. Fold indices to \(h=\lfloor n/2\rfloor\). Only \(t_j=R_{1j}\) and possibly \(u=R_{h-1,h}\) for even \(n\) remain. With \(z=1\), \(t_x+t_{x+1}=0\) for \(2\le x<h\), except that the last even equation gives \(u=t_{h-1}+t_h\). Odd \(n\) gives \(2t_h=0\).

CHECKED. For even \(n\), \(x=y=2\), gaps \(0,1,n-5\) give \(t_5=t_2+t_3=0\). At \(h=5\) use lengths \(2,5\) and gaps \(0,1,2\) to get \(t_2-t_3-t_4-t_5+u=0\), killing all but \(t_1\). Otherwise the recurrence leaves \(t_h=u\). In both parities lengths \(2,n-4\) and gaps \(0,1,1\) kill \(t_1\) via \(t_1=t_2+2t_3+t_4\). For even \(h\ge6\) or odd \(h\ge7\) with \(n=2h\), gaps \(1,h-5,h\) and lengths \(2,2\) leave a positive multiple of \(t_h\).

## Limits

ARGUED. Require both endpoint reflections separately. In a cut polynomial, remove the sum over further subdivisions of a gap by changing from \(z_g\) to \(H_g=\sum_{\alpha\text{ composition of }g}\prod_i z_{\alpha_i}\), triangular with leading \(z_g\). The formulas require both interval orders, with multiplicity.

## Tried on

- Stanley's tree reconstruction question (2026-12-26). PROVED for the source's equal-order paths in the stated range. Prefix sums \(v\) of a reversal-odd signal are reflection-even. At its first nonzero weight the data give \(vv^\top\), fixing \(v\) up to reversal. Later data give \(vw^\top+wv^\top\), fixing \(w\) using one nonzero coordinate of \(v\).
- Yang–Mills (2026-12-26). ARGUED. No use identified. The three-gap measurements are missing.
