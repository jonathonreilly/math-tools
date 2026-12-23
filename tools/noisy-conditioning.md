---
name: Energy cost of conditioning a noisy observation
does: An event of probability p gives a normalized localized trial state with dimension-free polylogarithmic kinetic cost.
use_when: Conditioning breaks symmetry or a hard cutoff makes the trial state leave the form domain.
kind: concentration
field: Many-body spectral theory
status: proved
checked: Codex checked the form identity and derived the fourth-power variant by expanding even moments by hand.
source: https://github.com/openai/math/blob/main/preprints/Uniform-excess-charge-for-Coulomb-molecules-and-the-outer-radius-of-neutral-atoms-September-24-2026/build/sections/05-observations.tex Lemma 5.2 via https://arxiv.org/html/2610.17090v1 §9.2.2
found: 2026-12-22
---

## Statement

**PROVED** in the Coulomb setting. Let $\Psi$ be a normalized antisymmetric $n$-electron eigenfunction, including spin, of the usual fixed-nuclei Coulomb Hamiltonian $H=-\frac12\Delta+V$ with eigenvalue $e$ and quadratic form $Q$. Use the law $|\Psi|^2$ summed over spins. At each of finitely many scales $h\ge j$ observe every spatial coordinate of every electron plus independent noise $\ell_h U$, independent also of the configuration, with density for $U$ proportional to
$\exp[-1/(1-u^2)]{\bf1}_{|u|<1}$. Forget electron labels within each scale. Suppose $\sum_{h\ge j}\ell_h^{-2}\le C_0\ell_j^{-2}$. For any Borel event $D$ of these observations with probability $p>0$, set $a(x)=\Pr(D\mid x)$. Then
\[
 \Phi=\sqrt{a/p}\,\Psi,\qquad \|\Phi\|=1,\qquad
 Q(\Phi)\le e+C(C_0)\ell_j^{-2}\log^5(\mathrm e/p).
\]
It is an antisymmetric form-domain vector with the conditional configuration law. The constant is independent of $n$ and the number of scales.

**CHECKED** refinement of this estimate by hand. For this density the same statement holds with exponent **4**. This improvement is a separate calculation here.

## Why it works

Differentiate the product density under translation in a unit direction $v$. The directional score is $\sum c_i S_i$ with $c_i$ the corresponding component of $v$ divided by the width and $\sum c_i^2\le C_0\ell_j^{-2}$. The independent symmetric scores have law $S=2U/(1-U^2)^2$. The vanishing endpoint density permits differentiation in $L^1$. Since $\Pr(|S|>t)\le C\exp(-\sqrt{t/2})$, integration gives $\mathbb E S^{2r}\le C^{2r}((2r)!)^2$ for $r\ge1$, using $\binom{4r}{2r}\le 2^{4r}$.

The source uses random signs at a loss of $\sqrt q$ in $L^q$. Instead expand the $2k$-th moment. Odd terms vanish. The even terms give at most
\[
 C^{2k}(2k)!\sum_{\sum r_i=k}\prod_i(2r_i)!\,c_i^{2r_i}
 \le C^{2k}((2k)!)^2\Big(\sum_i c_i^2\Big)^k .
\]
Here $\prod(2r_i)!\le (2k)!$ and the multinomial coefficients in the last power are at least one. Thus the score norm costs $Cq^2\|c\|_2$ by rounding up to an even integer. Hölder with $q=\max(2,\log(\mathrm e/a))$ bounds $|\nabla a|$ by $C\ell_j^{-1}a\log^2(\mathrm e/a)$.

Testing the eigen-equation against $h^2\Psi$ gives $Q(h\Psi)=e\|h\Psi\|^2+\frac12\int|\nabla h|^2|\Psi|^2$ for real bounded Lipschitz $h$. Apply first with $h=\sqrt{(a+\varepsilon)/p}$ and let $\varepsilon$ decrease to zero using closedness and the gradient bound. Finally $\Pr(a<\exp(-s)\mid D)\le\exp(-s)/p$. Integrating this tail above $\log(1/p)$ gives the fourth power. Permutation invariance keeps the correct statistics.

## Limits

**CHECKED.** The proof needs independent scalar noise and a local kinetic form with the displayed product rule. A hard indicator may have infinite cost. Replacing the coordinates by a smooth observation map costs its squared operator Lipschitz constant. This is an upper bound for trial energy. It supplies no lower spectral bound on its own. The rest of the molecular proof was not audited.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED, open.** Condition on noisy gauge-invariant coarse observations to localize a proposed slow state before comparing bridge variances. First bound the horizontal differential in the physical Dirichlet metric uniformly in the mesh. A power divergence, or loss of the local product rule for the transfer logarithm, kills this version.
- Ionization bounds (2026-12-22) — **ARGUED, untested.** Look for a scale sum whose only loss is the cost of repeatedly conditioning rare events. A larger loss already present before localization removes the gain.
