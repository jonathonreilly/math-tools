---
name: Paying a branching loss with two active Casimir sectors
does: Close a recursive norm bound using exponential moments of the missing Casimir mass and child imbalance.
use_when: A positive compression splits into independent child operators with commuting sector labels.
kind: multiscale
field: Representation theory and random permutations
status: proved
checked: Recomputed the scalar entropy defect, the split probability and the prefactor slack (Codex, by hand)
source: OpenAI 238 [§8, transversal split estimates and induction for the operator norm](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Routing-densities-and-representation-contraction-for-Thorp-sweeps-September-26-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED for the transposition Casimir. CHECKED conditional criterion. Use $\eta>0$. Set $\Phi_n(c)=(c/n)(2+\log(n^2/c))$, $\Phi_n(0)=0$. Let $n=2m,\ 0<c\le n^2$. Suppose the norm to bound is the supremum of Rayleigh values in a family of unit vectors. For each, let $c_0,c_1\in[0,m^2]$ be child spectral values with their joint probabilities in that vector. Assume the Rayleigh value is at most

$$
 \mathbb E B^{-z}\exp[-\eta(\Phi_m(c_0)+\Phi_m(c_1))],\quad
 z=\#\{i:c_i>0\},\quad 1<B\le2.
$$

Put $D=c-2(c_0+c_1),\ R=c_0-c_1,\ L=2+\log(n^2/c)$. Suppose $|D|\le c$, $\Pr(z=2)\ge3/4$ and
$\mathbb E e^{2aLD/n},\mathbb E e^{8aR^2/(nc)}\le C$
for fixed $a>0,C\ge1$. Then the norm is at most $B^{-1}e^{-\eta\Phi_n(c)}$ provided $0<\eta\le a$ and $2(\sqrt{(1+C)C}-1)\eta/a\le(B-1)/8$.

## Why it works

CHECKED. Insert $x_i=4c_i/c$ and $x\log x\le x-1+(x-1)^2$. The defect $\Phi_n-\sum\Phi_m$ is bounded by $(L-1)D/n+(D^2+4R^2)/(nc)\le LD_+/n+4R^2/(nc)$. The latter nonnegative bound $V$ has $\mathbb E e^{aV}\le\sqrt{(1+C)C}$ by Cauchy–Schwarz. Convexity in the exponent bounds $\mathbb E(e^{\eta V}-1)$ by the linear interpolation. Meanwhile $\mathbb E B^{1-z}\le 1-(B-1)/8$, since the gain for two children is $(B-1)/B$ and the loss otherwise is at most $B-1$. Use $B^{1-z}\le2$ on the excess only. The probability hypothesis follows if $Ce^{-aLc/n}+Ce^{-ac/(2n)}\le1/4$, by splitting at $D=c/2,\ |R|=c/4$.

PROVED application. For $S_n$, $c$ is the eigenvalue of $\sum_{i<j}(I-U((ij)))$. Outer pair invariance makes the spectral weights unchanged by independently flipping the sides of each pair. The paper controls the linear imbalance by [operator moments](cumulant-registers.md) and the quadratic defect by [path parity](endpoint-parity.md) and a [tensor estimate](gaussian-tensor.md).

## Limits

ARGUED. The two moment estimates are substantial inputs. Rare low levels need separate bounds. A product decomposition at the level of dimensions alone does not imply the Rayleigh bound. I did not verify all fixed-level and final amplification estimates.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, open and worth testing. Compute the joint child spin weights in an actual gauge-invariant blocking of a single pair of cells. Look for a conserved parent scale with small normalized defect and a low chance that either child is trivial. Two large spins can fuse to zero, so a bare additive spin rule fails. A nonabelian sector estimate would still leave the neutral scalar sector.
