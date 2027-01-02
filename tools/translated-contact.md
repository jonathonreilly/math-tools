---
name: Rigidity by contact in a translation limit
does: Turn a near-maximal shifted ratio into an exact equality and force a bounded positive orbit to be translation invariant.
use_when: The optimal comparison constant may be approached only at scales escaping every compact set.
kind: rigidity
field: Nonlocal elliptic equations
status: proved
checked: CHECKED by the reader, both ratio directions, quantifiers and the surviving constant profiles.
source: https://arxiv.org/pdf/2612.40283 §4.3, Proposition 4.9 and proof of Theorem 1.3, pp. 41–42
found: 2026-12-26
---

## Statement

**PROVED** (argument in abstract form). Let $K$ be compact metric and $v:\mathbb R\times K\to[c,C]$ continuous with $0<c\le C<\infty$. Assume every sequence of translates in the real variable has a locally uniformly convergent subsequence. For every limit $V$, shift $T$ and $\lambda>1$, assume $V\le\lambda V(\cdot+T,\cdot)$ with equality somewhere forces equality everywhere. Then $v$ is independent of the first variable. The same proof works on $\mathbb Z$.

## Why it works

**CHECKED** For fixed $T$, let $\lambda=\sup v(t,\theta)/v(t+T,\theta)$. Iteration precludes $\lambda<1$. If $\lambda>1$, translate any maximizing sequence to time zero and extract a convergent subsequence of the angular points too. The positive lower bound makes the ratio continuous at the limit. The translated inequality has contact, hence equality throughout. Now $V(nT,\theta)=\lambda^{-n}V(0,\theta)$ contradicts $c>0$. Apply the result for both signs of $T$.

**PROVED** The paper takes $v(t,\theta)=e^{rt}w(e^t\theta)$ for a homogeneous fractional Hardy equation. For a positive solution between two multiples of $|x|^{-r}$, the comparison input is proved under radial symmetry or $p(1-s)>1$. Contact with the maximal constant angular profile then removes angular dependence.

## Limits

Compactness without strong comparison allows periodic functions. Dropping the lower bound allows a bounded decaying orbit that never attains its worst ratio. Even perfect comparison leaves every admissible constant. I did not verify all regularity and comparison lemmas.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) — Take interior translates of a hypothetical long run of Wilson defects in $[1/100,C]$. A comparison principle would reduce limiting runs to plateaus. **CHECKED** Any constant in that interval passes the contact test. Using $e^{-\Phi}$ and a one-sided maximum avoids a uniform upper bound on all defects. The [selection and two failure tests](../work/2026-12-25/b22/wilson.md) isolate the remaining spatial comparison and multiplicity problems. Open.
