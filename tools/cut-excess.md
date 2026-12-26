---
name: Finite-size excess from a crosswise cut
does: Relates the price of joining rings to the purity of the open bond indices.
use_when: The limiting free energy is accessible but a finite-size remainder could conceal many low states.
kind: decay-and-gaps
field: Lattice models
status: proved
checked: Codex checked the one-cut and two-cut identities and the order of limits, without replaying the full converse.
source: https://github.com/Jehu-Lara/yang-mills/blob/128eead22451eaf123e01aa6a4a3ad0e70166c7b/G24/paper/uniform-gap-excess.tex L45–72, L128–149, L162–204
found: 2026-12-25
---

## Statement

PROVED (Lara). Let horizontal and vertical weights $w,k$ be real symmetric positive definite $q\times q$ matrices with all entries strictly positive. On a periodic row of length $L$, set $K=k^{\otimes L}$, $V(x)=\prod_i w(x_i,x_{i+1})$ diagonal and $T_L=K^{1/2}VK^{1/2}$. Take a real normalized leading vector $\Omega_L$ and leading eigenvalue $\lambda_L$. Set $f=\lim_L L^{-1}\log\lambda_L$, $E(L)=\log\lambda_L-Lf$. Split one horizontal bond as $w^{1/2}w^{1/2}$ in $n\ge1$ consecutive rows. Leave the split indices open on each side, divide by the periodic partition function and take infinite time at fixed $L$. The resulting density $\sigma_n$ satisfies
\[
 \operatorname{Tr}\sigma_n^2=
 \frac{\langle\Omega_L^{\otimes2},T_{2L}^n\Omega_L^{\otimes2}\rangle}{\lambda_L^{2n}}
 \le e^{-n(2E(L)-E(2L))}.
\]
If the second eigenvalue is at most $e^{-m}\lambda_L$ for one $m>0$ along unbounded even $L$, then $E(L)\to0$.

## Why it works

PROVED. Reading across columns gives positivity. Swapping the open indices of two replicas joins the two rings for precisely $n$ rows. The largest eigenvalue bounds the resulting matrix element. With a second opposite cut the swap of half rings gives a lower bound by the square of half-ring purity. A Schmidt coefficient bounded below, and decoupling of the cuts at each fixed $n$, exclude a positive limiting excess as $n$ increases. The paper uses the gap and a separate entropy bound to obtain these premises.

## Limits

CHECKED. The matrix with both cuts need not be positive. Strict positivity and invertibility matter to the column-removal estimate. Independent copies preserve the gap while multiplying the excess, so a gap size alone gives no universal box size.

## Tried on

- Yang–Mills (2026-12-25) — ARGUED, converse fails as a starting point since it assumes the gap. A transverse plane also has no fixed spin count. Keep crosswise gluing for a finite-volume comparison. Reject a bound whose constant grows with every transverse degree of freedom.
