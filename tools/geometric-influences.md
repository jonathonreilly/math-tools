---
name: Suppressing large influences by lowering one coefficient
does: Convert a uniform count of moderately influential variables and control at zero into a mean-square bound with geometric sampling.
use_when: Each influence changes slowly along its own parameter and one full coefficient can absorb a random phase.
kind: concentration
field: Analysis of product spaces and graph coloring
status: proved
checked: CHECKED by Codex by shifting each summation index and tracking the exceptional configurations. The input junta theorem is cited.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Hardness-of-finding-large-independent-sets-in-three-colorable-graphs-September-24-2026/Hardness-of-finding-large-independent-sets-in-three-colorable-graphs-September-24-2026.pdf §§2, 4–6, subchain lists and coefficient test.
found: 2026-12-26
---

## Statement

PROVED · The following is the inequality in the continuous part of the test, with losses left explicit. Draw \(s\ge1\) independent levels \(k_i\in\{0,\ldots,m\}\), \(m\ge1\), with \(p_k=\lambda^k/\sum_{h=0}^m\lambda^h,\ 0<\lambda<1\), independently of a background \(\theta\). Let \(H_{k,\theta}(z)\in[-1,1]\) have mean zero in independent uniform circle phases \(z_1,\ldots,z_s\). Write \(X=\mathbb E_z H^2,\ D_i=\|H-\mathbb E_{z_i}H\|_{L^2(z)}\) and \(F=\{\max k_i=m\}\). Assume for every configuration with parameters \(\epsilon,\beta>0,\ K\ge1,\gamma>0\) that

- \(X>\epsilon\) implies some \(D_i\ge\beta\), and at most \(K\) indices have \(D_i\ge\beta/2\).
- Lowering \(k_i>0\) by one changes \(D_i\) by at most \(\beta/2\).
- For fixed \(k\in F\) with \(k_i=0\), \(\mathbb E_\theta D_i^2\le4\gamma^2\).

Then
\[
 \mathbb E X\le\epsilon+(1-p_m)^s+4s\gamma^2/\beta^2+\lambda K.
\]
If \(H\) comes from a bounded observable by adding phases that can be absorbed into \(\theta\) in law for each \(k\in F\), its original mean square is at most this bound plus \((1-p_m)^s\).

## Why it works

CHECKED · For fixed other levels and background, the mass of positive \(k_i\) with \(D_i\ge\beta\) is at most \(\lambda\) times the mass with \(D_i\ge\beta/2\). Sum over \(i\) **after** lowering to use \(K\), without an \(s\) penalty. For zero levels use Markov and a union bound on \(F\). On \(F^c\) pay the missing full coefficient once.

PROVED · In the application each coordinate of the observable receives one aligned phase plus a sum of rotations weighted by \(k_i/m\). A CITED sup-metric junta theorem gives both detection and counting for an \(L\)-Lipschitz phase function. One step costs at most \(L/m\) in influence. Delete a zero level and shift a full block's uniform rotations to absorb all phases. By [alignment](list-alignment.md) a fixed approximating function of the remaining selected coordinates ignores the deleted phase. Two errors of size \(\gamma\) give the zero-level bound by orthogonal projection.

## Limits

Counting must hold even after lowering the only full level. A fractional coefficient generally cannot absorb a translation modulo one. Taking \(\lambda\) small can require enormous \(s\) for a full level to appear.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, open for auxiliary block rotations. Test whether shifting one full block preserves the Wilson measure and whether deleting a zero block makes the averaged seam observable insensitive to its phase. A plaquette straddling that block can break invariance. Without both controls this does not yield decay.
