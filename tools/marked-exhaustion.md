---
name: Certifying orbit exhaustion by anchored markings
does: Use an anchored census and local stabilizer upper bounds to certify a complete list of orbits.
use_when: Repeated symmetric objects make canonicalizing every extension expensive.
kind: computation-to-proof
field: Finite projective geometry
status: proved
checked: CHECKED by Codex on fiber multiplicities and in Lean on the final mass identity only
source: https://hexagonmath.org/2612.07456v1 §§2–3, §5 and verification note
found: 2026-12-28
---

## Statement

PROVED counting argument. Let a finite group $G$ act on a finite configuration family. Suppose every object $Y$ has a nonempty equivariant set of markings, of size $m(Y)$. For each marking exactly $a>0$ group elements send it to the prescribed anchor. Assume that for any $g$ with anchored image $gY$, exactly one marking of $Y$ is so sent. If the number of distinct anchored objects is at most $N$ and inequivalent candidates $Y_i$ have stabilizer upper bounds $s_i$, then
\[
 \sum_i a m(Y_i)/s_i=N
\]
certifies exhaustion and equality in all the bounds.

## Why it works

Count transporters in each orbit. Each anchored image has exactly $|\operatorname{Stab}(Y)|$ preimages in $G$. Every unlisted orbit would contribute a positive integer.

For 21-point sets in $\mathrm{PG}(5,4)$ with every four columns independent, the paper first rules out sections of sizes above nine. Mark a nine-point hyperplane section, an ordered dependent five-tuple therein, a further point inside and one outside. If $c$ counts section and unordered circuit pairs, $m=5!\,4\cdot12c$. Normalize the first four points to coordinate points and the fifth to their sum. A field automorphism and two free scales give $a=18$. To bound stabilizers distinguish one point or an ordered pair, then refine colors by incident section-color multisets. If all points become distinct and pointwise fixation is trivial, possible images of the marks bound the stabilizer.

## Limits

CHECKED the fiber count. Lean checks only the arithmetic for $(c,s)=(1125,18),(1008,252)$ and $N=6\,894\,720$ in work/Witness.lean, declaration Witness.marking. The census, inequivalence and stabilizer bounds are paper inputs here. I did not regenerate the extension trees. The paper distinguishes checking saved lists from proving their exhaustion. Forbidding larger sections prematurely could make $m(Y)=0$ for a missed orbit.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no direct use for continuous Wilson variables. Possible audit of finite orbit enumerations in a truncation. Try to find an unmarkable configuration first. Even exact counting would need a cutoff-uniform remainder.
