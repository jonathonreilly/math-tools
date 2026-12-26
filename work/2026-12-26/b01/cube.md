# Where six-face marginal correction loses uniformity

**CHECKED by hand · 26 December 2026.** This is a transfer test of the [six-offset lemma](https://hexagonmath.org/2612.08358v1) in the auxiliary-items section. The Wilson statements below are my derivation. Two algebraic identities have [Lean proofs](../../../work/2026-12-26/b01/Cube.lean). The measure and asymptotic arguments are hand proofs only. No gap conclusion follows.

## A precise failure on periodic SU(2) boxes

Use periodic side D even, $D\ge4$, independent normalized Haar link reference and density proportional to $\exp(-\beta\sum_p e_p)$ with one copy of each plaquette and $e_p=1-\tfrac12\operatorname{Re\,tr}U_p$. Fix an elementary three-dimensional cube in the four-dimensional box. Transport its six consistently oriented face holonomies to one corner so their ordered product is 1. Write these unit quaternions as $g_i=(u_i,v_i)$ with $v_i\in\mathbb R^3$. Each has $1-u_i=e_{p_i}$. Simultaneous conjugation rotates the six vectors together.

To see the product convention, begin with the bottom face boundary. Glue the four sides in cyclic order along the exposed boundary arcs, obtaining the reverse of the top face boundary with a stem if needed. When a current based boundary $A B C$ replaces the shared path B by the new path L, prepend $A L B^{-1} A^{-1}$ to obtain $A L C$. A basepoint can be kept on the top edge from the first side onward by a common change of basepoint, or kept on a retraced stem. Close by the top face. This constructs the ordered factors by cancellations of links. The estimates work for any such common transport convention.

Choose a uniform unordered pair independently of the links. Let ν be the resulting law of its two faces in increasing index order. Use real, symmetric, simultaneously conjugation-invariant functions h of this pair. For $E_\nu h=0$, put
$$B h=\sum_{i<j}h(g_i,g_j),\qquad Q(h)=\frac{E[(Bh)^2]}{15 E_\nu[h^2]}.$$
This is the quadratic form ratio of the averaged marginal response to a density tilt $1+\epsilon Bh$, since the derivative tested against f equals $E[Bf\,Bh]/15$. Bounded h permits a sufficiently small tilt at each β.

**CHECKED.** There is an explicit centered h with
$$Q(h)\le C\frac{(1+\log\beta)^4}{\beta^2}\quad(\beta\ \text{sufficiently large}),$$
uniformly in D. Consequently a positive uniform lower bound on this entire centered test space is false even in the Wilson ensemble. No claim is made after projecting away approximate relations, for a different family of probes or for the transfer Hamiltonian.

### 1. Geometry and a norm lower bound

Take $H_{ij}=|v_i|^2+|v_j|^2+10v_i\cdot v_j$, $S=\sum_i |v_i|^2$, $w=\sum_i v_i$, and subtract the single mixture mean $m=E_\nu H$ to form h. Summing gives $\sum_{i<j}H_{ij}=5|w|^2$ (Lean, `pairTotal`, summed over coordinates). Moreover $\sum H_{ij}^2\ge c S^2$ for an absolute $c>0$. On the compact sphere $S=1$, simultaneous zeros would force $w=0$. Summing each row would then give $0=S-6|v_i|^2$. The Gram matrix would have diagonal $1/6$ and off-diagonal $-1/30$, of rank five in dimension three. This is impossible.

With $P_j=g_1\cdots g_j$, the ordered-product identity (Lean, `productError`) gives
$$\sum_i(g_i-1)=\sum_{i=2}^6(1-P_{i-1})(g_i-1).$$
Unit multiplication is isometric. Thus $|w|\le\sum_{j<i}|1-g_j||1-g_i|\le(5/2)\sum|1-g_i|^2=5\sum e_{p_i}$. Taking norms before the ordered cancellation would lose a power of the deviation.

### 2. Uniform upper moments without independent plaquettes

For any one face and $t>0$,
$$\Pr(e_p\ge t)\le\exp\{C_0+C_1\log\beta-\beta t/4\},\qquad \beta\ge2.$$
Here is the reflection argument. Mark a closed unit four-cell containing p with the event. Propagate its placement to all cells by reflection in coordinate site planes. This is consistent on the even torus since the orientation in each axis alternates. Reversal of a face does not change its energy. For a nonempty set A of marked cells use the expectation of the product of event indicators raised to $1/|A|$. Maximize this quantity over subsets. For either half between opposite site planes, reflect its marks to the other half. The original expectation squared is at most the product of the two reflected expectations. Indeed, condition on all links lying in the two separating planes. No plaquette uses exclusive links from both halves, the half laws are conditionally independent and are exchanged by reflection fixing those links. Apply conditional factorization followed by Cauchy–Schwarz.

If the maximum is positive, every nonempty reflected copy of a maximizing half of a maximizing pattern also attains the maximum, by the weighted geometric mean inequality (an empty product is one). In a chosen axis start with a nonempty layer and double its run of identical layers by reflecting a half containing that run with a plane at the run's end. Once the run fills half the torus, reflect that half. This gives constancy in the chosen axis. Repeat along the other axes, preserving the earlier constancies. Hence the single-mark probability is bounded by the fully marked probability to the power $1/D^4$. If the maximum is zero the conclusion is immediate.

Each face belongs to four unit four-cells. Full marking requires energy at least $t D^4/4$. For the denominator restrict each of the $4D^4$ links to chord distance $\beta^{-1/2}$ of 1. Each Haar mass is at least $c\beta^{-3/2}$ by the smooth three-dimensional chart. Each plaquette costs at most $8/\beta$ by the triangle inequality and there are $6D^4$ of them. Thus $Z\ge\exp[-D^4(C_0+C_1\log\beta)]$, giving the asserted tail. Integrating the smaller of this tail and one (split at $4(C_0+C_1\log\beta)/\beta$ with positive constants) gives $E e_p^4=O(((1+\log\beta)/\beta)^4)$.

### 3. A lower moment and centering

Condition on all links except one on p. The conditional density on the unit three-sphere is proportional to $\exp(\beta a\cdot q)$ with $|a|\le6$, since each of the six incident plaquettes contributes one orthogonal image of a coordinate. A cap of radius $\beta^{-1/2}$ around a maximum costs at most 3 in exponent. The normalized density is therefore at most $C\beta^{3/2}$. Before the common transport, the plaquette is an orthogonal image of q and transport preserves the magnitude of its imaginary part. The set $|v_i|\le c_0/\sqrt\beta$ lies in two caps of combined Haar measure $O(c_0^3\beta^{-3/2})$. Choose $c_0$ small. Its conditional probability is at most half. In particular $E S^2\gtrsim\beta^{-2}$.

Now $225m^2\le E[(\sum H_{ij})^2]=25E|w|^4=O(((1+\log\beta)/\beta)^4)$ by steps 1–2. Thus $15 E_\nu h^2=E\sum H_{ij}^2-15m^2\gtrsim\beta^{-2}$. Centering decreases the numerator. Division proves the bound.

### 4. A direct test of the requested marginal change

**CHECKED.** Allow any centered square-integrable first variation W of the full link density, including nonlocal changes. If the induced pair-marginal density derivative relative to ν is g, then, with $\hat h=h/\|h\|_{L^2(\nu)}$,
$$|\langle g,\hat h\rangle_\nu|=|E[W B\hat h]|/15\le\|W\|_2\sqrt{Q(h)/15}.$$
Hence prescribing $g=\hat h$ would require $\|W\|_2\gtrsim\beta/(1+\log\beta)^2$ even if the prescription is attainable. This version avoids any assumption that a particular tilt algorithm is optimal. For a given application only the projection of its actual g matters. It might vanish.

**CHECKED · Periodic U(1) control.** Replace unit quaternions by unit complex numbers, use imaginary parts in one real dimension and the same oriented product. The forbidden Gram rank is still five. The cap factors in steps 2 and 3 become $\beta^{-1/2}$ and $O(c_0\beta^{-1/2})$ respectively, with the latter multiplied by density at most $C\sqrt\beta$. All displayed orders survive. This obstruction alone cannot distinguish the two theories.

## Why a one-face test can look better

**CHECKED.** In a separate isolated model take five Haar variables, the sixth the inverse product and weight by $\prod_i W(g_i)$, with W a strictly positive continuous central inversion-even function. On SU(2), real class functions are inversion-even by conjugacy. Write π for a single marginal. For such a function f the pair cross moment has numerator
$$((Wf)*(Wf)*W^{*4})(1)=\int ((Wf)*W*W)(x)^2\,dx\ge0.$$
Convolution of central functions commutes by Haar invariance and each factor is invariant under inversion. Integrating out the unused faces gives the same expression for every pair. The denominator is $W^{*6}(1)>0$. Therefore the averaged one-face response has quadratic form $E[(\sum f(g_i))^2]/6\ge\|f\|_{L^2(\pi)}^2$. On this closed class-function space the positive self-adjoint operator is bounded below by I, so its inverse has norm at most one. This says nothing about sup norm or arbitrary prescribed changes of density.

**CHECKED · Abelian control.** The same proof works for even U(1) functions. Odd functions need not pass. For the isolated U(1) Wilson weight take $f(e^{i\theta})=\sin\theta$. With angles of the first five faces in $[-\pi,\pi]$, rescaling by $\sqrt\beta$ gives a limiting density proportional to $\exp[-(\sum x_i^2+(\sum x_i)^2)/2]$ by domination from $1-\cos\theta\ge 2\theta^2/\pi^2$. Thus $E f^2\asymp\beta^{-1}$. When the sum of the first five angles has magnitude below π the six linear terms cancel and the sine sum has cubic remainder. The complement is exponentially small. The normalized sum-square ratio is $O(\beta^{-2})$. Imposing evenness hid this direction.

**ARGUED · Decision.** Do not pursue an inverse bound on unrestricted pairs for the additive tilt above. A narrower route must show why the actual boundary perturbation has small projection on these scores and their translates. Test this first by comparing its inner product with the normalized score to $\sqrt{Q(h)}$ by duality. There is no estimate here for the partition-function defect. The test does not discard multiscale arguments that quotient out the constraint.

**Verification.** Lean 4.33.1 with one worker and a 650 MB Lean limit accepted both declarations. The log reports only propext, Classical.choice and Quot.sound. Earlier attempts in lean-initial.log and lean-order.log failed on a noncommutative product and rewrite order. The final proof uses an explicit ordered telescoping step. No analytic or paper-level Lean replay is claimed.
