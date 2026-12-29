---
name: Recover a Gram eigenvalue from two endpoint amplitudes
does: Computes a small positive eigenvalue using two tridiagonal eigenvectors at the same spectral parameter.
use_when: A simple commuting operator stays tridiagonal in an orthonormal polynomial basis.
kind: algebraic
field: Spectral theory
status: proved
checked: CHECKED by Codex — normalization and cofactor formulas by hand
source: https://hexagonmath.org/2612.09716v1 §5 Change of basis and the last component
found: 2026-12-28
---

## Statement

PROVED in the Hilbert matrix case. CHECKED general identity. Let $H$ be real symmetric positive definite, $T$ symmetric with simple spectrum commuting with $H$, $P$ upper triangular with $P^THP=I$, $J=P^{-1}TP$. For unit eigenvectors $v,w$ of $T,J$ at the same eigenvalue $\theta$ with $w_n\ne0$, the eigenvalue of $H$ at $v$ is
$$\lambda=P_{nn}^{-2}v_n^2/w_n^2
=P_{nn}^{-2}\det(\theta I-T_{<n})/\det(\theta I-J_{<n}),$$
where $<n$ means delete the last row and column. Irreducible symmetric tridiagonal matrices automatically have nonzero endpoint components.

## Why it works

CHECKED. $J=P^THTP$ is symmetric. Simplicity gives $Pw=cv$, so $c^2\lambda=1$. Compare last coordinates. The endpoint resolvent residues equal squared endpoint amplitudes. Their common characteristic polynomial derivative cancels. For $H_{ij}=1/(i+j+\alpha)$ indexed from zero, $\alpha>0$, the columns of $P$ are the orthonormal shifted Jacobi polynomials for weight $x^{\alpha-1}$. Their leading coefficients are $\sqrt{2j+\alpha}\,\Gamma(2j+\alpha)/(\Gamma(j+\alpha)j!)$.

## Limits

A shared spectral parameter need not have the same ordered index in $H$. Tiny amplitudes require relative errors in both representations. I did not rederive the turning-point connection formulas.

## Tried on

- Yang–Mills (2026-12-28). ARGUED — No direct application. First exhibit a simple commuting difference operator and a controlled triangular change of basis for the gauge-invariant transfer kernel. Neither follows from positivity.
