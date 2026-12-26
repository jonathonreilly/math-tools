---
name: Local recovery from typical spectra on three regions
does: Convert three entropy windows and a local filter into decoupling from every remote register at once.
use_when: A restoring map can be large in norm but its projection onto the target vector is controlled.
kind: local-to-global
field: Quantum area laws
status: proved
checked: Codex checked the partial trace order, inverse weights, polar estimate and the explicit errors. Construction of a local constraint filter was not audited.
source: OpenAI math, [§10, amplification and the adjoint identity](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-two-dimensional-area-law-from-a-global-spectral-gap-September-24-2026/build/sections/09-amplification.tex#L261-L561)
found: 2026-12-22
---

## Statement

**PROVED · Finite-dimensional reduction.** Let $\Omega$ be pure on $XYZ$. Let $P,T,Q$ be spectral projections of $\rho_X,\rho_Y,\rho_{XY}$ respectively on positive eigenvalues with $|-\log p-S|\le w$ for the corresponding entropy in nats. Assume each has failure probability at most $\delta$. Append copies $s,e$ of $X$. In a Schmidt basis write
$$
 \Omega=\sum_x\sqrt{p_x}|x\rangle_X\omega_x,\quad
 \phi=|0\rangle_X|0\rangle_s\sum_x\sqrt{p_x}|x\rangle_e\omega_x,\quad
 \eta=\Omega\otimes\sum_x\sqrt{p_x}|x\rangle_s|x\rangle_e .
$$
The blanks are fixed unit vectors. Define
$$
 R=\sum_{x\in P}p_x^{-1/2}|x\rangle\langle0|_s\otimes
 Q(|x\rangle\langle0|_X\otimes T),\qquad
 \Pi=|\Omega\rangle\langle\Omega|\otimes I_{se}.
$$
Then $\|R\|\le\exp((I(X:Z)+3w)/2)$ and $\|\Pi R\phi\|\le1$. Suppose a physical operator $L$ on $XY$ and a part of $Z$ satisfies $\|LR\phi\|\le1+a$, $\|L^*\Omega-\Omega\|\le b$ with $a,b\ge0$. There is a unitary $U$ supported on those registers and $s$, leaving $e$ untouched, with
$$
 \|U\phi-\eta\|\le d+\sqrt{2a+a^2+2d},\qquad d=3\sqrt\delta+b .
$$
For any untouched $J\subseteq Z$, the trace distance (half trace norm) between $\rho_{XJ}$ and $\rho_X\otimes\rho_J$ is bounded by the same number.

## Why it works

**CHECKED.** The square $R^*R$ has the blank projectors and the factor $\sum_{x\in P}p_x^{-1}T\langle x|Q|x\rangle T$. Use $Q\le e^{S(XY)+w}\rho_{XY}$ and $T\rho_Y T\le e^{-S(Y)+w}T$. Purity gives $S(X)+S(XY)-S(Y)=I(X:Z)$. For $M=\operatorname{Tr}_Y[(I\otimes T)\rho_{XY}Q]$, partial trace cyclicity inserts a second $T$, and $Q$ commutes with $\rho_{XY}$. Thus $0\le M\le\rho_X$. Expanding the projected vector gives a squared norm at most $\operatorname{Tr}M\rho_X^+M\le\operatorname{Tr}M\le1$, using the inverse on the support.

The factors $\sqrt{p_x}$ in $\eta$ cancel the inverse weights in $R^*L^*\eta$. This vector is the relabeling used in $\phi$ applied to $(P\otimes T)QL^*\Omega$. Telescope the three projections on $\Omega$ to get error $d$. Expanding the squared distance gives the stated radical for $\|LR\phi-\eta\|$. Extend the local polar factor in $LR=UH$ to a unitary. For $\xi=U^*\eta$,
$$
 (1+H)(\xi-\phi)=(H\xi-\phi)-(H\phi-\xi).
$$
The inverse has norm at most one. Restricting to $eJ$ now gives the simultaneous conclusion.

## Limits

**CHECKED.** There is no multiplier $\|R\|$ in the adjoint or polar errors. Finding $L$ is still substantive. The paper uses randomized products of positive constraints, fixes the ground vector, suppresses the orthogonal component, then localizes the product. It uses a global spectral gap. Typical projections on overlapping regions need not commute.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), untested.** Apply the polar step to a purification of the two-slice law. Test the projected norm and the adjoint error on that same purification. Using an assumed gap to obtain the filter would be circular.
- **ARGUED · Three-dimensional area law (2026-12-22), open.** Compare the log norm bound with the available collar width for localization. A surface-sized entropy cost can exceed that width.
