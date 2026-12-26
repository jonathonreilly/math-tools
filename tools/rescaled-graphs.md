---
name: Row replication for rescaled Tomita graphs
does: Convert uniform matrix closeness into graph projection bounds at every positive scale.
use_when: A large scale multiplies one leg of a graph and a common centralizer can spread the vector.
kind: comparison
field: Modular theory
status: proved
checked: Codex checked the two weighted clipping estimates and reciprocal scaling by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Universal-strong-Kadison-Kastler-stability-September-23-2026/paper.pdf §6, uniform graph comparison and logarithmic modular cuts
found: 2026-12-22
---

## Statement

PROVED. Suppose type $\mathrm{III}_1$ factors $M,N$ on a separable Hilbert space share a cyclic separating unit vector $\Omega$ and a hyperfinite $\mathrm{II}_1$ subfactor $R$ irreducible in each. The vector state $\varphi$ centralizes $R$ in both, and the modular conjugations satisfy $J_MrJ_M=J_NrJ_N$ on $R$. Suppose the Hausdorff distance in operator norm between the two amplified unit balls is at most $\gamma$ at **every** matrix size. For $P=M,N$, let $E_c^P$ project onto the closure of
$g_c(x)=(x\Omega,c\overline{x^*\Omega})$, $x\in P$, in $H\oplus\overline H$. Then for an absolute $C$,
\[
 \sup_{c>0}\|E_c^M-E_c^N\|\le C\gamma .
\]
In particular the product of the spectral cuts of $\log\Delta_N$ below $a-1/2$ and $\log\Delta_M$ above $a+1/2$ has norm $O(\gamma)$ uniformly in $a$, also with the roles reversed.

## Why it works

For $c^2=k$ a positive integer take a half-maximizer for $T=(1-E_c^N)E_c^M$. The two-sided $R$ actions commute with $T$ on graph space. Randomize by signed left and right Haar translates. The sign second and fourth moments give signal $\ge\|T\|/(2\sqrt2)$ with probability $\ge1/12$. For a unit graph vector with marginal squares $\alpha+k\beta=1$, the limiting off-diagonal weighted fourth moment is bounded by $\alpha^2+k\beta^2+2(k+1)\alpha\beta$. Dilute the diagonal by taking many copies, then enlarge the matrix stage. Markov gives simultaneous graph norm squared plus weighted fourth moments $\le240$. Clip singular values at $K_1\ge4\sqrt{480}$. This loses at most $\sqrt{240}\|T\|/K_1$ and leaves a bounded $z$ with $\varphi(zz^*)\le240/k$.

Replicate as $Y=[r_i z]_{i=1}^k$ with independent Haar left translates, $A=YY^*$. Averaging gives some row with $\varphi(A^2)+k^{-1}\sum_i\varphi(Y_i^*AY_i)=O(1)$ since off-diagonal terms cost $\varphi(zz^*)^2$ and $\varphi(z^*z)\varphi(zz^*)$ respectively. Clip the row on the left at a large absolute $K_2$. CHECKED. The removed multiplier $Q$ satisfies $Q^2\le A/K_2^2$, so the mean squared graph loss is $O(K_2^{-2})$. For the approximating row error $[e_i]$ of norm $\eta$,
\[
 k^{-1}\sum_i\|g_c(e_i)\|^2=k^{-1}\sum_i\varphi(e_i^*e_i)+\varphi(\sum_i e_ie_i^*)\le2\eta^2.
\]
Thus no $\sqrt k$ is lost. Reverse roles, flip graph legs for $1/c$ and interpolate by scaling the second leg by at most $\sqrt2$. The top-left block is $(1+c^2\Delta_P)^{-1}$, separating the cuts by a fixed logistic gap.

## Limits

No numerical constant is optimized. Scalar closeness alone cannot be substituted in this proof. Preparation of the pair and later modular alignment were not audited.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. A modular generator has no supplied identification with the physical transfer Hamiltonian. Test that identification and common centralizer before attempting a comparison at changing lattice spacing.
