---
name: "Binary torsion relations with a common transport sign"
does: "Realize prescribed cyclic summands in one homology degree using one subset position per binary digit."
use_when: "A sparse simplicial boundary presentation must simulate integer multiplication with entries of magnitude one."
kind: construction
field: "Simplicial homology"
status: proved
checked: "CHECKED by Codex. Eliminated all digit variables and checked that the two transport signs coincide."
source: "https://hexagonmath.org/2612.07427v3 §§2,4–6, presentation, local triangle relations, transport and one-block realization"
found: 2026-12-28
---

## Statement

**PROVED.** For \(d\ge3,\ n\ge d+13\), integers \(m_j\ge2\) with
\[
 \sum_j\lceil\log_2m_j\rceil\le\binom{n-14}{d-2}+\binom{n-15}{d-3}-2 ,
\]
there is a complex on \(n\) vertices with full \((d-1)\)-skeleton, \(\binom{n-1}d\) top \(d\)-faces and sole possibly nonzero reduced integral homology \(\widetilde H_{d-1}=\bigoplus_j\mathbb Z/m_j\).

Use one root, \(s=n-13\) main vertices and twelve auxiliaries \(a,b,p,q\) and eight colors. Use the [subset path](colored-subset-track.md) with \(k=d-2,\ h=s-k\). Assign consecutive disjoint intervals of length \(\ell_j=\lceil\log_2m_j\rceil\), with digits of \(2^{\ell_j}-m_j\) most significant first.

## Why it works

Represent a generator for each nonroot \(d\)-set by the boundary of its cone at the root. Include the cone (kill the generator) unless retained below. At a position \(S\) with colors \(c,e\) and digit \(\theta\), retain \(S\) plus each pair
\(ac,ae,bc,be,bp,qc,qe,pe\), also \(ap,qp\) if \(\theta=1\). Omit \(be\) at an interval end. Add faces consisting of \(S\) with triples
\(ace,bcp,bqc,qce,bpe,qpe\), also \(acp,aqp\) for digit 1 and \(abc\) at an interval start. Between consecutive positions within an interval add their union with \(ae\) and with \(be\), where \(e\) is the shared color.

**CHECKED.** Interpret oriented pairs antisymmetrically. Each triangle gives \([uv]+[vw]=[uw]\). With \(z=[ac],x=[bc]\) elimination gives \([ae]=z,\ [bp]=[qc]=[qe]=x,\ [qp]=\theta z,\ [pe]=x-\theta z,\ [be]=2x-\theta z\). The two linking faces have the same main-vertex deletion signs, and the color condition leaves only the two intended terms in each. Starting with \(x=z\), both coordinates carry the same cumulative sign, so the last omitted pair imposes \(m_j z=0\) up to sign. Each step retains \(8+2\theta\) pairs before end deletion and contributes \(6+2\theta\) triangles before links and start. Totals agree. Finite cokernel thus leaves no top kernel.

## Limits

Order the root first and main vertices before auxiliaries. A sign discrepancy between the two links would change the digit recurrence. The construction bounds realizable size from below. I did not check the multi-block refinements or asymptotic optimality.

## Tried on

- **Yang–Mills (2026-12-28)** **ARGUED.** No direct use. Integer torsion does not bound an untwisted thermal trace.

- **Newman's extreme torsion question (2026-12-28)** The subset budget gives an explicit lower construction. One bit per position leaves the logarithmic factor discussed in the paper's final section.
