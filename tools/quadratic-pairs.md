---
name: Reconstructing ray pairs from a signed norm factorization
does: Counts nearby ideal pairs in independent norm and angular windows uniformly in the field and modulus.
use_when: Two anisotropic widths need to save simultaneously despite many generators and units.
kind: counting
field: Analytic number theory
status: proved
checked: CHECKED by Codex by expanding the two norms and checking lattice index and reconstruction multiplicity.
source: https://hexagonmath.org/2612.07637v1 §2, Lemma 2.1, pp. 3–4
found: 2026-12-28
---

## Statement

**PROVED.** Take a real quadratic field of positive fundamental discriminant \(D>1\), maximal order \(\mathcal O\), nonzero integral ideal \(\mathfrak q\) of norm \(Q\), and \(N,U,T\ge1\). Count integral ideal pairs \(\mathfrak a,\mathfrak b\) prime to \(\mathfrak q\), of norms \(m,n\in[N,2N)\), together with totally positive \(\gamma\) satisfying \(\mathfrak a=(\gamma)\mathfrak b,\ \gamma\equiv1\bmod\mathfrak q\) locally at each prime power of the modulus,
\[
|\log(m/n)|\le1/T,\qquad \tfrac12|\log(\gamma/\bar\gamma)|\le1/U .
\]
For every \(\epsilon>0\) the count is \(O_\epsilon(N^\epsilon(N+N^2/(\sqrt D QUT)))\).

## Why it works

**CHECKED.** Remove \(\gamma=1\) at divisor-bound cost. Put \(\alpha=n\gamma\) so \((\alpha)=\mathfrak a\bar{\mathfrak b}\), \(\alpha-\bar\alpha=y\sqrt D\). Then
\[
0\ne z=n(\gamma-1)(\bar\gamma+1)=g+y\sqrt D\in\mathfrak q,\qquad g=m-n.
\]
The other factor after \(\gamma-1\) is integral. The widths give \(|g|\ll N/T,\ |y|\ll N/(\sqrt D U)\) by the hyperbolic sine formula. The coordinate lattice has index at least \(Q/2\) since \([\mathcal O:\mathbb Z[\sqrt D]]=2\). Triangulate the hull using every lattice point. Each triangle costs at least \(Q/4\) area, and the collinear alternative costs \(O(1+N/T+N/(\sqrt D U))\) points.

Reconstruct via the signed factors \(d_\pm=m+n\pm\operatorname{Tr}\alpha\), whose product is \(g^2-Dy^2\ne0\), of magnitude \(O(N^2)\). Their sum and difference recover \(m+n,\operatorname{Tr}\alpha\), and \(g,y\) finish the recovery. Factor \((\alpha)\) to recover the ideals. Integer and quadratic ideal divisor bounds together cost \(O_\epsilon(N^\epsilon)\).

## Limits

**CHECKED.** Total positivity excludes \(-1\). Either coordinate may vanish separately. The character second moment uses orthogonality and Poisson summation afterward. Prime-element conclusions need an additional zero-free hypothesis and were not checked.

## Tried on

- **Yang–Mills (2026-12-28), ARGUED.** No use seen. There is no identified two-coordinate lattice with divisor-bounded fibers for the transfer spectrum.
