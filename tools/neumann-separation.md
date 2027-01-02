---
name: Preserving multiscale separation through a weighted Neumann equation
does: Convert separated gradient templates into density perturbations whose tangent velocities retain a fixed fraction of the separation.
use_when: The continuity equation couples the unknown field to a perturbed sampling density.
kind: comparison
field: Statistical optimal transport
status: proved
checked: CHECKED by Codex by subtracting the weak equations and testing with the potential difference.
source: https://arxiv.org/pdf/2612.36014v1 Lemmas D.22, D.24 and D.25, pp. 80–85
found: 2026-12-26
---

## Statement

PROVED (energy estimate in Lemma D.24 with constants exposed). On the unit square let $U_i=\nabla\Phi_i$ with $\Phi_i\in H^1$, $g_i=-\mathrm{div}\,U_i\in L^\infty$ and zero normal flux, $i=1,2$. Suppose $p_i=1+sg_i$ lie in $[1-\eta,1+\eta]$, $0\le\eta<1$. Define $v_i$ as gradients of mean-zero $H^1$ solutions of
$$\int p_iv_i\cdot\nabla\xi=\int U_i\cdot\nabla\xi\quad(\xi\in H^1).$$
If $\|g_1-g_2\|_\infty\le B\|U_1-U_2\|_2$, then
$$\|v_1-v_2\|_2\ge\frac{1-|s|B\|U_2\|_2/(1-\eta)}{1+\eta}\|U_1-U_2\|_2.$$

## Why it works

CHECKED. Test the second equation by its own potential to get $\|v_2\|_2\le\|U_2\|_2/(1-\eta)$. Subtract, retaining $p_1$ on the left. Test with $\Phi_1-\Phi_2$ to recover the full squared separation. The only cross term is bounded by $|s|\|g_1-g_2\|_\infty\|v_2\|_2\|U_1-U_2\|_2$. For $s=s(t)$, the tangent velocity is $s'(t)v_i$.

PROVED. The paper arranges $B=O(2^{2J})$, $\|U_2\|_2=O(\sqrt J)$ for two-dimensional wavelet sign arrays to depth $J$. At scale $j$, order $2^{2j}$ bits with squared weight $2^{-2j}$ contribute order one per level.

## Limits

ARGUED. Separation degenerates unless $|s|B\|U_2\|_2$ is small. The potential test loses divergence-free differences for general fields. I have not checked the wavelet construction or its endpoint regularity.

## Tried on

- **Yang–Mills (2026-12-26)** — ARGUED, no direct use. Reconstructing a gradient from changes of density loses circulation, and the displayed resolution cost fails the cutoff test without further cancellation.
