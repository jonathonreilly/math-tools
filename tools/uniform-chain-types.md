---
name: Uniform simplex types for ascending tori
does: Turns finite commuting diagrams into one iterate filling all cycles of bounded type and a group of type F∞.
use_when: Products of modules require simultaneous support control but no bound on lengths or coefficients.
kind: local-to-global
field: Geometric group theory
status: proved
checked: Codex checked the homotopy truncation, tensor signs, direction of the shift and product reassembly by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Simple-F-infinity-overgroups-of-groups-with-decidable-word-problem-September-23-2026/paper.pdf §2, Theorem 2.2, Lemma 2.5, Proposition 2.6 and §4.3 and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-universal-group-of-type-F-infinity-September-23-2026/paper.pdf §§5–7, ascending torus, fillings and product modules
found: 2026-12-28
---

## Statement

**PROVED.** Let $U$ be a group, $f:U\to U$ injective, $f=ba$ for homomorphisms $U\xrightarrow a P\xrightarrow b U$ with $P$ finitely presented. Take two finite systems of endomorphisms of $U$ with a common distinguished member $f$. Specify relations $h=h_1h_2$ (pointwise) with $h_1(U)$ commuting elementwise with $h_2(U)$. Require that for any abelian target, every assignment respecting the corresponding **additive** relations kills the distinguished value after multiplication by 2 in the first system and 3 in the second. The papers use the following concrete systems. In each characteristic $p=2,3$ index by all idempotents in the three matrix algebras of binary prefix replacements for $(00,01,1),(000,01,1),(001,01,1)$, with common operators identified. Matrix unit $ij$ replaces prefix $j$ by $i$ and kills other basis strings. Take every sum $E+F$ present with $EF=FE=0$ and distinguish the full identity. See [the proof of the additive test](prefix-idempotents.md). **CHECKED** the stated abstract property suffices.

For finite symmetric $A\subset U$ containing $1$, use the integral complex $C^A$ on tuples with all differences $u_i^{-1}u_j\in A$, alternating deletion boundary and consecutive repeats zero. For each $n\ge0$ there exist $k\ge0$ and such a finite $B$ so **every** reduced $n$-cycle in $C^A$ maps by $f^k$ to a boundary in $C^B$. Moreover $U$ embeds in $J=\langle U,t\mid t^{-1}ut=f(u)\rangle$ and $J$ has a classifying space with finitely many cells in each dimension.

## Why it works

**PROVED.** Start with paths to $f(u)$ using generators of $b(P)$. Induct through degrees $q<n$ to homotope a common iterate $F$ to the constant vertex $1$. For each simplex $s$ fill $Fs-H_{q-1}\partial s$ using the preceding degree-$q$ theorem. It is a cycle of uniformly bounded type, so one further iterate works on every $s$. Postcompose all earlier choices too.

**CHECKED.** Set $H_n=0$. Then $F'=F-\partial H-H\partial$ is constant in degree zero, zero in intermediate degrees, and agrees with $F$ on top **cycles**. In the Alexander–Whitney diagonal cut after every vertex, replace $F\otimes F$ by $F'\otimes F'$ via
\[
 K(x\otimes y)=Hx\otimes Fy+(-1)^{|x|}F'x\otimes Hy.
\]
The differential cancels the two cross terms. Only endpoint cuts survive after summing the cycle. Shuffle back and apply $(u,v)\mapsto h_1(u)h_2(v)$. The shuffle homotopy can be filled on each simplex by coning in its vertex set squared, keeping types finite. Commuting images bound differences by $h_1(B_1)h_2(B_2)$. All relations thus give additive classes in **one** bounded homology group. The same next-iterate class is killed by 2 and 3.

**PROVED.** For $M=(\mathbb ZJ)^I$ a product, split a tensor cycle coordinatewise by left $U$-cosets. The shift is $m\otimes c\mapsto mt\otimes f_*c$ since $ut=tf(u)$. One iterate fills the entire family. Finite output types let the fillings reassemble because only a finite direct sum crosses the product. Thus the shift is locally nilpotent on positive-degree homology and one minus it is invertible. The tree sequence gives $H_n(J,M)=0$ for $n\ge2$. Interchanging $ba$ with $ab$ gives an isomorphic mapping torus over $P$, hence finite presentation. Index the product by all cellular cycles of the current top degree. A boundary tensor for that family uses finitely many next cells, whose boundaries generate the cycle module. CITED Hurewicz and Whitehead finish by attaching spheres successively.

## Limits

No equivariance of the chosen fillings, uniform mass, algorithm or finite-dimensional model follows. The whole intermediate group must map back into $U$, including for stabilizers. I did not independently check the external topological inputs.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28), failed as a bound on surfaces.** A uniform list of plaquette types permits arbitrarily many translates and arbitrary multiplicity. Already integer multiples of a single nonzero boundary need unbounded filling mass by the boundary norm inequality. A cutoff-independent weight estimate would be additional.
- **ARGUED · Higher finiteness of stabilizers (2026-12-28), worked in the simple-overgroup paper.** Align a marked tuple with its next image by $a$. Replace the shift by $ta^{-1}$ so it fixes the tuple. Restrict the conjugated diagrams and check the full intermediate image using the [corner exchange](steinberg-corners.md).
