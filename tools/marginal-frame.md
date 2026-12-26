---
name: Regularized Fourier frames for arbitrary marginals
does: Builds a Parseval frame with bounded synthesis coefficients and quadratic Lipschitz tail control for any law on an interval.
use_when: A marginal is atomic or ill-conditioned and the usual orthogonalization loses coefficient control.
kind: construction
field: Approximation theory
status: proved
checked: CHECKED by Codex for operator ordering, coefficient cost and tensor truncation
source: https://arxiv.org/pdf/2612.41251#page=22 (Appendix E.2–E.3, Lemma E.2, pp. 22–24)
found: 2026-12-26
---

## Statement

**PROVED.** For any probability $\lambda$ on $[-1,1]$, take the constant one and levels $j\ge1$ of at most $2j$ real functions each. They can be chosen to form a Parseval frame in $L^2(\lambda)$. Each level-$j$ function is a combination of the first $j$ pairs of $\lambda$-centred sines and cosines at frequencies $\pi k/2$, with Euclidean coefficient norm at most $j^2$. For any $a$-Lipschitz function the sum of squared analysis coefficients above level $j\ge0$ is at most $Ca^2/(1+j)^2$ with absolute $C$. Finite independent products give tensor frames. Reconstruction error squared from keeping any finite set is at most the discarded coefficient energy.

## Why it works

**CHECKED.** On mean-zero functions let $\Psi_j$ synthesize the centred columns. Put $A_j=j^4\Psi_j\Psi_j^*$, $B_j=I-(I+A_j)^{-1}$, $B_0=0$. These increase in operator order. Split $B_j-B_{j-1}$ spectrally into rank-one terms $\xi\xi^*$. Since each is bounded by $A_j$, testing on the inverse squared singular values applied to $\xi$ gives $\|\Psi_j^\dagger\xi\|^2\le j^4$ even with tiny singular values.

For centred $r$, the residual form $\langle r,(I-B_j)r\rangle$ minimizes $\|r-\Psi_j b\|^2+j^{-4}\|b\|^2$ over $b$. Reflect to period four and convolve with a normalized squared Fejér kernel of order $\lfloor j/2\rfloor+1$. The first absolute moment is $O(1/j)$, giving uniform error $O(a/j)$ and coefficient norm $O(a)$ by uniform Parseval. Recentring costs at most a factor two. Density yields strong convergence to identity. Tensor analysis is an isometry and its adjoint is contractive.

## Limits

No lower frame bound for a finite truncation on the entire space. Independence matters for tensorization. I did not check the final two-regime network width count.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, untested. Try on independent conditional link coordinates after fixing other links. Reject the direct tensor bound if conditioning leaves a shared plaquette or if the Lipschitz budget grows with the cutoff. This kinematic approximation alone works for Abelian variables too.
