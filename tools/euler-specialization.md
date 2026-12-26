---
name: Killing low-degree derivations on a reduced fiber
does: Force all low-degree derivations to be Euler multiples by moving only the highest relation.
use_when: A graded Artinian algebra deforms to as many distinct points as its length.
kind: rigidity
field: Invariant theory
status: proved
checked: CHECKED by Codex by filtered dimension comparison
source: https://arxiv.org/pdf/2612.41349 · §2.2 Lemma 2.2, pp. 5–6
found: 2026-12-26
---

## Statement

**PROVED** in the Weyl invariant setting, **CHECKED** in this presentation-independent form. Let $R$ be a positively weighted polynomial ring over $\mathbb C$, $I_0=(f_1,\ldots,f_{r-1})$, $r\ge2$, with homogeneous relations of positive degrees at most $e$. Take homogeneous $f$ of degree $d>e$. Suppose $A=R/(I_0,f)$ has finite dimension $N$ and $I_0=0,f=1$ (all generators of $I_0$ set to zero) has at least $N$ distinct complex solutions. Then every homogeneous derivation of $A$ of integral degree $s<d-e$ is $cE$, where $E$ multiplies degree $j$ by $j$, $c\in A_s$ and negative components are zero.

## Why it works

Filter $Q=R/(I_0,f-1)$ by weighted degree. The leading relations give a surjection $A\to\mathrm{gr}\,Q$, while evaluation at the points surjects $Q\to\mathbb C^N$ by interpolation. Dimensions force both to be isomorphisms. In particular a homogeneous polynomial vanishing in $Q$ vanishes in $A$.

Lift a derivation on polynomial generators homogeneously. By degree its images of the lower relations lie in $I_0$. Write the image of $f$ modulo $I_0$ as $duf$ with $u$ homogeneous of degree $s$. Subtract $uE$. This corrected lift descends to $Q$, whose idempotents force all derivations to vanish. Apply the leading-degree observation on each generator and descend.

## Limits

The strict degree gap prevents a lower relation from acquiring an $f$ term. Counting with multiplicity cannot replace distinct points. **CITED** in the paper, a regular Coxeter eigenvector and orbit interpolation supply the point count. I did not rederive that input.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No use seen for the pressure. Reducedness of a finite algebra does not bound the analytic cost of lifting operators.
- **ARGUED · Halperin conjecture (2026-12-26), untested beyond this class.** For even complete intersections this kills all negative derivations if the top relation admits the indicated specialization. A nonreduced fiber blocks this test.
