---
name: Adding conditional odds gains from overlapping paths
does: Converts incompatible terminal patterns into a probability loss without requiring simultaneous witness paths.
use_when: Two replicas admit a component swap and many opposing pairs can be joined separately.
kind: comparison
field: Lattice statistical mechanics
status: proved
checked: Codex checked the switch, a general shielded-path bound and the four-functions exponent
source: https://arxiv.org/pdf/2612.37337 §11 Lemmas 11.1–11.3 and (26)–(29), pp. 34–37
found: 2026-12-29
---

## Statement

PROVED · switch and summation. In a finite simple bipartite graph of maximum degree \(\Delta\), take independent sets with probabilities proportional to \(\lambda^{|I|}\), \(\lambda>0\). Let \(M(S)=\Pr(I\cap\Omega=S)\) for terminals all on one side. For distinct \(u,v\in\Omega,\ \chi\subseteq\Omega\setminus\{u,v\}\), put
\[
D_{uv}(\chi)=\log\frac{M(\chi)M(\chi+u+v)}{M(\chi+u)M(\chi+v)} .
\]
Take independent replicas conditioned respectively on patterns \(\chi+u+v,\chi\). Then \(D=-\log\Pr(u\not\leftrightarrow v\text{ in } I\triangle I')\ge0\).

CHECKED · path form. If an even simple path joins them with \(l\) internal vertices outside \(\Omega\) and no internal vertex adjacent to any terminal other than \(u,v\), then uniformly \(D\ge b^l\) for \(b=\lambda/(1+\lambda)^{\Delta+1}\). For pattern families \(E,F\), suppose every \(S\in E,T\in F\) has at least \(k\) distinct ordered pairs in \((S\setminus T)\times(T\setminus S)\) with such paths of at most \(l\) internal vertices. Then \(M(E)M(F)\le\exp(-k b^l)\).

## Why it works

PROVED. Exchange the component of \(v\) on disconnection. The reverse patterns have \(u,v\) in different replicas, hence disconnected by parity. The switch preserves total occupation. Taking odds proves the identity.

CHECKED. Force internal vertices of the terminal parity into the first replica and the others into the second. In each replica first clear their neighbors, at cost at least \((1+\lambda)^{-\Delta}\) per required site by successive conditioning. No prescribed occupied site conflicts. Each required site then has probability \(\lambda/(1+\lambda)\). Use \(-\log(1-x)\ge x\). Double telescoping of \(\log M\) from the intersection over the two set differences uses each mixed difference once under its own prescription. Thus \(M(S)M(T)\le e^{-kb^l}M(S\cap T)M(S\cup T)\). CITED the four-functions inequality sums this over the two restricted families with the constant on one unrestricted factor.

## Limits

ARGUED. The lower bound decays exponentially with path length. The paper uses a layer detour adding four edges. I did not check the full coexistence argument. Opposite parities can reverse the sign.

## Tried on

- CHECKED · Yang–Mills (2026-12-29), failed under resolved side constraints. In the [cube test](cube-odds.md) the conditional log odds for two opposite trace signs change sign as one side cap is switched. Four coarse signs already suffice for \(0\le\beta\le1/10000\). At large coupling this coarse test is open. Even a sign result needs a coarse path estimate with bounded length in physical units and bounded cost per coarse step.
