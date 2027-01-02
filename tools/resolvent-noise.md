---
name: Independent gamma-time noise on all Wilson links
does: Factors the exact interacting law into a positive precursor and a product of equal smoothing kernels, giving a reversible finite-range transition.
use_when: The density is a plaquette exponential and differentiating each interaction costs uniformly bounded factors.
kind: construction
field: Lattice gauge theory and probability
status: proved
checked: CHECKED the connected-position recursion, posterior locality and polynomial argument by hand. No Lean replay.
source: https://github.com/rgbeast/pc141-noise/blob/c70930dc6b2b911cca5d0470fdf091afb5f2459f/paper.pdf · G. I. Rubtsov, Theorems 1 and 4, Corollary 5.
found: 2027-01-01
---

## Statement

**PROVED.** For the four-dimensional periodic SU(2) Wilson law with sides at least four and any subset of links frozen, use the nonpositive round Laplacians $\Delta_e$ on the free links. Put $N\ge\max(4,\lceil\beta/2\rceil)$ integral, $\beta\ge0$, $t=\epsilon/(2N)^2$, $0<\epsilon\le1/800$. For density $p$ and $A_e=1-t\Delta_e$, all $p_{\bf n}=\prod A_e^{n_e}p$, $0\le n_e\le N$, are probability densities. One more allowed factor changes the value by a ratio in $1\pm300\epsilon$. From $p_* =p_{(N,\ldots,N)}$ run independent link heat flows at independent gamma times of shape $N$, scale $t$. This gives $p$ exactly.

## Why it works

**PROVED.** Expand the derivative slots of each inverse factor on the exponential. A block in the product rule can touch only one face at a time. On joining positions sharing a block, connected components have activities $w(C)$ with $\sum_{C\ni i}2^{|C|}|w(C)|\le600\epsilon$. Delete position $i$. Restoring its component costs at most $2^{|C|-1}$ times its activity by induction on the other positions using the lower ratio $1/2$. This closes the ratio bound. The forward resolvent averages heat over an exponential time.

**CHECKED.** Write $Q$ for forward conditional expectation and $K=Q^*Q$. The posterior on a subset $A$ uses the resolvent there multiplied by $(\prod_{e\in A}A_e^N p)(z_A,x_{A^c})/p(x)$. Nonincident factors cancel. Thus $K$ expands support by one plaquette step. Independent forward noises imply $\langle g,K^j f\rangle=\langle g,f\rangle$ up to the support distance $\ell$. Replace $K^j$ by any polynomial of degree at most $\ell$ equal to one at one.

## Limits

**ARGUED.** The precursor can retain long-range dependence. A fixed positive deterministic heat time is excluded at positive coupling on the unfrozen torus by the paper's one-link test. There is no volume-uniform lower comparison of $p_*/p$ in the ratio statement.

## Tried on

- Yang–Mills mass gap (2027-01-01) · **ARGUED · Open.** A Chebyshev filter makes the fast part of a pairing at distance $\ell$ at most $2e^{-2\ell\sqrt\eta}\|f\|\|g\|$. Test the projection of centered physical words on $I-K<\eta$ for $\eta$ of order the mesh squared. The missing bound concerns this projection.
