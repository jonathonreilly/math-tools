---
name: A reversible excursion source for prescribed starts
does: Embed independent fixed-length walks from a chosen point in one reversible Poisson excursion batch.
use_when: One needs both prescribed starting points and comparison with a pinned Gaussian field.
kind: construction
field: Reversible Markov chains
status: proved
checked: Codex · telescoped the excursion weights and checked the source and killing marks
source: https://hexagonmath.org/2612.09396v1 §§3–4, adjustable source and energy comparison
found: 2026-12-29
---

## Statement

PROVED · Given a finite irreducible reversible transition matrix $P$, stationary law $\pi$, $D=\mathrm{diag}(\pi)$, $L=D(I-P)$, a start $x$, integer $T\ge1$, $a>0$ and $\lambda=1/T$, set
$$g=\lambda(L+\lambda D)^{-1}e_x,\quad v_i=\lambda\min(1,ag_i),\quad B=L+D\mathrm{diag}(v),\quad h=\mathbf1+a\lambda B^{-1}e_x,\quad s=Bh.$$
Use conductances $h_ih_j\pi_iP_{ij}$ including loops and connect a new root $o$ to $i$ with $h_i s_i$. From a Poisson number of iid return excursions from $o$ of mean $u\sum h_i s_i$, $u\ge0$, one can extract iid $T$-step $P$-walks from $x$ in Poisson number of mean $ua\lambda(1+\lambda)^{-T}$.

## Why it works

CHECKED · The inverse is positive by killing and irreducibility. $s=Dv+a\lambda e_x$, the interior degrees are $h_i^2\pi_i(1+v_i)$ and the grounded Laplacian is $\mathrm{diag}(h)B\mathrm{diag}(h)$. The $h$ factors telescope. Independently mark departure by its source fraction $a\lambda1_{i=x}/s_i$ and return by its killing fraction $\pi_i v_i/s_i$. Keep both marks. The surviving intensity is $ua\lambda$ times a walk killed before each next step with probability $v_i/(1+v_i)$. For paths surviving $T$ steps keep their prefixes with probability $\prod_{j<T}(1+v_{i_j})/(1+\lambda)^T$. This lies in $[0,1]$ and cancels the path-dependent survival bias.

## Limits

The embedded walks need not exhaust the excursion. The choice of $v$ allows averaging added energies via $\lambda z/(\lambda+z)\le z$ on the original Laplacian spectrum. I did not check the imported Gaussian cover comparison or extremal graph bounds.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) Untested for positive finite transfer truncations. First test whether adding the source preserves a uniform comparison of the physical Dirichlet form after the ground-state transform. A cutoff-dependent norm of $h$ or an unknown ground state blocks the transfer. No direct pressure estimate.
