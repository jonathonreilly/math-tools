---
name: Finite high-chromatic extraction with a prescribed directed image
does: Finds a finite subgraph of high chromatic number mapping arrow by arrow into a chosen finite template.
use_when: Only one host is unrestricted and a homomorphism into a constrained graph would pass on forbidden walks.
kind: local-to-global
field: Infinite graph theory
status: proved
checked: CHECKED by Codex — minimal projection, simultaneous decision of colors and compatibility of the two side assignments
source: https://github.com/Javilop/erdos-62-common-subgraphs/blob/fbd8442962afca081dc497318c999cbe9fa6b4cd/paper.pdf §2 Lemma 2 p. 2 and §4 Lemma 4 pp. 3–4
found: 2026-12-26
---

## Statement

PROVED. Let $A$ be an orientation of a graph of chromatic number $\aleph_1$, $D$ a finite oriented graph whose underlying graph has chromatic number at least an integer $K\ge2$. Then a finite subgraph $Y\subseteq A$ has chromatic number at least $K$ and a homomorphism $Y\to D$ preserving arrows. The subgraph need not be induced and the map need not be injective.

## Why it works

Fix a proper coloring $\alpha:V(A)\to\omega_1$. For $s\in P=V(D)^{\omega_1}$ retain only arrows respected by $s\circ\alpha$. If the conclusion fails, compactness colors every retained graph with $K-1$ colors. In the closed relation of assignments and valid colorings take a minimal closed subset $Z$ projecting onto $P$, by compactness of descending fibers. Every nonempty relatively open part of $Z$ contains the full inverse image of some nonempty cylinder, because its complement projects onto a proper closed set.

For each $v$, decide its color successively for each possible value at $\alpha(v)$ by such cylinders. Keep a finite side condition $p_v$ off that coordinate and a table $b_v:V(D)\to[K-1]$. At each refinement drop the distinguished coordinate only after including the old side condition. Encode ordinals by distinct infinite binary strings, retaining enough initial bits to separate the finite domain and distinguished point. Record the length, distinguished prefix, side values by prefix and table.

CHECKED. Countably many records force adjacent $u\to v$ with equal records. Distinguished coordinates are distinct, neither occurs in either side condition, and common side entries agree. The shared table fails to color some arrow of $D$. Put its endpoints on the two distinguished coordinates and combine the side conditions. Every lift in $Z$ now violates properness.

## Limits

This is a directed image, not a second embedding. The paper maps into a shift graph to exclude short odd walks, then uses a forest of tagged color histories to bound earlier degrees. I did not verify every host-specific ladder or forcing embedding.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. Compactness of discrete colorings does not transfer spectral lower bounds.
- Erdős 62 (2026-12-26) · ARGUED, open for two unrestricted hosts. Test a proposed template by asking whether all the needed finite lifts embed in the second host. An arrow image alone allows vertex identifications.
