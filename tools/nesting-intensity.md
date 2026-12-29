---
name: Transfer logarithmic intensity by endpoint mismatches
does: Convert a nesting rate for radii into a mean area count without a deterministic shape comparison.
use_when: Large eccentric objects make uniform radius-to-volume estimates false.
kind: counting
field: Conformal loop ensembles
status: proved
checked: CHECKED the intensity factor, inverse-area normalization and endpoint error (assistant)
source: https://hexagonmath.org/pdf/2612.07451v1 §3, Lemma 3.2, pp. 4–5 and §5, Lemma 5.2
found: 2026-12-26
---

## Statement

PROVED for area and conformal radius. CHECKED abstract form. For positive paired marks $(A_i,R_i)$ at a typical point, assume the expected counting measure of $A_i$ is locally finite on $(0,\infty)$ and invariant under every dilation. Suppose for $p>0$ that the expected number of indices on which $A_i>x^p$ and $R_i>x$ disagree is at most $M$ uniformly for $0<x\le1$. If
$$E\#\{i:t<R_i\le1\}\sim b\log(1/t),\qquad b>0,$$
then the mean measure of $A$ is $(b/p)\,da/a$, and $E\sum_{A_i>s}s/A_i=b/p$ for every $s>0$.

## Why it works

CHECKED. On a log scale the area intensity is constant $c$. The expected counts in the corresponding windows differ by at most $2M$ from their endpoint discrepancies. Hence $pc=b$. Integrate the weight $s/a$ against this measure. For objects counted at each interior point, integrating $s/A_i$ over the entire interior counts each object with weight $s$. CITED renewal theory supplies $b=1/E B$ for logarithmic conformal-radius decrements $B$, with $p=2$. The paper counts both loop colors before dividing by two.

## Limits

The bound on mismatch counts must be integrable. A first moment does not give concentration. The source conditions inside a separating loop and controls radius overshoot for this additional step. I did not check those estimates. Its Theorem 1.3 alone imports the disputed FK convergence.

## Tried on

- Yang–Mills mass gap (2026-12-26) · ARGUED · Untested. For positive defect ensembles compare size measured by volume with a blocking radius. Reject the transfer if long thin winding objects produce endpoint mismatches of order the number of scales. Even a mean count would need a bridge to the signed pressure difference.
