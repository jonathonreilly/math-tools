---
name: Double loss of kernel size under symmetric bordering
does: Count kernel elements over a prime power using the image of the border in the old cokernel twice.
use_when: A symmetric extension has a singular old block and ordinary field rank misses the torsion.
kind: algebraic
field: Random matrix theory
status: proved
checked: Codex checked the annihilator calculation, equality case and a nonsymmetric failure by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-sharp-exponential-rate-of-singularity-for-symmetric-Bernoulli-matrices-October-3-2026/symmetric-bernoulli-singularity.pdf §7 Lemma 7.5 and §11 Lemma 11.1
found: 2026-12-22
---

## Statement

**PROVED** for the paper's principal steps of width one or two. **CHECKED** unrestricted width. Let \(R=\mathbb Z/p^t\) for prime \(p,\ t\ge1\), \(X=R^m,\ Y=R^h\), \(C=C^\top\) on \(X\), \(V:Y\to X\), and \(D=D^\top\) on \(Y\). Put \(B=\left(\begin{smallmatrix}C&V\\V^\top&D\end{smallmatrix}\right)\), \(u=|(VY+CX)/CX|\). Then
\[
 |\ker B|\le|\ker C|\,|Y|/u^2 .
\]
If \(C,B\) lift to nonsingular symmetric integer matrices, the logarithm base \(p\) of each kernel size equals \(\sum_{e=1}^t k_e\), where \(k_e\) counts invariant factors divisible by \(p^e\). Thus every prefix of the new layer counts is controlled.

## Why it works

**CHECKED.** The first row requires \(Vy\in CX\), leaving \(|Y|/u\) choices. For each, \(x\) ranges over a translate of \(L=\ker C\). On \(L\) the second row varies by \(V^\top L\). For the perfect additive character pairing, \(L^\perp=CX\) by symmetry and orders, so \((V^\top L)^\perp=\{y:Vy\in CX\}\). Thus \(|V^\top L|=u\), leaving at most \(|L|/u\) choices. The prefix formula follows on diagonalizing the integer presentation by invertible row and column operations. In §11 one maximizes a prefix sum minus \(s t\) to recover \(\sum_e(k_e-s)_+\).

## Limits

**CHECKED.** At \(m=h=1,C=D=0,V=1\) equality holds. Replacing the lower border by zero gives \(|R|\) solutions against a putative bound of one. It is the adjoint relation that matters. The probabilistic cost of small \(u\) is a separate question.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22).** No direct use. Counting solutions to a linearized constraint over a finite ring cannot distinguish the Wilson dynamics from a commuting model.
- **ARGUED · Random integral cokernel laws (2026-12-22), untested.** Track the prefix losses in sparse symmetric ensembles before taking a union over primes.
