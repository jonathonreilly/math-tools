---
name: Discarding the common end in route intersections
does: Upgrade bounded exponential contacts to a small chance of any active contact by spreading the other endpoint.
use_when: Two transports share a compulsory tag but the observed copy can stay fixed for a short prefix.
kind: multiscale
field: Probability and quantum depletion
status: proved
checked: Codex checked the ternary atom argument, endpoint averaging, exponents and distinction between rejection and margin. Full obstacle construction not audited.
source: OpenAI math, [§7, proposition and ternary construction](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Quantum-Depletion-and-Momentum-Distribution-in-the-Dilute-Hard-Sphere-Bose-Gas-October-5-2026/build/sections/routes.tex#L1-L199), [§7, contact tail](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Quantum-Depletion-and-Momentum-Distribution-in-the-Dilute-Hard-Sphere-Bose-Gas-October-5-2026/build/sections/routes.tex#L455-L602), [§6, imported hypothesis](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Quantum-Depletion-for-Fixed-Bounded-Repulsive-Potentials-October-5-2026/build/source/sections/long-palm.tex#L14-L90)
found: 2026-12-22
---

## Statement

**PROVED** in the hard-sphere depletion paper, **CITED** in the bounded-potential paper. Use the three-dimensional periodic lattice of side $K$ with maximum distance and random bad sites satisfying $P(A\subseteq\mathcal B)\le p^{|A|}$ for all $A$. Fix integers $r\ge1,q\ge0$ and $c_Q>0$. Let $Q$ be a projected lattice cube of side $\le c_QR$, every point having forward first displacement in $[.29K,.46K]$ from $z$. For sufficiently large $R,\ K\ge C_0 R$ and sufficiently small $p$, there is an event $E$ inside the event $M$ that the $10R$ neighborhoods of $z,Q$ are good, with
$$
 P(M\setminus E)\le K^3(Ap)^{\lfloor K/[10(r+2)]\rfloor}+CR^3e^{-cR},\quad Ap<1.
$$
On $E$ draw independent simple good nearest-neighbor routes from $z$ to $y,y'\in Q$ conditional on the common environment. Put $h=\lfloor\sqrt R\rfloor$. Delete each prefix through the last visit within $h$ of $z$ and then restore up to $q$ preceding indices. Prefixes have length $O(h)$. Let $J,J_*$ count vertex pairs within distance $r$ on whole and retained routes. Then $E[\mathbf1_Ee^{\kappa J}]\le C$ at each fixed endpoint pair, while for deterministic joint probability weights $\omega(y,y')\le C_\omega R^{-6}$,
$$
 \sum\omega(y,y')P(E,\ J_*>0)\le CC_\omega R^{-(\sigma-1/2)/2},
 \qquad \sigma=\log 2/\log 3.
$$
Constants depend only on $r,q,c_Q$.

## Why it works

**CHECKED.** Give a ternary tree root sign $+1$. Two children inherit and the third gets an independent fair sign. Use partial sums of leaf signs. A fresh aligned depth $d$ subtree in $k$ future steps with $3^d>k/6$ has one independent binary digit at every depth, so a conditional atom is at most $2^{-d}$. Fold two independent sums around the midpoint as in [folded routes](folded-routes.md), adding them to the floored linear drifts. The ordered-hit kernel is summable since $2\sigma>1$.

**PROVED.** Register a possible obstacle detour by a root index of the nominal walk and component size $m$, costing $(Ap)^m$. For contacts outside distance $H$, the bulk time sum costs $O(H^{1-2\sigma})$ after summing sizes. At $s$ steps from the variable end and fixed first coordinate, at most $O((s+m+1)^2)$ transverse endpoints can meet the opposing walk. **CHECKED.** The joint weight bound, $O(R^3)$ opposing choices and $O(R)$ first-coordinate choices give $O(H^3/R^2)$ after summing $s=O(H),m=O(H)$ with the geometric weight. Large components add $O(e^{-cH})$. Take $H=h-q$.

## Limits

**CHECKED.** A fixed $p>0$ need not make $M$ likely as $R$ grows. Check $P(M^c)$ separately, for instance by $O(pR^3)$. Equal fixed terminal points force contact. A cost for changing the discarded part must be estimated separately in the other copy.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), untested.** For a smeared endpoint comparison test if the two histories can share an unchanged collar without altering the target observable. A fixed endpoint at both ends or an inverse acceptance probability growing with the mesh defeats this use.
- **ARGUED · Interacting Bose gas near criticality (2026-12-22), open.** Balance the empty margin probability with the number of dispersed tags before attempting an infrared estimate.
