import Std

/- Finite weighted alphabets, with arbitrary rational weights.
   These algebraic identities do not require positivity or normalization.
   For probabilities r x y is the conditional density relative to d. -/
namespace Redraw

abbrev Law (α : Type) := List (α × Rat)
def av {α : Type} (p : Law α) (f : α → Rat) : Rat :=
  match p with
  | [] => 0
  | (x,w) :: q => w * f x + av q f

variable {α β : Type}

theorem av_add (p : Law α) (f g : α → Rat) :
    av p (fun x => f x + g x) = av p f + av p g := by
  induction p with
  | nil => simp [av, Rat.zero_add]
  | cons a p ih =>
    rcases a with ⟨x,w⟩
    simp only [av, ih]
    grind

theorem av_scale (p : Law α) (c : Rat) (f : α → Rat) :
    av p (fun x => c * f x) = c * av p f := by
  induction p with
  | nil => simp [av]
  | cons a p ih =>
    rcases a with ⟨x,w⟩
    simp only [av, ih]
    grind

theorem av_zero (p : Law α) : av p (fun _ => 0) = 0 := by
  induction p with
  | nil => rfl
  | cons a p ih => rcases a with ⟨x,w⟩; simp [av, ih, Rat.add_zero]

theorem av_swap (p : Law α) (q : Law β) (f : α → β → Rat) :
    av p (fun x => av q (fun y => f x y)) = av q (fun y => av p (fun x => f x y)) := by
  induction p with
  | nil => simp [av, av_zero]
  | cons a p ih =>
    rcases a with ⟨x,w⟩
    simp only [av, av_add, av_scale, ih]

theorem sq (x : Rat) : x^2 = x*x := by grind

theorem prod_av (p : Law α) (f : α → Rat) :
    (av p f)^2 = av p (fun x => av p (fun z => f x * f z)) := by
  simp only [av_scale, sq]
  conv => rhs; arg 2; ext x; rw [Rat.mul_comm]
  rw [av_scale]

theorem pair (p : Law α) (q : Law β) (f : α → β → Rat) :
    av q (fun y => (av p (fun x => f x y))^2) =
    av p (fun x => av p (fun z => av q (fun y => f x y * f z y))) := by
  simp only [prod_av]
  rw [av_swap q p]
  exact congrArg (av p) (funext fun x => av_swap q p (fun y z => f x y * f z y))

def batch (p : Law α) : Nat → Law (List α)
  | 0 => [([],1)]
  | n+1 => p.flatMap fun a =>
      (batch p n).map (fun b => (a.1 :: b.1, a.2 * b.2))

theorem av_join (p q : Law α) (f : α → Rat) :
    av (p ++ q) f = av p f + av q f := by
  induction p with
  | nil => simp [av, Rat.zero_add]
  | cons a p ih => rcases a with ⟨x,w⟩; simp [av, ih, Rat.add_assoc]

theorem av_map (x : α) (w : Rat) (l : Law (List α)) (f : List α → Rat) :
    av (l.map fun b => (x :: b.1, w * b.2)) f =
    w * av l (fun xs => f (x::xs)) := by
  induction l with
  | nil => simp [av]
  | cons a l ih =>
    rcases a with ⟨xs,v⟩
    simp only [List.map_cons, av, ih]
    grind

theorem av_prepend (p : Law α) (l : Law (List α)) (f : List α → Rat) :
    av (p.flatMap fun a => l.map (fun b => (a.1 :: b.1, a.2 * b.2))) f =
    av p (fun x => av l (fun xs => f (x::xs))) := by
  induction p with
  | nil => rfl
  | cons a p ih =>
    rcases a with ⟨x,w⟩
    simp only [List.flatMap_cons, av_join, av_map, ih, av]

def weight (f : α → Rat) : List α → Rat
  | [] => 1
  | x::xs => f x * weight f xs

theorem iid (p : Law α) (n : Nat) (f : α → Rat) :
    av (batch p n) (weight f) = (av p f)^n := by
  induction n with
  | zero => simp [batch, weight, av, Rat.add_zero]
  | succ n ih =>
    rw [batch, av_prepend]
    simp only [weight, av_scale, ih]
    conv => lhs; arg 2; ext x; rw [Rat.mul_comm]
    rw [av_scale, Rat.pow_succ]

theorem multiply (f g : α → Rat) (v : List α) :
    weight f v * weight g v = weight (fun y => f y * g y) v := by
  induction v with
  | nil => simp [weight]
  | cons y v ih => simp only [weight]; grind

def likelihood (u : Law α) (r : α → β → Rat) (v : List β) :=
  av u (fun x => weight (r x) v)

theorem redraw (u : Law α) (d : Law β) (r : α → β → Rat) (m : Nat) :
    av (batch d m) (fun v => (likelihood u r v)^2) =
    av u (fun x => av u (fun z => (av d (fun y => r x y * r z y))^m)) := by
  unfold likelihood
  rw [pair u (batch d m) (fun x v => weight (r x) v)]
  simp only [multiply, iid]

theorem sheets (u : Law α) (d : Law β) (r : α → β → Rat) (m N : Nat) :
    av (batch (batch d m) N) (fun a => (weight (likelihood u r) a)^2) =
    (av u (fun x => av u (fun z => (av d (fun y => r x y * r z y))^m)))^N := by
  have hw (a : List (List β)) : (weight (likelihood u r) a)^2 =
      weight (fun v => (likelihood u r v)^2) a := by
    simp only [sq, multiply]
  simp only [hw, iid, redraw]

#print axioms sheets
end Redraw
