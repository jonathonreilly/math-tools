---
name: "A common linear rule from small analytic samples"
does: "Turn a bound for tests small at given nodes into coefficients usable in every Hilbert representation."
use_when: "Analytic continuation must compare scalar data on different spaces with the same coefficients."
kind: "comparison"
field: "Constructive field theory"
status: "proved"
checked: "Scan author checked the graph extension and sharpened the coefficient estimate using the dual norm of the finite sample vector."
source: "Tong, https://hexagonmath.org/pdf/2612.06184v1#page=79, Lemma 12.1 and §12.4."
found: 2026-12-23
---

## Statement

Let $E$ be a complex normed vector space of bounded functions with the supremum norm, fix points $y_1,\ldots,y_N,z$ and take $A>0$, $\epsilon\ge0$. Suppose for every $f\in E$ and $M>0$, $\|f\|_\infty\le M$ and $\max_j|f(y_j)|\le M/A$ imply $|f(z)|\le\epsilon M$. There are coefficients independent of $f$ with $\sum |c_j|\le A\epsilon$ and $|f(z)-\sum c_jf(y_j)|\le\epsilon\|f\|_\infty$ for every $f$.

## Why it works

Evaluate on the graph of $f\mapsto(A f(y_j))_j$ in the maximum direct-sum norm. Extend the functional of norm at most $\epsilon$ by Hahn–Banach. Its first component bounds the residual. The dual norm on the sample coordinates is the sum of moduli. Apply the rule to matrix coefficients against arbitrary unit vectors for a vector version.

## Limits

The argument is existential. A scalar uniqueness result without a quantitative small-sample estimate gives no useful budget. A continuation to a boundary still requires a uniform modulus there.

## Tried on

- Yang–Mills mass gap (2026-12-23). Open for matching real-time field words. Check one common strip, one boundary modulus and the product of coefficient norms times the Euclidean discretization error. Divergence of this allowance kills the proposed estimate.
