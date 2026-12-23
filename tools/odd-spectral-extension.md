---
name: Odd extension of a projective coloring
does: A continuous assignment of disjoint labels to orthogonal lines extends to a norm-preserving odd map on symmetric matrices.
use_when: A continuous covering has an orthogonality exclusion and a dimension count is almost tight.
kind: rigidity
field: Discrete geometry and topology
status: proved
checked: Codex checked the spectral extension and the reduction from a strict diameter cover. Borsuk–Ulam is cited.
source: https://arxiv.org/html/2610.17090v1 §9.3.3 on family 156, spectral extension
found: 2026-12-22
---

## Statement

**CITED** mechanism, **CHECKED** derivation. Suppose $f:\mathbb RP^{k-1}\to\mathbb R_{\ge0}^m$ is continuous, has coordinate sum one, and $f([v]),f([w])$ have disjoint positive supports whenever $v\perp w$. There is a continuous odd $F:\operatorname{Sym}_k(\mathbb R)\to\mathbb R^m$ with $\|F(A)\|_1=\operatorname{tr}|A|$. Consequently $m\ge k(k+1)/2$.

The hypothesis follows from a cover of the rank-one orthogonal projectors by $m$ sets each of Frobenius diameter strictly below $\sqrt2$. Strictness and finiteness allow a slight open thickening retaining the diameter bound. Use a subordinate partition of unity, since the squared distance of projectors of unit vectors is $2(1-(v^\top w)^2)$.

## Why it works

Let $H(0)=0$, $H(v)=|v|^2 f([v])$ otherwise. For $Q\ge0$ set $E(Q)=k\int H(\sqrt Q\,u)\,d\mu(u)$ for uniform sphere probability $\mu$. It is continuous even at rank changes. Its coordinate sum is $\operatorname{tr}Q$ by isotropy. The ranges of the positive and negative parts of $A$ are orthogonal. Thus no coordinate can be positive in both $E(A_+)$ and $E(A_-)$. Subtracting them gives $F$ with the claimed norm and parity. Restrict to the trace-norm sphere and radially identify both spheres with Euclidean ones. **CITED** Borsuk–Ulam forbids an odd map to a lower-dimensional sphere.

## Limits

Equality in this dimension count is compatible with the test. The further rigidity and enumeration that the survey describes are not checked here. The extension requires a continuous map on the whole projective space.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED, no direct use seen.** Orthogonality of flux sectors need not force disjoint positive supports in a fixed measurement.
- Finite-set Borsuk problem (2026-12-22) — **ARGUED, open.** A finite coloring would need a uniform angular margin sufficient to thicken a net to a full cover. If the forbidden-distance margin shrinks faster than the mesh this argument cannot transfer.
