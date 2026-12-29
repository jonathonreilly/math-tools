---
name: Spectral exclusion with a shared return budget
does: Turn a total perturbation bound and a cheaper return to the bottom band into a stronger spectral floor.
use_when: The norm adds over output blocks and a selection rule suppresses direct returns.
kind: decay-and-gaps
field: Lattice gauge theory
status: proved
checked: Codex checked the optimization by hand and the two scalar order inequalities in Lean 4.33.1. The vacuum estimates and operator realization were not replayed.
source: https://doi.org/10.5281/zenodo.25643468 §§2.2–2.4, pp. 6–7, Proposition 2.1 and §8.3, p. 20
found: 2026-12-28
---

## Statement

**PROVED** under the following estimates. On the complement modulo constants, let $D$ be diagonal by blocks and let the norm be a sum of block norms. Let $P$ select eigenvalue $E>0$ and $Q$ the remaining blocks, whose labels are at least $3E/2$. Suppose $D,V$ kill constants and all positive eigenvectors of $D+V$ have finite graph norm here, with nonzero nonconstant part. Assume
$$
\|Vf\|\le\epsilon\|Df\|,\qquad \|PVPf\|\le\eta\|DPf\|,\qquad 0\le\eta<\epsilon<1.
$$
No positive eigenvalue lies below $(1-\delta)E$, where $\delta$ is the unique root in $(\eta,\epsilon)$ of
$$
(\delta-\eta)(1+2\delta)=3\epsilon(\epsilon-\eta).
$$
For a nonnegative self-adjoint realization with compact resolvent and simple vacuum this bounds the gap. The norm used to estimate Fourier coefficients need not be the Hilbert norm.

## Why it works

**CHECKED.** Weight $P$ by one, $Q$ by $\alpha=3\epsilon/(1+2\delta)$. The polynomial residual is negative at $\eta$, positive at $\epsilon$ by $(\epsilon-\eta)(1-\epsilon)$, and strictly increasing there. Thus $\alpha=(\delta-\eta)/(\epsilon-\eta)\in(0,1)$. For low input, if the two output costs are $p,q$, charge
$$p+\alpha q=\alpha(p+q)+(1-\alpha)p\le[\eta+\alpha(\epsilon-\eta)]\|DPf\|.$$
For high input charge $\epsilon\|DQf\|$. At a forbidden positive $z$, the weighted left side of $(D-z)f=-Vf$ after dropping the constant row strictly exceeds $\delta\|DPf\|+\alpha(1+2\delta)\|DQf\|/3$, a contradiction. The order inequalities are checked in the batch's work/Budget.lean.

**PROVED / CITED.** In the paper's finite SU(2) Hamiltonian on a periodic spatial cube of side at least eight, the ground-state transform leaves a drift. The coefficient norm sums trace norms. The leading square term toggles four fundamental edge parities. Returning to four would require overlap two, whereas two elementary squares share zero, one or all four edges. This explains the return saving. The size of the remaining drift uses vacuum bounds from earlier work.

## Limits

**CHECKED.** If $\eta=0$, $\delta\sim3\epsilon^2$ as $\epsilon\to0$. As $\epsilon\uparrow1$ with fixed $\eta$, $\delta\to1$. The comparison cannot bridge a loss of perturbative control. An individual spectral floor does not sum multiplicities in a partition function.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28), open for blocked data.** On a fixed physical block first test whether the induced drift has total relative column sum below one and direct return strictly smaller, including generated loops. A single unsuppressed diagonal block defeats this use. The parity rule alone also permits an abelian version. The paper supplies neither Wilson transfer identification through refinement nor a uniform trace tail.
