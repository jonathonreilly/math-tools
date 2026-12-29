---
name: "Repair a cut by majority on the ambient cube"
does: "A Bernoulli subset of a high-dimensional cube keeps almost all its points in one component under adversarial deletion of order 2^m/m."
use_when: "Many translated squares and short detours are available before a small exceptional set is chosen."
kind: local-to-global
field: "Site percolation and isoperimetry"
status: proved
checked: "CHECKED by Codex. Checked the disjoint translated triples, sensitivity bound and numerical slack in both detour arguments. Cube isoperimetry is imported."
source: "https://hexagonmath.org/2612.07433v1 §2, random sites on the cube"
found: 2026-12-28
---

## Statement

**PROVED.** Given \(p_0,\delta\in(0,1)\) there are \(\tau>0,m_0\) so that for \(m\ge m_0\) and independent Bernoulli sites \(F\) of density \(p\ge p_0\) in the binary cube, with probability at least \(1-\exp(-2^{m/2})\) both of the following hold. First \(|F|\ge p_0 2^m/2\). Second, simultaneously for every \(B\) of size at most \(\tau2^m/m\), a nearest-neighbor component of \(F\setminus B\) misses at most \(\delta2^m\) points of \(F\). The deletion may depend on the entire sample.

## Why it works

**CHECKED.** Shrink \(\delta\) to at most \(p_0/4\). At typical \(v\), require \(p_0m/2\) occupied neighbors, \(p_0^2m/2\) occupied translations of each incident edge by a different coordinate, and \(p_0^3m/2\) occupied translations of each triple \(v,v+e_a,v+e_b\) with \(a\ne b\) by a coordinate outside \(\{a,b\}\). For each pattern the translating coordinates use disjoint sites. Chernoff and a union bound cost \(e^{-cm}\) per vertex, say \(c\le1/10\). Changing one site affects at most \(2m^2\) tests of vertex typicality since only distance at most two matters. Bounded differences gives at most \(2^{m+1}e^{-cm}\) exceptions with failure at most \(\exp[-2^m e^{-2cm}/(2m^4)]\). The size tail is exponentially small in \(2^m\).

If the conclusion fails, group components into two shores of size at least \(\delta2^m/6\) by taking one large component or collecting smaller ones up to that threshold. Put \(\beta=p_0^3/6,\ \gamma=p_0^2/16\). Let \(H\) have the vertices with at least \(\beta m\) neighbors in \(B\), so \(|H|\le|B|/\beta\). Exclude atypicals, \(H\), and vertices with at least \(\gamma m\) neighbors in \(H\), obtaining an exceptional set \(Z\) of size at most \(2^{m+1}e^{-cm}+(1+1/\gamma)|B|/\beta\).

At \(v\notin Z\), two neighbors outside \(H\) on opposite shores would have a length-four detour through a translated triple avoiding \(B\), because the three centers together lose fewer than \(3\beta m\) translations. Thus the minority shore has at most \(\gamma m\) neighbors. Label by majority, extending the original shore labels. Adjacent opposite labels would have an occupied translated edge between shores since \(2\beta+2\gamma<p_0^2/2\). Every edge leaving either label class must hit \(Z\). But \(m|Z|\) is smaller for small \(\tau\) and large \(m\) than the **CITED** cube edge boundary lower bound \(\sqrt3\,\delta2^m/14\).

## Limits

**CHECKED.** The exceptional probability uses independence of the original sites. The argument gives fixed positive density and absolute error as a fraction of the ambient cube. At vanishing density its constants deteriorate.

## Tried on

- **Yang–Mills (2026-12-28)** **ARGUED, untested.** A proposed use on binary block choices dies if their joint law lacks a uniform positive-density independent subset. Even such a subset would give connectivity, with an additional conductance estimate needed for decay. No direct use on continuous Wilson links is apparent.
