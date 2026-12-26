---
name: A preserved moment inequality for four-state Bayes products
does: Strengthen second-moment subadditivity to a strict cubic saving by propagating a signed auxiliary polynomial in expectation.
use_when: At a critical branching threshold the linear term is exactly one and the mixed quadratic loss cancels.
kind: decay-and-gaps
field: Information theory on trees
status: proved
checked: CHECKED by Codex for the law-level implication and an off-cone counterexample with Lean. Polynomial subdivision claims not replayed.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Reconstruction-Threshold-for-the-Ferromagnetic-Four-State-Potts-Model-October-5-2026/four-state-potts.pdf §§2–4, especially Propositions 3.1–3.2, sign checks in §§5–6 | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Capacity-Criterion-for-Four-State-Potts-Reconstruction-on-Trees-October-5-2026/four-state-capacity.pdf §2 companion input and §4 signed moment calculation
found: 2026-12-22
---

## Statement

PROVED in the threshold paper, CITED by the capacity paper. For a uniform hidden label in $[4]$ let $p$ be its posterior under the marginal observation law $\mu$ (we use $\mu$ for the induced law of $p$). Assume invariance under all coordinate permutations. Set
$$x=(p_1+p_2-p_3-p_4,\ p_1-p_2+p_3-p_4,\ p_1-p_2-p_3+p_4),\quad A=|x|^2,\ B=x_1x_2x_3,\ C=\sum_{i<j}x_i^2x_j^2,$$
$$1000H=1000B-100A^2-150C+300AB-20A^3+70AC-510B^2.$$
The class $\mathbb E_\mu H\ge0$ contains perfect and null observations. It is closed under observed mixtures with label independent of the input, attenuation $p\mapsto u+t(p-u)$ for uniform $u$ and $0\le t\le1$, and joining observations conditionally independent given the same input. For this last operation write $\mu\star\nu$. If both laws are in the class and $m_\mu=E_\mu A$, then
$$m_{\mu\star\nu}\le m_\mu+m_\nu-\frac{E_\mu[A^2]m_\nu+m_\mu E_\nu[A^2]}{1000}.$$

## Why it works

Take independent marginal draws, $z=4p\cdot q$, $P_i=4p_i q_i/z$. The correct expectation is $E[z f(P)]$, with zero summand at $z=0$. Average over the 24 relative permutations of $q$, denoted by brackets. The paper certifies nonnegative
$$1000F=4000A-3000B+700A^2-4000C-800AB,\quad
1000G=1000-1610A-3100B+773A^2+4000C-3980AB,$$
$H(tx)\ge t^3 H(x)$ and the two inequalities
$$[zH(P)]\ge H(p)G(q)+G(p)H(q),$$
$$[zA(P)]\le A(p)+A(q)-H(p)F(q)-F(p)H(q)-A(p)A(q)(A(p)+A(q))/1000.$$
CHECKED. Independence **before** weighting factors each correction. Equal input means $b$ save at least $b^3/500$ by Jensen. With independent identically distributed child experiments, edge parameter $t$, observed independent offspring count $D$ of finite mean $d$, this gives $m'\le dt^2m-\Pr(D\ge2)(t^2m)^3/500$ by combining two children first.

## Limits

CHECKED counterexample. Randomly ask one of the three balanced binary questions on four labels, with response reliability $t$ (correct probability $(1+t)/2$). Its six signed axes have equal marginal mass and $s=t^2=A$. Here $H=-s^2/10-s^3/50$. At fixed first axis and sign the six relative weighted contributions $zA(P)$ are $4s/(1+s),0$ and four times $2s+s^2$. The merged mean exceeds $2s$ by $2s^3/[3(1+s)]$ for every $0<t\le1$. For $t=1/2$ the exact mean is $61/120$. Lean checked the 36-pair arithmetic at this bias and the cleared polynomial identity in [Parity.lean](../work/openai/b17/Parity.lean). The reduction to axes and the continuous sign certificates are outside that check. Critical cubic drift alone gives no exponential rate.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Open for a measured separator, failed for symmetry alone. Encode two binary center labels and measure how two adjoining slabs predict them. Check prior, permutation symmetry, $EH$ and conditional independence **before** fitting a recursion. An observation of a single random parity fails at arbitrarily weak signal. Even successful contraction must cover neutral states and distinguish the abelian control.
- Four-community detection (2026-12-22) · ARGUED · Test whether graph side-information preserves the cone. A tree threshold by itself supplies no graph reduction.
