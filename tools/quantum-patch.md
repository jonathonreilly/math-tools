---
name: Local quantum measurements from positive bridge densities
does: Converts a relative density estimate and a plaquette deletion cost into a uniform trace norm estimate on an energy band.
use_when: A quantum insertion is signed or has no integral kernel, but after removing its incident factors one can bound two local vectors.
kind: comparison
field: Transfer operators and lattice gauge theory
status: proved
checked: Codex derived the operator implication by hand. The fourth-power rate in the Wilson application is conditional and has not been kernel checked.
source: Adaptation of relative division in https://github.com/marikgoldstein/qed3-mass-gap/tree/9157b41/polyakov §9. See row 2674 of the YM4D record §§11–13 for a qualitative comparison and astra63-polyakov.md §§25–26 for this estimate.
found: 2026-12-28
---

## Statement

Let $T$ be a positive self-adjoint integral operator on $L^2$ with nonnegative kernel and norm $\lambda>0$. Let $\Pi$ project to $[\lambda e^{-u},\lambda]$, $u\ge0$. For an isometric placement $V$ on that band and integer $h\ge1$, suppose the kernel of $T^h V^* O V T^h$ (with $V$ defined also off the band) is $T^{2h}(x,y)E_{xy}W_O$ for each local contraction $O$. Tensor powers of the identity on a spectator system are implicit. Suppose $W_O$ depends only on local data whose law in every bridge has density within $\epsilon$ of one relative to a common probability $\nu$. Suppose $E_\nu\|W_O\|\le M$. Then
\[
 \|\Pi(V^*OV-1\otimes E_\nu W_O)\Pi\|\le \epsilon M e^{2hu}.
\]
If uniform for contractions with arbitrary spectator, two band states with the same spectator marginal give reduced patch and spectator states within $2\epsilon M e^{2hu}$ in trace norm.

## Why it works

After removing the factors that read the patch, a matrix element between local vectors of norms at most one costs at most the reciprocal of the removed product. Its expected cost is the partition ratio for deletion. The difference kernel is pointwise dominated in matrix norm by $\epsilon M T^{2h}$. Take norms of test vectors pointwise, then undo the two powers on the band only. Trace duality gives the state assertion.

## Limits

The bridge bound must precede choosing the test. Small absolute errors in the law need not control the reciprocal. For an electric placement use a Gram representation with unit-norm columns if the single-link convolution has diagonal one. Its square root need not be pointwise positive.

## Tried on

- SU(2) Wilson low states at fixed physical sizes (2026-12-28). Worked conditionally in (133)–(137) on both cuts with $M=a^{o(1)}$. For many separated patches take trace norms after conditioning on their common exterior to avoid multiplying the deletion costs.

The file astra63-polyakov.md is at https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-polyakov.md
