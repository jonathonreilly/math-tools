---
name: Recovering up to sign with one invisible quadratic minor
does: Show that a deficient quadratic measurement map still separates a whole nonarchimedean ball up to sign.
use_when: The missing direction has rank above two and the remaining observables are even.
kind: rigidity
field: Local algebra and projection geometry
status: proved
checked: Codex checked both rank arguments and the graph-chart cancellation. No frame census was rerun.
source: https://doi.org/10.5281/zenodo.25643684 Appendix R.2–R.3, pp. 44–46, Lemmas R.9 and R.13
found: 2026-12-28
---

## Statement

**PROVED** in dimension four, **CHECKED** in the following generality. For odd prime $p$, let $f_i$ be even integral power series on $(p\mathbb Z_p)^m$. Write their reduced quadratic parts $h_i$ as linear measurements of $xx^T$ over $\mathbb F_p$. If the common kernel on symmetric matrices contains no nonzero matrix of rank at most two, equality of all $f_i$ implies $x'=\pm x$. In the source nine independent quadrics in four variables miss one rank-four direction.

## Why it works

**CHECKED.** Take the smaller valuation $e$ of the two vectors, unless both vanish. Divide the nonconstant outputs by $p^{2e}$ and reduce. Leading vectors $u,v$ satisfy $uu^T-vv^T$ in the kernel, hence $v=\pm u\ne0$. Align by evenness. In coordinates $x=p^e(\hat u+z)$ with $z\in(p\mathbb Z_p)^m$, the rescaled derivative at zero measures $uz^T+zu^T$. It too has rank at most two. Vanishing implies $z=0$ over the residue field by a nonzero coordinate of $u$ and odd characteristic. The first differing digit of two lifts would therefore give a nonzero differential, impossible.

**PROVED / CHECKED.** A typical blind direction arises when an involution is negative on a nondegenerate plane $W$ and positive on a two-dimensional complement $V_+$. Parametrize transverse graphs by $A:W\to V_+$. For squared projection of a label with components $w,z$ the first terms are $2\langle Aw,z\rangle$ and $\|A^Tz\|^2-\|Aw\|^2$ (adjoints for the forms). On summing a scalar function over each involution-stable class the odd part cancels. Each surviving quadratic uses squares or polarizations with a common row or column factor. It kills the determinant tensor testing the difference of the two mixed coefficients $A_{11}A_{22}, A_{12}A_{21}$. This tensor has rank four.

## Limits

**CHECKED.** Products of unsymmetrized linear measurements need not kill the determinant. A rank-two missing direction can be fatal, as with observing only $x_1^2,x_2^2$. Use [residue descent](residue-orbit.md) with exact lower-jet cancellation.

## Tried on

- **ARGUED · Phase retrieval (2026-12-28), open for other observation families.** Inspect the minimum kernel rank before demanding a full basis of quadratic measurements.
- **ARGUED · Yang–Mills (2026-12-28), diagnostic only.** For a proposed local coordinate recovery test the rank-two secants, then seek a quantitative smallest singular value. Even injectivity leaves arbitrarily bad conditioning and no pressure control.
