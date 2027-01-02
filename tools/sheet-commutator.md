---
name: Commutator jump from two finite-width sheets
does: Recover a nonabelian corner term while avoiding undefined products of discontinuous fields.
use_when: Two shrinking layers overlap and only one factor of a nonlinear term has bounded integrated variation.
kind: local-to-global
field: Classical Yang–Mills theory
status: conditional
checked: CHECKED the error estimate, orientation and commuting limit by hand.
source: https://arxiv.org/pdf/2612.37214v1 §III B, Eqs. (4)–(9), pp. 10–12 and Appendix A, pp. 41–42
found: 2026-12-28
---

## Statement

PROVED under uniform bounds. Use light-cone coordinates $u=\xi^-,v=\xi^+$ and smooth classical Yang–Mills fields on $[-a,a]\times[-b,b]$ with transverse coordinates in an open set, in gauge $A^-=0$. Take $D^\mu=\partial^\mu-igA^\mu$, $F^{\mu\nu}=(i/g)[D^\mu,D^\nu]$, $[D_\mu,F^{\mu\nu}]=J^\nu$, no transverse current and separately covariantly conserved lightlike sheet currents $J^+$ and $J^-$, with no extra corner source. Use the same matching gauge for all corner limits. Locally uniformly in transverse position, assume bounds independent of $a,b$ on $A^+,A^i,F^{+-},F^{ij},[D^i,A^+],[D^i,F^{+-}],[D^j,F^{ji}]$, and $\sup_v\int_{-a}^a\|\partial_u A^i\|du$. Assume incident corner limits exist. Write $\Delta_1^i,\Delta_2^i$ for changes of $A^i$ along the lower edge in increasing $u$ and the left edge in increasing $v$. Let $\delta$ denote upper right minus lower right minus upper left plus lower left. Then as $a,b\to0$ independently
$$\delta A^i\to0,\qquad \delta F^{+-}\to ig\sum_{j=1}^2[\Delta_1^j,\Delta_2^j]$$
with the second limit in transverse distributions. Identifying this corner with an outgoing regional trace requires that extra convergence assumption.

## Why it works

The field equation and Bianchi identity give a bounded $v$ derivative of $F^{j+}$. From $F^{j+}=[D^j,A^+]-\partial_u A^j$, the top-minus-bottom difference in $A^j$ tends uniformly across the layer to $\Delta_2^j$. Subtract the integrated Gauss equations. The source cancels by conservation. The change of $F^{j+}$ costs $O(ab)$ after testing transversely.

CHECKED. In the remaining commutator replace the change of potential by its uniform limit. The error is bounded by twice the uniform error times $\int\|F^{j+}\|du$, bounded by variation plus $O(a)$. The lower-edge integral tends to $-\Delta_1^j$, giving $[\Delta_2^j,-\Delta_1^j]=[\Delta_1^j,\Delta_2^j]$.

## Limits

The assumed bounds are substantive. This local proof does not produce them for arbitrary sources or identify unrestricted singular products. I did not check global matching of all regions.

## Tried on

- Yang–Mills mass gap (2026-12-28) — ARGUED. Test a crossed pair of finite Wilson transports where U(1) gives exactly zero commutator. A commuting SU(2) background kills any uniform positive lower bound from the jump alone. Classical source-driven evolution gives no vacuum probability of nonalignment. Failed as an exterior-uniform estimate.
