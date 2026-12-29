---
name: Gaussian gluing with a slowly removed cutoff
does: Recover a diagonal integral as a limit of admissible tests on two copies of each seam.
use_when: A distribution accepts Schwartz tests but restriction to the desired diagonal has not been justified.
kind: comparison
field: Distributional quantum field theory
status: proved
checked: CHECKED by Codex for a dominated kernel model and the normalization. The oscillatory domination theorem was not replayed.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/andersen-kashaev-teichmuller-tqft.html §5, AL 3.19 and AL 3.21
found: 2026-12-28
---

## Statement

**PROVED** AL 3.21 uses paired Gaussians to glue nondegenerate shaped triangulations when the glued triangulation is also nondegenerate. **CHECKED** sufficient analytic version. Let \(x,y\in\mathbb R^k\) be seam coordinates, \(z\in\mathbb R^m\) exterior, \(\varphi\) Schwartz. Test with
\[
g_s=\varphi(z)s^k\exp[-\pi(s^2|x-y|^2+|x|^2/s^2)],\quad s=1,2,\ldots .
\]
Suppose \(T(g_s)=\lim_{\epsilon\downarrow0}\int F_\epsilon(x,y,z)g_s\,dx\,dy\,dz\), with absolutely convergent integrals. Assume \(F_\epsilon(x,x+u/s,z)\to H(x,z)\) almost everywhere jointly as \(s\to\infty,\epsilon\downarrow0\), and after multiplication by \(|\varphi(z)|e^{-\pi|u|^2}\) their moduli are dominated by one integrable function of \(x,u,z\) for \(s\ge1,0<\epsilon\le1\). Then \(T(g_s)\to\int H(x,z)\varphi(z)\,dx\,dz\).

## Why it works

**CHECKED**. For each \(s\) choose \(\epsilon_s<1/s\) making the first approximation error less than \(1/s\). Substitute \(y=x+u/s\). The Jacobian cancels \(s^k\) exactly and the remaining Gaussian in \(u\) has mass one. The cutoff tends to one and is bounded by one. Dominated convergence now applies to a single sequence. The slow factor makes the test Schwartz even along the free diagonal.

## Limits

Temperateness alone fails. Testing a delta on \(x=y\) times a nonnegative compactly supported density of positive integral gives growth of order \(s^k\) with no exterior variables. The paper obtains domination after its seam rewrite. The pointwise kernel assumptions here are sufficient and need not hold before such a rewrite.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28).** A possible check for gluing continuum boundary distributions. First test uniform integrability as the seam dimension increases. A cutoff-dependent dominating integral kills the transfer. No direct use for compact finite-lattice gluing.
