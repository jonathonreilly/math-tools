---
name: A joint Fock cutoff calibrated one mode at a time
does: Uses single-mode convergence tests to choose the axes of a weighted occupation ball.
use_when: A few bright modes drive the cost of a multimode perturbative diagonalization.
kind: construction
field: Quantum optics
status: tested-only
checked: CHECKED by Codex for intercepts and mixed exclusions only. No spectra recomputed.
source: https://arxiv.org/pdf/2612.41250#page=18 (Appendix E, (E3)–(E4) and Fig. 14, pp. 18–19)
found: 2026-12-26
---

## Statement

**ARGUED and tested only.** For a finite spin system linearly coupled to finitely many oscillators, fix the spin states, eigenvalues to track and tolerance. Run the spin coupled to each oscillator separately. For each mode $j$ choose a positive integer cutoff $n_j$ at which increasing the single-mode basis stabilizes those energies to tolerance. Use occupation convention $0\le m_j<n_j$. Put $N_*=\max_j n_j$. Keep the spin space and exactly the joint occupations $m\in\mathbb N_0^d$ with
$$\sum_j(m_j/n_j)^p <(N/N_*)^p.$$
Start with $N=N_*$ and $p=3/2$. Vary $N$ and try $p=1,5/4,3/2,7/4,2$ against a larger coupled reference until the **joint** tolerance is met. Recompute the weights $(N_*/n_j)^p$ when $p$ changes.

## Why it works

**CHECKED.** At the initial radius this reproduces every calibrated axis and drops joint corners, even when a uniform total-occupation cutoff would spend most states on weak modes. For example two occupations at $4/5$ of their intercepts are separately allowed and jointly excluded at $p=3/2$ since $4(4/5)^3>1$. The cheap tests set the shape before the expensive joint search.

## Limits

There is no error theorem. Resonant joint occupations can be essential even if the individual tails look harmless. The paper compares with other finite truncations at total cutoffs 20, 13 or 10 depending on size. A larger radius may be needed at strong coupling. Stability between two truncations does not bound the omitted trace.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no use as a gap estimate. Independent cutoffs on representation degrees would need a uniform bound for discarded coupled states with multiplicities. A single admissible low-energy joint sector outside the ball defeats single-mode calibration.
