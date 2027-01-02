---
name: Cancellation by long torsion endpoints
does: Recover a truncated graded module after tensoring its complex with a common factor.
use_when: Free complexes over a one-variable polynomial ring have torsion pairs whose positions matter even when lengths agree.
kind: algebraic
field: Knot Floer homology
status: proved
checked: Codex checked the tensor basis change, the threshold equality and recovery from successive differences.
source: [Ribbon distance and Seifert forms](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.54/ribbon-distance.pdf) · §2, pp. 3–5, Lemma 2.1 through Corollary 2.3, and §5
found: 2026-12-29
---

## Statement

PROVED in the knot setting. Take finite free graded complexes over $R=\mathbf F_2[U]$, $\deg U=-1$, with homogeneous degree-zero differential after forgetting homological degree. Assume homology has one free generator of degree $f$ and multiplicities $b_{n,e}$ of $R/(U^n)$ generated in degree $e$, $n>0$. For integers $d\ge0$ set
$$L_d=z^f+\sum_{n>d,e} b_{n,e}(z^e+z^{e-n}).$$
Use ordinary integer coefficients. Then $L_d(C\otimes_R B)=L_d(C)L_d(B)$. The graded isomorphism type of $U^dH(C\otimes B)$ determines $U^dH(C)$ given $B$. Evaluation at one gives the ungraded version. For knots in $S^3$, use the associated Alexander-graded minus complex and connected sum. Unequal $L_d$ forces ribbon distance $>d$, even after any common summand.

## Why it works

CHECKED. Split off elementary pairs $\partial x=U^ny$ by homogeneous elimination, pivoting at the lowest exponent. For lengths $n\le l$ replace $y\otimes x'$ by $y\otimes x'+U^{l-n}x\otimes y'$. This is a cycle and the boundary of $x\otimes x'$ is $U^n$ times it. The other pair ends at $y\otimes y'$. Both lengths are $n$, so both drop at $d=n$ and below that threshold their four endpoints multiply out. From the image at $d$ read all later images, adding back the grading shift at each index. Cancel the nonzero common polynomial at every $j\ge d$. The eventual monomial gives $f$, and $(L_{n-1}-L_n)/(1+z^{-n})$ gives the generators at length $n>d$.

CITED tensor and cobordism formulas in the paper. A ribbon step of cost at most $d$ has inverse maps on the actual $U^d$ images, since both composites become identities there. This persists along a path.

## Limits

CHECKED scope. One threshold alone can forget the pairing of endpoints. A purely torsion common factor can vanish at high thresholds. I did not verify the Floer inputs or cable computations.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED, no direct use seen. The Wilson partition functions are scalar traces without this graded tensor decomposition. Even a common bulk factor would leave the winding contribution uncontrolled.
