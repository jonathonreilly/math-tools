---
name: Conditional curvature from projection onto hidden curls
does: Identifies the unpredictable part of a local weak-coupling curvature by a finite-dimensional projection.
use_when: Link variations annihilate all visible tests and the one-face variance saturates the norm of a curl projection.
kind: local-to-global
field: Probability and lattice gauge theory
status: proved
checked: CHECKED the score argument and one-link calculation by hand. CITED the separate Wilson moment input.
source: https://github.com/rgbeast/pc141-curvature/blob/5aa057d7fd52d983f9f046d7c2d4bc6d882e8823/paper.pdf · G. I. Rubtsov, Theorems 1 and 3, Corollary 2.
found: 2027-01-01
---

## Statement

**PROVED.** On even periodic four-dimensional SU(2) Wilson cubes, let $\beta,J\to\infty$ with $\log\beta=o(J)$. Use fixed finite paths from a visible root to transport the imaginary quaternion parts of plaquette holonomies to that root and scale by $\sqrt\beta$, giving $F$. Hide a fixed finite set $D$ of links. Require visible vertices incident to visible links to form one connected component on the infinite lattice. Let $P$ project onto the closure of square-summable curls, $P_D$ onto curls of one-forms supported on $D$, each in three color copies. On every fixed patch the conditional law given visible links converges in expected $s$-th power of Wasserstein-$s$ distance to the Gaussian with the actual conditional mean and restricted covariance $P_D$, $1\le s<\infty$. The mean tends in distribution and moments to a centered Gaussian of restricted covariance $P-P_D$.

## Why it works

**PROVED.** Vary hidden links at scale $\beta^{-1/2}$. A bounded visible multiplier survives the identity $E[H(F(da)G-\partial_{da}G)]=o(1)$. The limiting curl isometry exhausts the variance because the Fourier projection has rank three on six equivalent face directions and each color coordinate has limiting variance $1/2$. For $v=(I-P_D)w$, $d^*v$ is a visible circulation. Decompose it in cycles and transport by visible paths. At first order this recovers $F(v)$. On $P_Dw$ the weighted identity determines the Gaussian characteristic function.

## Limits

**CHECKED.** A single hidden edge has a curl column of squared norm six. For an incident face its projection diagonal is $1/6$, leaving $1/3$ predicted variance per color. For a cubic hole of radius $R$ the limiting predicted variance of the scaled action is of order $R^{-8}$ only after first taking the weak-coupling limit at fixed $R$.

## Tried on

- Yang–Mills mass gap (2027-01-01) · **ARGUED · Open.** Test a proposed estimate for force prediction against the one-link calculation. Conditional laws with additionally observed noisy near links require a new argument. The theorem supplies no physical-scale rate and no bound uniform over growing observables.
