---
name: Counting derivations of a moving annihilator
does: Lower bound the codimension of the sum of complementary kernel products by the generic defect plus the cost of its equations.
use_when: A generic span of multiples may have a cokernel and its dual pairing has small ranks.
kind: algebraic
field: Commutative algebra
status: proved
checked: CHECKED by Codex on the two field towers, the simultaneous annihilator and the rank conclusion.
source: https://hexagonmath.org/pdf/2612.08168v1 pp. 4–5, §2 Lemma 2.1 and Corollary 2.2
found: 2026-12-26
---

## Statement

PROVED. Let \(R=k[x_1,\ldots,x_n]\) be standard graded over an infinite field with \(n\ge1\), \(N(j)=\dim R_j\). Take generic forms \(f_i\) of fixed positive degrees \(d_i\) in a finite list. Fix \(T\ge0\). Keep only indices with \(d_i\le T\), put \(e_i=T-d_i\), and let \(b\) be the generic cokernel dimension of \((g_i)\mapsto\sum_i g_i f_i\) from \(\bigoplus_i R_{e_i}\) to \(R_T\). If \(b>0\), there is a nonzero \(\lambda\in R_T^*\) over an extension field such that, with
\[
 K_j=\{a\in R_j:\lambda(a R_{T-j})=0\},\quad k_j=\operatorname{codim}K_j,
\]
one has
\[
 b+\sum_i k_{e_i}\ \le C\ \le\operatorname{codim}_{R_T}\sum_{j=0}^T K_j K_{T-j}.
\]
Products are linear spans over the extension. CHECKED. The paper states the upper bound for each split. Its proof gives the displayed joint version.

In particular suppose for every nonzero functional over every extension, \(\operatorname{codim}(K_{e_i}K_{d_i})\le k_{e_i}/w_i\) with fixed \(w_i>0\). Then \(\sum_i w_i\ge1\) forces generic surjectivity. Taking \(w_i=N(e_i)/N(T)\) forces maximal rank whenever those bounds hold.

## Why it works

Over an algebraic closure \(F\) of \(k\), take all \(a\) coefficients \(c\) of the forms independent. Combine a basis of the dual cokernel over \(F(c)\) using \(b\) new independent parameters. The resulting coordinates of \(\lambda\) generate \(L/F\) of transcendence degree \(C\). Given \(c,\lambda\) recover the parameters by linear independence. In the other direction \(f_i\in K_{d_i}\) imposes \(k_{e_i}=k_{d_i}\) independent linear equations on disjoint coefficient blocks over \(L\). Hence \(a+b=C+\operatorname{trdeg}_L L(c)\le C+a-\sum k_{e_i}\).

The map \(D\mapsto D\lambda\) on \(F\)-derivations of \(L\) is injective. Differentiating \(\lambda(fg)=0\) with \(f,g\) in opposite kernels kills both terms from differentiating the factors. Thus **the same** derivatives annihilate every product. In characteristic zero a transcendence basis gives dimension \(C\). In characteristic \(p\), compare degrees over \(F(X^p)\) for a transcendence basis \(X\). Perfection and Frobenius give \([L:L^p]=p^C\). Adjoin generators one at a time over \(L^p\), skipping redundant ones. Each step has degree \(p\), since a smaller proper factor of \(z^p-\alpha^p\) recovers \(\alpha\) from its next coefficient. The resulting \(C\) generators have only the defining power relations, permitting arbitrary derivatives.

CHECKED. The assumed bounds give \(b\le C(1-\sum w_i)\) when \(b>0\). Use \(C\le N(T)\) only when the parenthesis is positive. With the dimension weights, the domain dimension gives the opposite inequality.

## Limits

Independence of coefficient blocks matters. Prescribed forms cost no free parameters. A generic assertion over the original infinite field follows from nonzero minors for any finite list of degrees. This argument still needs product estimates, for example [zero-cut fibers](zero-cut-fibers.md) or [two random splits](two-monomial-splits.md). I did not check the paper's full range of prescribed multipliers.

## Tried on

- Fröberg's conjecture (2026-12-26). PROVED reduction in the paper. For an unresolved degree, test the dimension weights first on functionals supported in few variables. A violated product inequality kills that criterion alone. Earlier syzygies can already preclude injectivity, so the direct maximal-rank criterion has limited scope.
- Yang–Mills (2026-12-26). ARGUED. No direct use. Gauge-constrained coefficients are far from generic, and rank leaves the sizes of small singular values free.
