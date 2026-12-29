---
name: Sharp exponential cost of a positive Fourier zero
does: Bounds the exponential moment required of a positive time filter annihilating a given frequency and constructs an optimizer.
use_when: Cancellation of a low frequency has to coexist with nonnegative weights and localization.
kind: bound
field: Harmonic analysis
status: proved
checked: Hand proof of the lower bound and equality case here. The two shifts come from Lemma 6.7.
source: OpenAI, https://raw.githubusercontent.com/openai/math/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Artin-holomorphy-and-positive-interpolation-December-25-2026/paper.pdf#page=24, Lemma 6.7 for the construction. The lower bound is a calculation in this scan.
found: 2026-12-27
---

## Statement

CHECKED by hand. Let $\mu$ be a probability on $\mathbb R$, $\gamma>0$, $b\ge\gamma$, and $|\int e^{\mathrm i\gamma t}\,d\mu|\le\epsilon$. Then
$$
\int e^{b|t|}\,d\mu\ge e^{\pi b/(2\gamma)}(1-b\epsilon/\gamma).
$$
At $\epsilon=0$ the equally weighted points $\pm\pi/(2\gamma)$ attain equality. PROVED construction in the paper. For countably many positive frequencies with integer multiplicities $m_\gamma$ and $\sum m_\gamma/\gamma^2<\infty$, add one independent such shift per copy. The sum converges in mean square, has exponential moments of every order and its transform vanishes to the requested orders at $\pm\mathrm i\gamma$.

## Why it works

Put $u=b/\gamma$, $y=\gamma|t|$. For $y\ge\pi/2$, $e^{u(y-\pi/2)}\ge1+u(y-\pi/2)\ge1-u\cos y$. Below $\pi/2$ use $v=\cos y$, $\arcsin v\le-\log(1-v)$ by integration and $(1-v)^u\ge1-uv$. Average the same inequality. For the construction multiply the factors $\cosh(\pi z/(2\gamma))$, using $\log\cosh r\le r^2/2$ on the real line.

## Limits

The exact assertion is for a single zero, $b\ge\gamma$ and positive unit mass. The approximate bound is weak at large tolerance. No sharp multi-frequency optimality is claimed.

## Tried on

- Yang–Mills (2026-12-27), CHECKED. Ruled out bounded exponential moment at fixed $b>0$ in lattice units for positive real-time filters killing a mode of frequency $1/D$ as $D$ grows. A positive Euclidean average cannot kill even one finite real energy. Signed filters need a different test.

