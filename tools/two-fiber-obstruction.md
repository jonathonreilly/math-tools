---
name: Different local obstructions on two global fibers
does: Produce smooth locally soluble quartics with no global point by eliminating each possible global level at a different place.
use_when: An auxiliary curve has very few global points while its local points can switch fibers.
kind: counterexample
field: Diophantine geometry
status: proved
checked: CHECKED by Codex on smoothness, the primitive-vector valuation argument and local lifting for the first family.
source: https://hexagonmath.org/pdf/2612.08158v1 pp. 4–7, (2) and Lemmas 3.2–3.4
found: 2026-12-26
---

## Statement

PROVED. Let \(M\) be a compositum of real quadratic fields whose positive radicands are supported on primes \(p\equiv1\bmod24\) where 2 is not a cube. The paper proves \(y(y+1)=x^3\) has only \((0,0),(0,-1)\) as affine \(M\)-points. For \(a>0,\ a\equiv1\bmod4,\ t\in\mathbb Z\setminus\{0,1\},\ c\in\mathbb Z\), put
\[
 B=Y^2+XY+(1-a)X^2/4,\quad H=B+cW^2-t,\quad H(H+1)=Z^3 .
\]
Omit \(W\) for \(c=0\). Assume \(M\) embeds in both \(\mathbb Q_\ell,\mathbb Q_b\) for distinct odd primes with \(a\) a nonsquare unit at each, \(v_\ell(t)=v_b(t-1)=1\). If \(c\ne0\), assume it has valuation one at each and \(t/c,(t-1)/c\) are nonsquares modulo \(\ell,b\) respectively. Then there is no \(M\)-point. Yet if every prime dividing \(a\) is \(1\bmod4\) and divides \(t\), there are smooth integral points at every prime and a real point. The affine hypersurface is smooth and geometrically integral.

## Why it works

The source proves the two-point input by square-class descent for every supported twist in \(\mathbb Q(\sqrt[3]2)\), excluding the nontrivial positive-norm unit class at two. Character decomposition treats finite layers and good reduction at two bounds odd torsion.

CHECKED. The map \((Z,H)\) leaves the two levels \(B+cW^2=t,t-1\). At the assigned prime anisotropy modulo that prime forces even valuation of nonzero \(B\) after scaling to a primitive vector. For the right side minus \(cW^2\) the valuation is odd even for negative valuation of \(W\). For integral \(W\) the nonsquare prevents cancellation. Neither level works globally. Locally set \(W=Z=0\) and choose whichever level is a unit away from \(a\). At odd good primes the split form or finite-field norm represents it nonsingularly. At odd divisors of \(a\) use \(X=0,Y^2=-1\) modulo the prime. At two take \(X=0,Y=1\) modulo two and the odd level, with odd \(X\)-derivative. Lift by Hensel.

Over the reals \(B\) splits. Over the complex numbers write it as \(UV\). Singularities would force \(Z=0\) and all quadratic coordinates zero, impossible. The ring with \(UV=t+y-cW^2\) over the affine curve embeds in the Laurent ring in \(U\) by eliminating \(V\).

## Limits

Different places may choose different levels. Nonexistence persists only while the two-point restriction and the embeddings persist. I did not reconstruct the full twist descent or verify the CITED prime-cluster and linear-prime results for the field construction.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use. Discrete global sectors with different local defects would still require control of the sum over sectors.
- Hilbert's tenth problem over the rationals (2026-12-26). ARGUED. Fixed rational obstructions do not encode an arbitrary computation. The positive branch in this construction adjoins roots, which is unavailable over the rationals.
