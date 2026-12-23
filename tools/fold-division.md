---
name: Analytic division at a pair of folds
does: Invert a weighted difference equation through two simple zeros with no extra loss of analytic strip from division.
use_when: An odd unknown must be divided by a Weyl denominator after solving a small-divisor equation.
kind: bound
field: Convex geometry and analytic dynamics
status: proved
checked: CHECKED here, Fourier norm, parity and the scalar compatibility correction by hand
source: https://arxiv.org/pdf/2612.32525v1 Lemma 4.3 p. 11, Lemma 5.3 and Definition 6.3 pp. 13–16
found: 2026-12-22
---

## Statement

PROVED. Let $A_s$ consist of $2\pi$-periodic functions with $\|f\|_s=\sum_{k\in\mathbb Z}|\hat f(k)|e^{s|k|}<\infty$, $s>0$. Odd $f$ satisfies
\[
 \|f/\sin\theta\|_s\le \|f\|_s/\sinh s
\]
after removal of singularities. In particular let $Tf(\theta)=f(\theta-\alpha)$ where $|1-e^{-ik\alpha}|^{-1}\le C|k|$ for nonzero integers $k$. For $g\in A_s$ of mean zero with $g(\alpha-\theta)=g(\theta)$, the unique mean-zero solution $W$ of $(I-T)W=g$ is odd. For $0<\delta<s$,
\[
 \|W/\sin\theta\|_{s-\delta}\le
 C\|g\|_s/(e\delta\sinh(s-\delta)).
\]

## Why it works

CHECKED the pair $e^{ik\theta}-e^{-ik\theta}$ for $k>0$ gives after division $2i\sum_{j=0}^{k-1}e^{i(k-1-2j)\theta}$. Its norm is at most $4e^{(k-1)s}/(1-e^{-2s})$. Divide by $2e^{ks}$ and sum. Fourier inversion costs at most $C\sup_{u>0}u e^{-\delta u}$. Reflection and uniqueness make $-W(-\theta)=W(\theta)$.

To apply twice as in §6, use data $g_0,g_1$ satisfying the assumptions and set $\eta_i=H W_i/\sin\theta$ with analytic multiplier $H$. For analytic $a,b$, a second equation $(T-I)\xi=a-b(I+T)(\eta_0+\lambda\eta_1)$ needs zero mean. If $\langle b(I+T)\eta_1\rangle\ne0$ choose $\lambda=\langle a-b(I+T)\eta_0\rangle/\langle b(I+T)\eta_1\rangle$. This removes exactly the obstruction. Another strip loss is needed to solve for $\xi$.

## Limits

The factor diverges as $s\downarrow0$. Oddness must hold at both zeros by periodicity. I did not replay the computer-assisted starting bounds or the nonlinear Newton estimates of §§7–10.

## Tried on

- Yang–Mills (2026-12-22) — CHECKED the SU(2) character $\sin((m+1)\theta)/\sin\theta$ fits exactly. ARGUED try the division on a difference after cancelling the extensive term. A single bare normalized Wilson factor already grows like $\exp(\beta(\cosh s-1))$ at imaginary angle $is$, killing a uniform fixed-strip bound on that factor. Open for blocked differences.
- Barker–Larman in other dimensions (2026-12-22) — ARGUED check the vanishing order of the new weight first. A multiple zero needs extra cancellations.
