---
name: Testing magnetic ungauging by truncated Hurewicz maps
does: Identify which flat charges survive a simultaneous linear magnetic gauging.
use_when: Ordinary homology detects all chosen backgrounds but may miss homotopy data in the charge space.
kind: algebraic
field: Higher symmetries and homotopy theory
status: proved
checked: Codex checked the fibre test, generator argument and discrete group example, assuming the resolved dual calculation
source: https://arxiv.org/pdf/2612.35616v1 §§2.5, 3.6, 4.2, Theorem 4.5 and Lemmas 4.6–4.8, PDF pp. 42–45
found: 2026-12-26
---

## Statement

PROVED. Work in the paper's flat mode with target $B^d_\nabla U(1)$ (degree-$d$ circle delooping with connection), $1\le m\le d$. Let the underlying homotopy type $X$ of the fields be connected and have finitely generated integral homology through $m$. Take charge space $Y=\tau_{\le m}X$ and the full linear family of pointed flat backgrounds in homotopy degrees $\ge d-m$, using the resolved dual (free and torsion blocks resolved before transposition). The magnetic map on charges is, up to equivalence,
\[
 e:Y\to \Omega^\infty\tau_{\le m}(H\mathbb Z\wedge\Sigma^\infty X)
 \simeq\prod_{j=1}^m K(\widetilde H_j(X;\mathbb Z),j),
\]
using the reduced suspension spectrum. It induces the integral Hurewicz homomorphisms. Its homotopy fibre is contractible iff these are isomorphisms in every degree $1,\ldots,m$. On shapes the gauged fields are the homotopy fibre of $X\to Y\to\operatorname{target}(e)$. The electric dual is the loop of the target.

## Why it works

PROVED. The truncation preserves the homology needed here. Split the reduced chain complex through $m$ into free generators and two-term resolutions $\mathbb Z\xrightarrow{n}\mathbb Z$ for cyclic torsion. On transposing the background pairing, a free generator maps to a generator up to sign and the torsion block to finite character evaluation. Hence the induced map from the truncated reduced integral chain object is an equivalence. The preceding unit is the Dold–Thom map. CHECKED. Both sides are connected $m$-types so homotopy groups detect equivalence. For $X=BG$ of a discrete group with finitely generated abelianization and $m=1$, the homotopy fibre is $B[G,G]$ by the exact sequence. It is contractible precisely for abelian $G$.

## Limits

The product decomposition depends on choices. The pointed mapping object, resolved dual and smooth continuous refinements are not interchangeable. I used the source's dual sheaf and Dold–Kan identifications as inputs. No partition measure or energy bound accompanies this equivalence.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Open as a check on which topological data a proposed sector projection forgets. For $X=BSU(2)$ as a topological classifying space the first nonzero group is $\pi_4=\mathbb Z$, detected by $H_4$, while a degree-two centre background is a different charge choice. If two configurations have the same charge but different local action, this classification alone cannot bound their contribution to the pressure.
