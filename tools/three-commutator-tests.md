---
name: Three simultaneous commutator rank tests
does: Find three fixed matrices detecting every matrix far in rank from all scalars.
use_when: A union bound over candidate intertwiners needs a uniform saving in centralizer dimension.
kind: rigidity
field: Finite algebra and nonlocal games
status: proved
checked: Codex checked the common-kernel induction and the failure exponent by hand
source: https://hexagonmath.org/2612.05697v1 §2.1, Lemma 4, pp. 3–4
found: 2026-12-22
---

## Statement

PROVED. For any finite field \(k\) and integer \(d>0\) there exist three \(d\times d\) matrices \(X_1,X_2,X_3\) over \(k\) such that if \(Y\) has \(\operatorname{rank}(Y-aI)\ge d/2\) for every \(a\in k\), then
\[
 \max_j\operatorname{rank}(YX_j-X_jY)>d/16 .
\]

## Why it works

CHECKED. Let \(V=k^d\). For any subspace \(F\) of the centralizer let \(W\) be the common kernel, invariant under \(Y\). Prove \(2\dim F\le d\dim(V/W)\) by induction. If \(v,Yv\) are independent modulo \(W\), setting \(f(v)=0\) costs at most \(d\) dimensions and forces \(f(Yv)=0\). Otherwise the quotient action is scalar (or the quotient is zero), forcing every image into one eigenspace of dimension at most \(d/2\).

Thus for fixed admissible \(Y\), each commutator fibre has size at most \(q^{d^2/2}\), \(q=|k|\). Matrices of rank at most \(r=\lfloor d/16\rfloor\) factor through \(k^r\), at most \(q^{2dr}\) choices. Sample three independent uniform matrices. Union over all \(Y\) costs at most \(q^{d^2+3(2dr-d^2/2)}\le q^{-d^2/8}<1\).

## Limits

Existential and rank-based. No lower bound for the smallest nonzero singular value over real or complex matrices follows. I did not verify the separate quantitative inverse theorem in the paper.

## Tried on

- ARGUED — Yang–Mills (2026-12-22), no direct use. A positive rank test can coexist with almost commuting unitary matrices in operator norm.
