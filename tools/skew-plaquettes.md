---
name: Skew transfer tests on two Wilson plaquettes
does: Builds a non-Abelian local current with a coupling-independent variance bound and compares its antipodal correlation with a trace defect.
use_when: A layered interaction has a small positive feature factor and gauge averaging leaves the inserted tensor invariant.
kind: bound
field: Lattice gauge theory and transfer operators
status: claimed
checked: CHECKED by Codex by hand with finite algebra in work/Skew.lean. This Wilson application is a separate derivation.
source: https://hexagonmath.org/2612.07648v1 §3.1, Lemma 3.1, pp. 3–4 inspires the insertion only. Wilson estimates derived here.
found: 2026-12-28
---

## Statement

**CHECKED by hand, derived here.** On a periodic four-dimensional SU(2) Wilson lattice of integer sides at least three, with Haar probability per positive link and plaquette weights \(\exp(\beta(x(U)-1))\), \(x(U)=\tfrac12\operatorname{Re}\operatorname{tr}U,\ \beta\ge1\), choose one axis as time. Identify group elements with unit quaternions. In one time step take two oriented spatial squares sharing a base vertex but no links. Write \(s\) for their eight spatial links in the lower layer and \(t\) for the upper ones transported into the lower frame by the intervening time links. Use the same orientation on corresponding links. Put \(p_s,q_s\in\mathbb R^3\) for the imaginary parts of the based square holonomies, \(c_s=p_s\times q_s\), and likewise upstairs. Define
\[
F(s,t)=\exp\!\left[-\sum_{\ell=1}^{8}(1+s_\ell\cdot t_\ell)\right]
(p_s\cdot c_t-c_s\cdot p_t),
\]
where link dots are in \(\mathbb R^4\). For any deterministic list of patches disjoint **in links within each step**, with arbitrary overlap across steps, and real weights \(a_j\),
\[
 E F_j=0,\qquad E\left(\sum_j a_jF_j\right)^2\le5\sum_j a_j^2 .
\]
The current is gauge invariant and zero on commuting pairs in both layers. On a time circle of length \(2D\) take the same patch \(D\) steps apart. At fixed spatial sizes and coupling, writing \(Z_n\) for the period-\(n\) partition function,
\[
0\le -E_{2D} F_0 F_D\le Z_D^2/Z_{2D}-1.
\]

## Why it works

**CHECKED.** Split each temporal link factor (ignoring the common constant) as \(e^{(\beta-1)s\cdot t} e^{s\cdot t}\). Use the feature maps \(\phi_b(s)=\bigoplus_{k\ge0}\sqrt{b^k/k!}\,s^{\otimes k}\), taking the constant feature for \(b=0\). In the strength-one factor on the patch the coordinate \(p_i\) is represented by a tensor \(b_i\) of degree one on each first-square link and zero on the rest. For each choice of the first three basis quaternions exactly one fourth basis element gives the specified output component up to sign. Inverting links changes only signs. Thus these tensors are mutually orthogonal with squared norm \(4^3=64\). Write \(b'_i\) for the analogous second-square tensors on their own links. The three tensors \(d_i\) for \(c_i\) are the cyclic differences \(b_j\otimes b'_k-b_k\otimes b'_j\), using the first-square factors of \(b_j,b_k\). They are orthogonal of squared norm \(2\cdot64^2\), and are orthogonal to all the \(b_i\) by degree.

On this patch apply
\[
 A=e^{-8}\sum_{i=1}^3(b_i d_i^T-d_i b_i^T).
\]
Its norm is \(512\sqrt2\,e^{-8}<1\) by the three orthogonal planes and \(e>5/2\). Use the identity on all other factors. The ratio of the inserted kernel to the original one is exactly \(F\), because the strength-one crossing product cancels in the denominator. Both triples transform by the same rotation at the base vertex, so \(A\) commutes with the vertex gauge action. This holds on the tensor space by multilinearity on the individual links.

For clarity, let \(B\) integrate the full layer feature against a function times the square root of the spatial weight. Let \(\Pi\) average the vertex gauge action in feature space, and \(C=\Pi B\). Constants per step may be included in \(B\). The ordinary transfer is \(C^* C\), since integrating time links gives precisely this gauge average. One insertion is \(C^* A C\). For disjoint patches at step \(l\) use \(U_l=\prod_{j\text{ at }l}(I+z a_j A_j)\), \(z\) real. Expanding the local ratios and integrating the time links **after** multiplying them gives
\[
\left|E\prod_j(1+za_j F_j)\right|
\le\prod_j(1+z^2a_j^2)^{1/2}.
\]
Indeed \(I+za_j A_j\) has this norm bound by skewness, and Schatten Hölder bounds the absolute trace of \(\prod_l C^*U_l C\) by \(\operatorname{Tr}(C^*C)^n\prod_l\|U_l\|\) for \(n\) steps. These operators are trace class on a finite lattice since \(C\) is Hilbert–Schmidt. The two sides agree at zero. Comparing first and second derivatives there gives zero mean and an upper bound \(\sum a_j^2\) for the cross terms. Add the diagonal bound \(|F|\le2\).

Set \(H=(CC^*)^D\). The opposite insertion has numerator \(\operatorname{Tr}(AHAH)\). In a real eigenbasis of \(H\), its negative is \(\sum_{i\ne j} h_i h_j|A_{ij}|^2\), at most \((\operatorname{Tr}H)^2-\operatorname{Tr}H^2\) since \(\|A\|\le1\). Divide by \(Z_{2D}\).

## Limits

**CHECKED.** A nonzero score is possible, for example \(P_s=i,Q_s=1,P_t=j,Q_t=k\) in quaternion notation. The upper bound is uniform, with no lower bound on the signal. Every contractible test of this form is blind to cross terms between distinct electric center sectors. See [the sector test](../coverage.md#the-sector-test). [Lean source](../work/Skew.lean) and [successful log](../work/lean-skew-2.log) check the alternating score algebra, example, plane norm, scalar norm budget, finite pair sum and four-axis identity. The measure and operator arguments are hand checks.

## Tried on

- **Yang–Mills (2026-12-28), CHECKED for a one-sided test, failed as a complete family.** Large negative antipodal correlations can reject a proposed small defect. A proof of smallness would require upper control covering the missed sectors and multiplicities. As a falsifier, flip the center along a dual spatial torus. Both plaquette vectors stay fixed, so these tests miss every pair of opposite charges. A neutral-sector argument has its own hypotheses. No gap follows.
