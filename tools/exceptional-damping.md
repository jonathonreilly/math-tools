---
name: Simultaneous damping of discrete and continuous exceptions
does: A packing estimate and a one-step mean bound select a single distinct tuple that suppresses the total exceptional mass exponentially.
use_when: Bad Fourier coefficients occupy atoms and frequency bands and each allowed correction multiplies their amplitudes.
kind: concentration
field: Analytic number theory
status: proved
checked: Codex checked the packing, numerical contraction and cost of conditioning by hand.
source: https://hexagonmath.org/2612.08375v1 Lemmas 3.1–3.2, pp. 9–11, and §6, p. 23
found: 2026-12-26
---

## Statement

PROVED in the following abstract form by the argument of Lemmas 3.1–3.2. Let \(\mu\) be a positive measure on a space of exceptions with \(\mu(\Omega)\le3K<\infty\). Let \(\pi\) be a probability on a finite set \(Q\), \(Q_0\subset Q\), \(k\ge1\) an integer. Suppose
\[
\left(\binom k2+k|Q_0|\right)\max_q\pi(q)\le1/3.
\]
For almost all \(\alpha\), suppose the measurable responses satisfy \(|z_\alpha(q)|\le1\) for every choice and \(\Re\mathbb E_\pi z_\alpha\le0.166\). There exist distinct \(q_j\in Q\setminus Q_0\) with
\[
\int_\Omega\prod_{j=1}^k\left|\frac{1+z_\alpha(q_j)}2\right|d\mu(\alpha)
\le \tfrac92 K(0.77)^k.
\]
One way to obtain the mass assumption is to have compact exceptional frequency sets indexed by finitely many labels. Suppose any selection separated by at least one within each label has total size at most \(K\). Use Lebesgue measure on each set and at most one additional unit atom per nonempty label.

## Why it works

CHECKED by hand. Take maximal separated subsets. Their unit neighborhoods cover the continuous part at cost \(2K\) and there are at most \(K\) nonempty labels. For an independent draw the squared multiplier has expectation at most \((1+0.166)/2=0.583<0.77^2\). Apply Cauchy–Schwarz before multiplying expectations, then integrate. The union bound for collisions and forbidden choices costs at most \(1/3\), so the conditional mean increases by at most \(3/2\).

PROVED under GRH in the source application. A smoothed Gram estimate with summable off-diagonal terms for separated twists gives the packing hypothesis. For \(z=\chi(q)q^{i\omega}\) on the retained set, the weighted ratio is bounded by \(0.048/0.29<0.166\). Removing the trivial character's \(|\omega|<40\) band is essential.

## Limits

A small integral permits narrow spikes. The near-trivial band needs a separate local limit argument. I did not check the GRH estimates or replay the project. CITED §6 reports that 19 of 20 statements passed its verifier. The strict inequality (4.1) lacked a formal proof. The formal Lemma 4.2 reportedly uses a proved non-strict substitute sufficient for its conclusion.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, untested. Look for a random insertion preserving the target and acting by a scalar in each exceptional sector. Test an adjoint mode first. Pure center insertions act trivially there, giving mean one and immediately ruling out that version.
