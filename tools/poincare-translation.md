---
name: Translation obstruction to affine returns
does: Rules out a noncentral affine inverse return in a meromorphic expanding linearization.
use_when: A dynamical coordinate extends meromorphically and a second preimage returns inside the chart.
kind: rigidity
field: Non-Archimedean dynamics
status: proved
checked: CHECKED by Codex by affine composition and a sequence of shrinking periods.
source: https://hexagonmath.org/2612.07641v1 §5, Theorem 5.1, pp. 25–26
found: 2026-12-28
---

## Statement

**PROVED core.** Over \(\mathbb C_p\) let a nonconstant rigid meromorphic function \(\Psi\) on the entire affine line be analytic at zero with \(\Psi'(0)\ne0\). Suppose \(\Psi(\lambda w)=g(\Psi(w))\) for rational \(g,\ |\lambda|_p>1\). There cannot be an integer \(N\ge1\) and an affine map \(\alpha(w)=aw+c\), \(ac\ne0\), with \(g^N(\Psi(\alpha(w)))=\Psi(w)\) on a neighborhood of zero. Powers of \(g\) mean iterates.

## Why it works

**CHECKED.** Set \(H(w)=\Psi(\lambda^N w)\), \(B(w)=\alpha(\lambda^Nw)\). Then \(H\circ B=H\) locally and hence globally by rigid identity on nested disks. Since \(H(\lambda w)=g(H(w))\), also \(B_1(w)=\lambda B(w/\lambda)\) preserves \(H\). Composing \(B_1 B^{-1}\) gives translation by \(T=(\lambda-1)c\ne0\). Hence \(H(p^nT)=H(0)\) for all \(n\), impossible by the local nonzero derivative as \(p^nT\to0\).

**PROVED use.** An affine conjugacy near a repelling periodic point gives the local inverse coordinate \(\Psi\). Extend to larger disks by \(g^j\Psi(\lambda^{-j}w)\). A distinct nearby backward iterate supplies the forbidden return.

## Limits

**CHECKED.** The argument needs one meromorphic continuation, not unrelated locally analytic charts on disjoint balls. It uses characteristic zero and \(p\)-adic accumulation. It alone gives no Fourier exponent. The paper's dynamical existence inputs and full flattening proof were not verified.

## Tried on

- **Yang–Mills (2026-12-28), ARGUED.** No use seen. Ordinary real periods need not accumulate at zero.
