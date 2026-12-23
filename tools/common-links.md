---
name: A common-link or sparse-partition dichotomy
does: Find shared removable activity in two hard-core families or split the ground set into two low-pressure sides.
use_when: A positive model is closed under deleting occupied objects and one must compare two windows.
kind: multiscale
field: Extremal combinatorics
status: proved
checked: Codex rederived the activity split and overlap constants, and checked the weighted version of the link identity.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000219-polyhedron-diameter-bound/polyhedron-diameter-bound.pdf (§§6–7 and §8.1, pp. 9–13, Lemmas 6.1–6.3 and 7.2–7.3)
found: 2026-12-22
---

## Statement

**PROVED.** Let \(L,R\) be nonempty down-sets on an \(n\)-element set \(V,\ n\ge1\). Write
\(Z_K(\lambda)=\sum_{T\in K}\prod_{x\in T}\lambda_x,\ \Phi_K=\log Z_K\)
at nonnegative activities, with \(\Phi_K(h;A)=\Phi_K(h1_A)\). Fix \(W\subseteq V,\ h>0,\ 0<\rho<1\). Put \(\ell=\log(4/\rho),\ \delta=\rho/8,\ b=\rho^2 h/(32\ell)\). At least one of the following holds.
- There is \(D\subseteq W,\ |D|\ge\rho^2n/4\) with \(\Phi_{L\cap R}(b;D)\ge b|D|/2\).
- There is \(W=A\sqcup B\) with \(\Phi_L(h;A),\Phi_R(h;B)\le\rho hn\).

In the first case for every down-set \(K\) containing \(L\cap R\) and \(\lambda\ge b1_D\), some \(T\in L\cap R\) satisfies
\[
 \Phi_{\operatorname{lk}_K T}(\lambda-b1_D)\le\Phi_K(\lambda)-b|D|/2,\quad
 \operatorname{lk}_K T=\{U:U\cap T=\emptyset,\ U\cup T\in K\}.
\]

## Why it works

**PROVED.** If \(\Phi_K(h;W)>\rho hn\), some \(E\subseteq W\) of size \(>\rho n/2\) has \(\Phi_K(b;E)\ge(1-\delta)b|E|\). To see this, within any face add vertices to a record \(T\) while their addition lowers the remaining link partition function at \(b\) by a factor at most \(1-\delta\). There are at most \(bn/\delta\) additions. Every remaining candidate has conditional occupation above \((1-\delta)b\). Condition on the outside and use \(\mathbb E|U|\le\log Z\) for a hard-core face \(U\) (induct by deleting one vertex, using \(1-x\le-\log x\)). Thus candidates form a set of the required pressure density. If all had size at most \(\rho n/2\), the records cost at most \((bn/\delta)\ell+\rho hn/4\) in log weight by scaling their activity by \(\rho/4\). The rest cost at most \(\rho hn/2\), a contradiction.

Pack disjoint such dense sets for \(R\) maximally in \(W\). Their complement is cheap for \(R\). If their union is expensive for \(L\), take an \(L\)-dense set there. It overlaps one packed set in at least the product of their sizes divided by \(n\). On this overlap each loses at most \(2\delta/\rho=1/4\) of the ideal activity. **CITED** Harris–Kleitman for the two decreasing events under independent occupation probabilities \(b/(1+b)\) gives the half bound.

**CHECKED.** Expand each occupied vertex with one of two colors. Exactly
\(Z_K(\sigma+\mu)=\sum_{T\in K}\sigma^T Z_{\operatorname{lk}_K T}(\mu)\).
Keeping the common faces and bounding by their minimum link yields the stated decrement. The face can be empty.

## Limits

The decrement includes the removed activity. No pressure drop at the *original* activities follows. Positivity and downward closure are essential. An absolute expansion may lose the very cancellation under investigation.

## Tried on

- **Yang–Mills (2026-12-22), ARGUED, worth testing.** At fixed physical block scale use *whole* compatible polymers as vertices. Test removal of one object on a wrapping cluster. A closed plaquette surface ceases to be closed when one face is deleted, and a family required to wind loses the empty set. Either breaks a direct application. For positive polymer gases compare unrestricted and forbidden-winding pressures before paying any common bulk cost. No Wilson bound obtained.
- **Diameter of connected layer families (2026-12-22), PROVED in the source, worked in the source.** The common face can be linked throughout the intervening layers. The first test is the interval property for each face.
