---
name: Lower bounds on product spaces by distributing Taylor exponents
does: A shifted interior lattice criterion bounds a full section space above and a fixed-degree product space below by the same convex volume.
use_when: A graded series need not be normally generated and its index or degree varies.
kind: counting
field: Algebraic geometry
status: proved
checked: CHECKED by Codex for simultaneous coordinate rounding and the unit-box constants
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-Cartier-sections-for-Fano-type-contractions-September-25-2026/build/sections/C-cutoff-fields.tex#L993-L1020 (§ on adjoint Taylor exponents) | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-Cartier-sections-for-Fano-type-contractions-September-25-2026/build/sections/C-cutoff-fields.tex#L1238-L1299 (§ on the uniform jet count)
found: 2026-12-26
---

## Statement

**PROVED.** In a graded linear series of finite-dimensional spaces $V_j$ of germs in $p\ge1$ regular parameters over $\mathbb C$, with products in summed degree, take total-degree then lexicographic initial exponents $\nu$. Let $K$ be the closed convex hull of $\nu(s)/j$ over nonzero $s\in V_j$, $j>0$. Suppose $K$ is bounded and contains $\Sigma=\operatorname{conv}(0,e_1,\ldots,e_p)$. Fix an integer $t>1+2p$ and require that every nonnegative integral $\alpha$ with $\alpha+\mathbf1\in\operatorname{int}(tK)$ occurs in $V_t$. Then for every integer $n\ge1$,
$$
 \dim V_n\le(n+p)^p\operatorname{vol}K,\qquad
 \dim\operatorname{span}(V_t^n)\ge n^p\operatorname{vol}K.
$$
The paper supplies the hypotheses for $V_j=H^0(X,jN)$ on a projective $\mathbb Q$-factorial Fano type $p$-fold in characteristic zero, $N$ nef big integral Weil with birational system, a klt effective rational boundary $\Delta$ with $K_X+\Delta\sim_\mathbb Q0$, at a general smooth point off the supports in compatible trivializations.

## Why it works

**CHECKED.** Leading monomials have one-dimensional graded pieces. Unit boxes based at the degree-$n$ exponents fit in $nK+p\Sigma$. Conversely write $x\in K$, $x_i=a_i+f_i$ with $a_i=\lfloor x_i\rfloor$. Among $n$ rows put $a_i+1$ in exactly $\lfloor nf_i\rfloor$ rows of column $i$, and $a_i$ in the rest. Each row $\alpha$ has $0<\alpha_i+1-x_i<2$, including integral coordinates. Thus $\alpha+\mathbf1\in x+\operatorname{int}((t-1)\Sigma)\subset\operatorname{int}(tK)$. Products attain every $\lfloor nx\rfloor$, whose unit boxes cover $nK$.

## Limits

The shifted realization is stronger than asymptotic density. Holes at degree $t$ can destroy the lower bound. The paper's weighted blowup and multiplier-ideal lifting that produce realization were not checked. The count does not assert that products fill $V_{nt}$.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED.** No direct use. Growth of a polynomial boundary algebra by itself gives no spectral weights.
- **Effective nonvanishing (2026-12-26), ARGUED, untested.** Test a proposed adjoint linear series first at the shifted lattice points missing in its first few powers. The birational hypothesis precludes using the stated geometric case to produce a first section from scratch.
