---
name: Large constant fiber from graph energy across coprime torsion
does: Extract one repeated value of a map from many additive coincidences of its graph.
use_when: A multiplier annihilates the domain and remains injective on the range.
kind: local-to-global
field: Additive combinatorics
status: proved
checked: CHECKED by Codex on dilation injectivity and the binary covering recursion
source: https://hexagonmath.org/2612.09560v1 pp. 9–11, Propositions 3.1 and 3.3, Lemma 3.2
found: 2026-12-28
---

## Statement

**PROVED.** Let \(A,\Gamma\) be abelian groups, \(m\ge1\) integral with \(mA=0\) and multiplication by \(m\) injective on \(\Gamma\). For \(H\subset A\), \(|H|\le N\) a positive integer bound, and \(\beta:H\to\Gamma\), suppose at least \(\eta N^3\) ordered quadruples in \(H^4\) have \(a-b=c-d\) and \(\beta(a)-\beta(b)=\beta(c)-\beta(d)\), with \(\eta>0\). Some fiber has size at least
\[
 \frac{\eta N}{8}(\eta^{10}/2^{24})^{\min(m+1,3+6\lfloor\log_2m\rfloor)} .
\]

## Why it works

**PROVED.** A quantitative Balog–Szemerédi–Gowers argument finds a graph subset \(P\) of size at least \(\eta N/8\), with \(\kappa=|P-P|/|P|\le2^{24}/\eta^{10}\). **CHECKED.** Write \(j\cdot P\) for dilation and \(jP\) for sumset. Addition on \(P\times(m\cdot P)\) is injective since the first coordinate recovers the graph point, and \(|m\cdot P|=|\pi_2P|\). **CITED** Plünnecke–Ruzsa gives the exponent \(m+1\), and covering puts \(3P-2P\) in \(\le\kappa^6\) translates of \(P-P\). If \(rp=f+x-y\), then \((2r+e)p=2f-c+(2x+ep+c-2y)\), choosing \(c\in P\) for \(e=0\) and \(c=0\) for \(e=1\). Thus one covering per binary step suffices. Adding \(P\) costs another \(\kappa^3\). Divide by the number of second coordinates.

## Limits

I did not optimize or replay the graph extraction constant. Without injectivity a large subgroup graph can have singleton fibers.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — No direct use. A center coordinate has exponent two, but the remainder of the SU(2) boundary is neither an abelian group of odd order nor a graph over the center.
