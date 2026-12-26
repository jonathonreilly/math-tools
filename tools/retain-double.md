---
name: Keeping one double eigenvalue while splitting the others
does: Perturb a conformal sphere through a chosen double eigenvalue while making every other gap through a finite cutoff strict.
use_when: A path of eigenlines must exchange one adjacent pair without accidental degeneracies.
kind: construction
field: Spectral geometry
status: proved
checked: CHECKED by Codex by deriving the constraint kernel and the common-nodal-domain contradiction.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Three-Dimensional-Counterexample-to-Integer-Degree-Harmonic-Dimension-Comparison-September-26-2026/paper.pdf §2.3, splitting subject to a retained double eigenvalue (crossings.tex)
found: 2026-12-22
---

## Statement

PROVED. Let $g_0$ be the unit round metric on $S^2$, $d\mu=d\mathrm{vol}_{g_0}/(4\pi)$ and $h(w)=e^{2w}g_0/\int e^{2w}d\mu$ in the paper's open small $C^2$ neighborhood of zero in smooth real functions. Order eigenvalues of $-\Delta_h$ starting at $\lambda_1=0$ with multiplicity. At $w_*$ suppose $\lambda_i=\lambda_{i+1}>0$ is of exact multiplicity two. For any finite $q\ge i+1$, arbitrarily small smooth conformal changes preserve equality at these positions and make $\lambda_j<\lambda_{j+1}$ for $1\le j\le q$, $j\ne i$. The double's numerical value may move.

## Why it works

The two-dimensional Dirichlet form stays fixed. On an orthonormal pair $u,v$ in the double, the two traceless mass variations pair the perturbation with $Q(u,v)=(u^2-v^2,2uv)$ in normalized area. The two functions are independent by unique continuation (a dependence would factor into two real linear forms). The mean correction is scalar.

CHECKED. If every direction killing those pairings also acted scalarly on another repeated eigenspace, take an orthonormal pair $a,b$ there. Independence forces $Q(a,b)=TQ(u,v)$ for invertible real $T$. The negative horizontal ray including zero detects $a=0$. Under $T^{-1}$ it is another ray, whose inverse under complex squaring is one line. Thus $a$ shares its zero set with a nontrivial linear combination $f$ of $u,v$. On one common nodal domain choose signs positive. Truncating above zero puts both in $H^1_0$, so cross-testing gives $(\lambda_a-\lambda_f)\int af=0$, impossible.

Correct the splitting perturbation by two directions via the implicit function theorem. Their first derivatives vanish. Include the whole cluster containing $q+1$ and decrease the number of equal pairs while preserving previous strict gaps.

## Limits

Unrestricted conformal perturbations are essential here. A symmetry restriction may remove a required direction. The argument does not locate an initial double at a desired index. I did not verify the separate neighboring-degree construction.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. Wilson transfer spectra are constrained by gauge and space symmetries. A single bare coupling cannot realize the two free variation directions used here.
