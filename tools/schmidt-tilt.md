---
name: Boundary concentration of Schmidt surprisal by a real tilt
does: Convert a unique global gap into a centered exponential moment bound for marginal eigenvalues.
use_when: Interactions inside the cut dominate the energy but can cancel exactly under conjugation.
kind: concentration
field: Quantum many-body theory
status: proved
checked: Codex checked the strip width, real-part cancellation and geometric series. The later area-law iteration was not certified.
source: OpenAI math, [§3, marginal moments](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-two-dimensional-area-law-from-a-global-spectral-gap-September-24-2026/build/sections/02-initial.tex#L15-L218)
found: 2026-12-22
---

## Statement

**PROVED.** On a finite tensor product of finite-dimensional spaces let $H=\sum_i h_i$, a finite sum of Hermitian operators of norm at most $c_0$ with designated supports $D_i$ of dimensions $d_i$. Assume a unique unit ground vector $\psi$ up to phase and gap at least $g>0$. For a cut $B$, set $B_*=1+\sum_{D_i\text{ crossing }B}\log^2(e d_i)$, $\theta=c_0/g$. Let $K=-\log p_j$ with probability $p_j$ on the positive eigenvalues of $\rho=\operatorname{Tr}_{B^c}|\psi\rangle\langle\psi|$, with multiplicities. For $|u|\le[32\sqrt{(1+\theta)B_*}]^{-1}$,
$$
 \log E e^{u(K-EK)}\le512e\,\theta B_* u^2 .
$$

## Why it works

**CHECKED.** Use $F=\rho^{-u/2}$ on its support and identity on the kernel, $M(u)=\operatorname{Tr}\rho^{1-u},\ v=F\psi/\sqrt M$, $\sigma=\operatorname{Tr}_{B^c}|v\rangle\langle v|$. Subtract the eigenvalue equation for $FHF^{-1}$. Interior terms cancel since $[F,\sigma]=0$. For a crossing term set $f(z)=\langle v,\sigma^zh_i\sigma^{-z}v\rangle$ on the support. A matrix-unit expansion has at most $d_i^2$ products. For Schmidt weights $s_j,s_k$ the coefficient has modulus at most $s_j+s_k$ when $|\Re z|\le1/4$. Row and column Cauchy–Schwarz give $2c_0d_i^2$ there and unitarity gives $c_0$ on the imaginary axis. Three lines gives $ec_0$ on $|\Re z|\le1/(8\log(e d_i))$.

Since $f(-\bar z)=\overline{f(z)}$, real increments start quadratically. At $z=-u/[2(1-u)]$ summing the even Cauchy bounds costs at most $128e c_0 B_*u^2$ in energy. The gap makes $M(u/2)^2/M(u)\ge1-128e\theta B_*u^2$. Taking logs costs at most a factor two and iterating the halving costs another two.

## Limits

**CHECKED.** The entropy $EK$ is uncontrolled. No lattice or local gap is needed. Interaction dimensions still enter, and only the real part of the first derivative vanishes.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), failed as a direct seed.** Using the transfer Hamiltonian would require an input gap and bounds on support dimensions. Removing a representation cutoff already spoils the displayed budget.
- **ARGUED · Three-dimensional area law (2026-12-22), open.** The fluctuation estimate carries over directly. A bound on the center still needs an independent mechanism.
