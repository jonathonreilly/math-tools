import Std

namespace Projection

-- Projection on one retained cell. Integers stand for values on a
-- common cleared scale. A control changes r but preserves the cell mean m.
def total {α : Type} : List α → (α → Int) → Int
  | [], _ => 0
  | i::l, f => f i + total l f

theorem residual {α : Type} (l : List α) (w r : α → Int) (m a : Int) :
    total l (fun i => w i * (r i - a)^2) =
    total l (fun i => w i * (r i - m)^2) + (m - a)^2 * total l w +
        2 * (m - a) * total l (fun i => w i * (r i - m)) := by
  induction l with
  | nil => simp [total]
  | cons i l ih =>
    simp only [total]
    rw [ih]
    grind

theorem cell {α : Type} (l : List α) (w r : α → Int) (m a : Int)
    (h : total l (fun i => w i * (r i - m)) = 0) :
    total l (fun i => w i * (r i - a)^2) =
    total l (fun i => w i * (r i - m)^2) + (m - a)^2 * total l w := by
  rw [residual l w r m a, h]
  simp

-- A binary hidden fibre. H is the density times the score correction.
-- Per-coordinate zero sums are opposite signed transfers along cube edges.
def Cube : Nat → Type
  | 0 => Unit
  | n+1 => Bool × Cube n

def mass : (n : Nat) → (Cube n → Int) → Int
  | 0, f => f ()
  | n+1, f => mass n (fun x => f (false,x) + f (true,x))

def transfers : (n : Nat) → (Cube n → Int) → Prop
  | 0, f => f () = 0
  | n+1, f => ∃ a b h : Cube n → Int,
      transfers n a ∧ transfers n b ∧
      (∀ x, f (false,x) = a x - h x) ∧ (∀ x, f (true,x) = b x + h x)

theorem addMass (n : Nat) (a b : Cube n → Int) :
    mass n (fun x => a x + b x) = mass n a + mass n b := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [mass]
    rw [← ih]
    congr 1
    funext x
    omega

theorem zeroMass (n : Nat) : mass n (fun _ => 0) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simpa [mass] using ih

theorem allTransfers (n : Nat) (f : Cube n → Int) :
    transfers n f ↔ mass n f = 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [transfers, mass]
    constructor
    · rintro ⟨a,b,h,ha,hb,hl,hr⟩
      have e : (fun x : Cube n => f (false,x) + f (true,x)) = (fun x => a x + b x) := by
        funext x
        rw [hl,hr]
        omega
      rw [e, addMass, (ih a).mp ha, (ih b).mp hb]
      rfl
    · intro h
      refine ⟨_, fun _ => 0, fun x => f (true,x), (ih _).mpr h, (ih _).mpr (zeroMass n), ?_, ?_⟩
      · intro x
        simp
      · intro x
        simp

-- For the binary chain, 2 times each transition probability is (1+rho*x*y).
-- The algebra below is homogeneous after rescaling the denominators.
theorem propagate (d a b y : Int) :
    (d+a)*(d+b*y) + (d-a)*(d-b*y) = 2*(d^2+a*b*y) := by grind

-- With equally weighted rows (+ and -), the crossed squared affinity
-- is (d+a)(d-a)/d². The mean squared affinity is one minus a²/(2d²).
theorem binaryLoss (d a : Int) :
    2*d^2 - (d^2 + (d+a)*(d-a)) = a^2 := by grind

theorem perAxis (w c : Nat) (h : 1501 * c ≤ 4 * w) :
    1500 * c ≤ 4*w - c := by omega

theorem combine (a b c d u : Nat)
    (ha : 1500*a ≤ u) (hb : 1500*b ≤ u) (hc : 1500*c ≤ u) (hd : 1500*d ≤ u) :
    100*(8*a+4*b+2*c+d) ≤ u := by omega

#print axioms residual
#print axioms cell
#print axioms addMass
#print axioms zeroMass
#print axioms allTransfers
#print axioms propagate
#print axioms binaryLoss
#print axioms perAxis
#print axioms combine
end Projection
