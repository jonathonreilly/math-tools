---
name: Quadratic loss for two dual order tests
does: Make the negative part of a correlation second order in the uniform density error.
use_when: Both observables test positively against increasing functions but may themselves fail monotonicity.
kind: comparison
field: Ferromagnetic spin systems
status: proved
checked: CHECKED the coupling argument and constant by hand and the mixed difference in Lean, dualIdentity in work/Trace.lean (assistant)
source: https://mathpreprints.org/WZXBR.CCGJF/v2.pdf Lemma 2.10, transport and second difference (2.13), pp. 12–13
found: 2026-12-26
---

## Statement

PROVED. Let two finite posets have positive probability masses $\mu,\nu$. Suppose a joint law has those marginals and relative density $p$ against their product, $|p-1|\le q<1$, with
$$p(x',y')p(x,y)\ge p(x',y)p(x,y')\quad (x\le x',\ y\le y').$$
For real $g,h$ with nonnegative pairing with every increasing function in their respective spaces,
$$E[g(X)h(Y)]\ge-\frac{q^2}{1-q}\|g\|_{L^2(\mu)}\|h\|_{L^2(\nu)}.$$
The paper uses $q\le1/2$.

## Why it works

CITED Strassen coupling. Constant tests of either sign give zero means. Move the negative part of $g\mu$ upwards to its positive part, and likewise for $h\nu$. Their coupling masses are at most half the respective norms. Integrating twice turns the product into a mixed difference. CHECKED for $a,b,c,d$ in displayed order $p(x',y'),p(x',y),p(x,y'),p(x,y)$,
$$d(a-b-c+d)=(ad-bc)+(b-d)(c-d)\ge-4q^2.$$
Divide by $d\ge1-q$ and multiply by the masses. This error disappears under a leading-order rescaling if the rescaling times $q^2$ tends to zero.

## Limits

Uniform relative density control is stronger than decay on typical pairs. The argument does not produce the order or the leading decay rate. I did not verify continuum self-duality.

## Tried on

- Yang–Mills mass gap (2026-12-26) · ARGUED · Untested. A Wilson analogue needs an order on invariant boundary data. A negative cross minor in a two-by-two table of ordered events kills the log-supermodularity input. No natural order with that property is established.
