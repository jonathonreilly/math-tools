---
name: "Slow heat smoothing above a high degree cutoff"
does: "Exhibit functions with no low chaos but almost no relative heat decay in a prescribed subquadratic norm range."
use_when: "An argument substitutes an Lp degree estimate below two for orthogonal spectral decay."
kind: "counterexample"
field: "Analysis of Boolean functions"
status: "proved"
checked: "Scan author checked the variance change, projection cancellation and integration of the generator inequality."
source: "Heilman and Ivanisvili, https://arxiv.org/pdf/2612.36345#page=3, Theorems 1.1–1.2, Lemma 2.1 and §§3–4."
found: 2026-12-23
---

## Statement

For $1\le q<2$, $U,\epsilon>0$ and arbitrarily large integer $d$ there are a dimension and a nonzero real polynomial $f$ for standard Gaussian measure with Hermite degrees at least $d$, such that simultaneously for $1\le p\le q$ and $0\le u\le U$,
$$\|Nf\|_p<\epsilon d\|f\|_p,\qquad \|e^{-uN/d}f-f\|_p<\epsilon\|f\|_p.$$
Here $N$ multiplies chaos degree $j$ by $j$. The same holds for Walsh degrees and the number operator on a uniform sign cube.

## Why it works

Lift to a trigonometric polynomial, dilate by $r$ and remove degrees below $\lfloor br^2d\rfloor$ under a Gaussian of variance $s>b>1$. Each character has Poisson squared Hermite weights of mean at least $sr^2d$. Multiply the remainder by the density ratio to recover exact cancellation in the standard law. Choosing $s<\min(2,q'/2)$ controls the change of norm. The source iterates a strict gain on the generator quotient and transfers via multilinear blocks. Integrate the contraction semigroup for the second conclusion.

## Limits

Dimension can grow. At $p=2$ orthogonality gives the opposite estimate. The construction gives no counterexample for a fixed dependent spin law.

## Tried on

- Yang–Mills mass gap (2026-12-23). Failed as a generic argument for the R residual. First test a proposed low-degree removal on the independent Gaussian comparator. A dimension-free subquadratic decay factor strictly below one at time $u/d$ already fails there.
