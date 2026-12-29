---
name: Nonbacktracking bound for a compressed operator sum
does: Control a sum of self-adjoint operators by the spectral radius of walks with no consecutive equal labels and a projected square bound.
use_when: Repetition creates large diagonal terms and only the physical subspace has bounded square energy.
kind: decay-and-gaps
field: Analytic number theory and spectral graph theory
status: proved
checked: CHECKED by Codex by hand for both signs of the resolvent and the optimized bound.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Ordinary-two-point-correlations-of-multiplicative-functions-September-24-2026/final.pdf Part I §8, transfer lemma for self-adjoint matrices, §5 trace construction
found: 2026-12-22
---

## Statement

**PROVED.** Let $B_1,\ldots,B_N$ be self-adjoint on a finite-dimensional complex Hilbert space, $N\ge1$, $P$ an orthogonal projection. Suppose $\|B_i\|\le a$ and $\sum_i\|B_i v\|^2\le b^2\|v\|^2$ for $Pv=v$, with $a,b\ge0$. Set $M_{ij}=\mathbf1_{i\ne j}B_j$ on the direct sum of $N$ copies. Then
$$\left\|P\sum_i B_i P\right\|\le3\max(a,b,\rho(M)).$$
Here the notation means $P(\sum_i B_i)P$. No commutation is needed. For averaging over environments, $\rho(M)^{2k}\le\|M^k\|_{\rm HS}^2$ for positive integer $k$.

**CHECKED refinement.** If $b>0$, put $s=\max(\rho(M),a+b)$. The right side may be replaced by $s+b^2/(s-a)$. For $b=0$ the compressed sum vanishes.

## Why it works

For real $|u|<1/\max(a,\rho(M))$ the Hermitian operator
$$F(u)=I-\sum_i uB_i(I+uB_i)^{-1}$$
stays positive. A null vector $v$ would give $z_i=(I+uB_i)^{-1}v$ satisfying $uMz=z$. Thus continuity from zero excludes a sign change. Expand
$$F(u)=I-u\sum_i B_i+u^2\sum_i B_i^2(I+uB_i)^{-1}.$$
On the projected space the last quadratic form is at most $u^2b^2/(1-|u|a)$ times norm squared. Test both signs of $u=1/t$ with $t>\max(a,\rho(M))$. This gives $t+b^2/(t-a)$. Its derivative changes sign at $a+b$, so take a one-sided limit at $s$. Taking $t=2\max(a,b,\rho(M))$ gives the paper's bound for nonzero maximum.

## Limits

Use the full $M$ in this argument. Compression can be deferred for the square estimate only. A trace of $M^{2k}$ can cancel for a nonnormal operator. Even a norm bound below one need not control trace multiplicities.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, open and worth testing. Decompose a centered normalized physical slab operator on a finite representation truncation into self-adjoint patch contributions. Bound the squares only on the invariant vacuum complement. Keep signs inside the two paths making up $\|M^k\|_{\rm HS}^2$. Reject if the optimized expression stays at least one, the discarded representation tail cannot be bounded uniformly, or the proof gives the same strict margin for a massless abelian family. This targets the direct spectral criterion. [CHECKED · Identical pieces cannot improve a marginal norm](../work/openai/b00/commutator-test.md).
- ARGUED (2026-12-22) · Untested. For the Alon-type spectral problem for random lifts with matrix weights, try this reduction when immediate repetition dominates a trace estimate. Verify the uncompressed radius first.
- Yang-Mills mass gap (2026-12-29), row 2756, gpt-6.3-astra max, four sessions, author only, not checked. Worked out on the Wilson field, one trial. Tested the compressed sum on a small-energy vector. Outcome: FAILED to get contraction uniform in the low rates, end of §8.3. Its Rayleigh quotient can approach one even if the individual insertions are small. Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-toolkit-chains.md).
