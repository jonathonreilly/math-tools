---
name: Separating quadratic peaks in finite Toeplitz sections
does: Recover the complete leading eigenvalue clusters and their modulated sine spaces from a continuous symbol.
use_when: Several equal maxima compete and individual eigenvectors may rotate inside clusters.
kind: decay-and-gaps
field: Spectral theory
status: proved
checked: CHECKED by Codex for the filter identity and an exact tridiagonal instance
source: https://arxiv.org/pdf/2612.41330 · §II Theorem 1, §III Lemmas 1–5, pp. 3, 5–8
found: 2026-12-26
---

## Statement

**PROVED.** Let $(R_N)_{kl}=\int_{-\pi}^\pi\Phi(\omega)e^{i(k-l)\omega}d\omega/(2\pi)$ for $1\le k,l\le N$. The fixed continuous real symbol has maximum $M$ precisely at distinct $\omega_1,\dots,\omega_P$ on the circle, with $M-\Phi(\omega_q+\nu)=a_q\nu^2+o(\nu^2)$, $a_q>0$. List $a_q m^2$ for all $q$ and integers $m\ge1$ increasingly with multiplicities as $\kappa_j$. For decreasing eigenvalues, each fixed $j$ satisfies
$$M-\lambda_j=\pi^2\kappa_j/(N+1)^2+o(N^{-2}).$$
If $\kappa_J<\kappa_{J+1}$ the projector onto the first $J$ eigendirections differs by $o(1)$ in operator norm from that onto the span of the corresponding $e^{ik\omega_q}\sin(m\pi k/(N+1))$.

## Why it works

**CHECKED.** Zero-extend a vector $w$. With backward shift $S$, $z_q=e^{i\omega_q}$, set $D=\prod(1-z_q S)$, $D_q$ the product omitting $q$. The loss form is comparable to $\|Dw\|^2$ since the symbol ratio extends positively across each zero. Demodulate $D_qw$ by $z_q^{-k}$ and divide by $b_q=\prod_{p\ne q}(1-z_p/z_q)$. Its first difference is exactly $z_q^{-k}(Dw)_k/b_q$.

**PROVED.** Interpolate on mesh $1/(N+P)$ with amplitude $\sqrt{N+P}$. Loss $O(N^{-2})$ gives bounded Dirichlet energy and compactness. Outside windows of radius $L/(N+P)$ the squared Fourier norm is $O(L^{-2})$, so no norm is lost. Testing the limiting form against each sine gives the separate Dirichlet operators $-a_q\partial_x^2$. Min–max and orthogonality count complete clusters.

## Limits

No uniform remainder for moving peaks. The division by $b_q$ degenerates at collision. **CHECKED** for $\Phi=2\cos\omega$ the exact eigenvalues $2\cos(j\pi/(N+1))$ have the stated leading loss. I did not reprove the full compactness argument.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), diagnostic only.** A near-quadratic time covariance peak already creates finite-section splitting of order $N^{-2}$. Reject such splitting as evidence of a physical gap. The time covariance symbol need not be fixed under refinement.
