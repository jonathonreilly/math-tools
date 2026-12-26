---
name: Half-period shifts under interchange of transfer axes
does: Splits an excited trace by momentum parity while preserving the class of shifted rectangles under an axis change.
use_when: Half translations are symmetries and a recursion alternates transfer directions.
kind: decay-and-gaps
field: Lattice gauge theory
status: proved
checked: Codex · Recomputed the basis and sector bound. Lean 4.33.1 checked the mod-two twist pairings in work/LocalChecks.lean. No tilted Wilson kernel or numerical replay.
source: https://github.com/aarontrowbridge/YangMills/blob/ded8bcc84ac2ef405f64bb86e6502f3c60439f50/threed/sector_tests.tex §§2–3, change of axis and gain lemmas, §5 for simulations
found: 2026-12-26
---

## Statement

**PROVED.** On a three-dimensional periodic lattice take periods $u=(t,a/2,hb/2)$, $v=(0,a,0)$, $z=(0,0,b)$ with $t>0$ integral, $a,b$ positive even and $h=0,1$. Record a mod-two alternating twist by $(m,k,l)=(w(v,z),w(u,v),w(u,z))$. Reading along the second coordinate gives time $a/2$, section $(2t,b)$, shift $(t,hb/2)$ and twist $(m,k+hl,l)$.

For the untwisted spatial section let $T\ge0$ be compact with top eigenvalue $\lambda>0$ and $T^t$ trace class. Let two commuting unitary involutions $A,B$ commute with $T$. Remove the entire top space by projection $Q$ onto its complement. From the four traces $Z_{ij}=\operatorname{Tr}(QT^t A^i B^j)$ recover
\[
 x_{pq}=(4\lambda^t)^{-1}\sum_{i,j=0}^1(-1)^{pi+qj}Z_{ij}.
\]
Then $\operatorname{Tr}(QT^{2t})/\lambda^{2t}\le\sum_{p,q}x_{pq}^2\le4x^2$ if all $x_{pq}\le x$.

## Why it works

**CHECKED.** Replace $v$ by $2u-v-hz$, a unimodular change. This vector equals $(2t,0,0)$ and pairing it with $z,u$ gives the asserted twist. The Fourier sums are traces on disjoint parity spaces. In each, the sum of squares of nonnegative spectral weights is at most the square of the sum. Pooling first would cost up to $16x^2$.

## Limits

For magnetic twist, translation by a full period can act by a central flip. Use the actual characters, not four signs unless the half shifts square to the identity on the space in question. A split top degeneracy still needs accounting. The paper argues the tilted realization and tests the iteration with statistical SU(2) inputs. Neither the simulations nor the quoted threshold are used here.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, open.** On an even untwisted 4D box use three spatial half translations. The same change of basis leaves two transverse periods fixed, subtracting each shifted one once. Eight parity traces give $\sum_p x_p^2$ at double time. First bound the zero-parity excited weight with the vacuum subtracted. If it consumes the available budget alone, further parity splitting cannot help. Without bounds on shifted traces at fixed physical size there is no gain.
