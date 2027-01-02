---
name: A pointwise product minorant from a dominant Gram direction
does: Convert a nearly one-dimensional family of vectors with nonnegative inner products into a pointwise rank-one lower bound on its Gram kernel.
use_when: A comparison needs actual accepted mass and ordinary low-rank approximation allows negative residual entries.
kind: comparison
field: Positive integral operators
status: conditional
checked: Gram bound and norm estimates by hand, finite rational inequalities and blocked example in Lean by Codex
source: Local derivation in ../work/periodic-cuts.md §7, continuation of the separator test inspired by https://hexagonmath.org/2612.07822v1 §8
found: 2026-12-26
---

## Statement

ARGUED. Let $M(x,y)=\langle F_x,F_y\rangle\ge0$ almost everywhere on a probability space. The vectors are square integrable and measurable in a real separable Hilbert space with $\int\|F_x\|^2\,dx=1$. Choose a unit $e$ with $a_x=\langle F_x,e\rangle\ge0$. Write $s_x=\|F_x-a_x e\|$, $\delta=\int s_x^2\,dx\le1/2$, $\lambda=1-\delta$, and put
$$u_x=\sqrt{(a_x^2-s_x^2)_+}.$$
Then $u_x u_y\le M(x,y)$ and $\int u^2\ge1-2\delta$. If additionally $\int a_x(F_x-a_x e)\,dx=0$, then
$$\|M-uu^t\|_{\rm HS}^2\le2\lambda\delta.$$
On a cycle of an even number $k\ge2$ of such steps with $M>0$ almost everywhere, the probability of no product flag of [the periodic test](periodic-reset.md) is at most $(2\delta/\lambda)^{k/2}$.

## Why it works

CHECKED. When both floors are positive, Cauchy–Schwarz leaves $a_xa_y-s_xs_y\ge0$ and the difference of its square and $u_x^2u_y^2$ is $(a_xs_y-a_ys_x)^2$. Else use nonnegativity of the kernel. Integration gives the mass. Write $M=aa^t+B$ with $B$ the residual Gram operator. The additional orthogonality gives $Ba=0$, so $\|M\|_{\rm HS}^2\le\lambda^2+\delta^2$ since $B$ has trace $\delta$. Entrywise domination gives $\langle u,Mu\rangle\ge\|u\|^4$. Subtracting $uu^t$ leaves squared norm at most $\lambda^2+\delta^2-(\lambda-\delta)^2$. Bound the even residual trace by its Hilbert–Schmidt norm to power $k$ and the denominator below by $\lambda^k$. [Rational core](../work/2026-12-25/b20/BlockReset.lean).

## Limits

The orthogonality holds for a leading right singular direction of the row map. For an arbitrary direction only the pointwise and mass claims are given. The probability bound has content for $\delta<1/3$. This does not convert a small long-time tail into a product floor on one microscopic step.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Worked on the 128-bit counterexample at a longer time. For $M=T^{32}/\operatorname{Tr}T^{32}$ take rows of the normalized square root and the constant direction. At period 64, two steps give $f\le2((1+(3/5)^{32})^{128}-1)<1/3001$, while the microscopic test missed almost every flag at period 32. For a Wilson test use the half-slab rows and a positive trial vector. First check $2\int a^2>1$. Failure leaves the guaranteed mass zero. The [partial converse](../work/2026-12-25/b20/periodic-cuts.md) uses a spectral direction and a change of time length. It supplies no new estimate at weak coupling.
