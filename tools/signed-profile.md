---
name: Making a signed Dirichlet form monotone by deforming a profile
does: Choose a localized oscillating solution while excluding near-zero modes of the punctured operator.
use_when: The edge signs admit an additive vertex representation and the absolute edge weights control the mass.
kind: construction
field: Discrete spectral theory
status: proved
checked: Verified the lattice sign recurrence, path loss, inertia comparison and excluded length (Codex, by hand)
source: OpenAI 261 [§4, calibration and choice of profile parameter](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Pure-Point-Spectrum-for-the-Two-Dimensional-Anderson-Model-at-Every-Positive-Disorder-September-23-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED in a square. CHECKED transferable criterion. On a finite undirected graph with interior $J$ of size $n$ and pinned boundary, choose nonzero real $\psi_x(u)=p_x e^{u f_x}$ on all vertices, $u\in I$, with $f_x+f_y=\operatorname{sgn}(p_xp_y)$ on edges touching $J$. Define

$$
 A=\operatorname{Adj}_J-\operatorname{diag}_{x\in J}\sum_{y\sim x}\psi_y/\psi_x,\quad
 \Psi=\operatorname{diag}_J\psi,\quad W=\Psi^2 .
$$

Assume for some $W_0>0$ that $W_0\le W(u)\le C W_0$ as forms. Suppose the Dirichlet energy with weights $|\psi_x\psi_y|$ is at least $\lambda W(u)$ for all $u$, $\lambda>0$. For $t>0$ the set where $A(u)$ has an eigenvalue in $[-t,t]$ has length at most $2Cnt/\lambda$. A longer interval yields an inverse with norm below $1/t$.

## Why it works

CHECKED. Test zero-extended vectors in $Q=-\Psi A\Psi$. Each edge contributes $\psi_x\psi_y|\alpha_x-\alpha_y|^2$. Its derivative replaces the signed weight by its absolute value. Thus $Q(u_2)-tW(u_2)>Q(u_1)+tW(u_1)$ if $u_2-u_1>2Ct/\lambda$. Congruence preserves inertia. Once the $k$-th ascending eigenvalue of $-A(u_1)$ is at least $-t$, the corresponding ordered value at $u_2$ exceeds $t$. Sum the $n$ diameter bounds.

PROVED construction. On the square of radius $L$ pin the origin and outer neighbors. Take $p_x=e^{-\nu |x|_\infty}\cos(\theta(x_1+x_2)+\phi)/\cos\phi$, with $\theta/\pi$ rational, avoiding zeros by $\phi$. Along integer layers $k$ solve $f_{k+1}=\operatorname{sgn}(p_kp_{k+1})-f_k$ using carrier signs and $f_0=0$. Then $|f_k|\le|k|$. For $|u|\le c/L$ the profiles are comparable in modulus. Paths decreasing the coordinates to zero have length at most $2L$ and edge weights at least a constant times the starting squared value. Path Cauchy–Schwarz and summing over $O(L^2)$ starts give $\lambda\gtrsim L^{-3}$. Thus $t=L^{-7}$ suffices for large $L$.

## Limits

CHECKED. In a general even cycle the alternating sum of prescribed edge signs must vanish. A four-cycle with adjacent vertex signs $+,+,-,-$ fails. To keep the potentials $v_x=E-\sum_{y\sim x}\psi_y/\psi_x$ in $(-h,h)$, first arrange $|E-4\cos\theta|<h$, then choose $\nu,c$ sufficiently small. I did not verify the full subsequent sampling argument.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, diagnostic only. Test whether the signed coefficients of a finite recoupling sector admit the edge equation around its shortest even loop. Failure precludes this deformation. Even success would select one good parameter, with no guarantee for the physical coupling.
