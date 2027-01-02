import Std
namespace MaskedDepth

/- The external variable profiles may contain duplicates. A step in a choice
   discards the other branch. A step in a parallel retains its sibling. -/
inductive Expr where
  | stop
  | var (i : Nat)
  | pref (p : Expr)
  | alt (p q : Expr)
  | par (p q : Expr)

abbrev Profile := Nat × List Nat
abbrev Env := Nat → Profile
open Expr

def depth (s : Env) : Expr → Nat
  | stop => 0
  | var i => (s i).1
  | pref p => depth s p + 1
  | alt p q => max (depth s p) (depth s q)
  | par p q => depth s p + depth s q

def next (s : Env) : Expr → List Nat
  | stop => []
  | var i => (s i).2
  | pref p => [depth s p]
  | alt p q => next s p ++ next s q
  | par p q => (next s p).map (· + depth s q) ++ (next s q).map (depth s p + ·)

def leaves : Expr → Nat
  | stop => 0
  | var _ | pref _ => 1
  | alt p q | par p q => leaves p + leaves q

def small (s : Env) : Expr → Prop
  | stop | pref _ => True
  | var i => ∃ n, ∀ x ∈ (s i).2, x = n
  | alt p q | par p q => small s p ∧ small s q

def cover (s : Env) : Expr → List Nat
  | stop => []
  | var i => [(s i).2.headD 0]
  | pref p => [depth s p]
  | alt p q => cover s p ++ cover s q
  | par p q => (cover s p).map (· + depth s q) ++ (cover s q).map (depth s p + ·)

theorem cost (s : Env) (e : Expr) : (cover s e).length = leaves e := by
  induction e <;> simp_all [cover, leaves]

theorem complete {s r : Env} (mask : ∀ i, r i = s i ∨ r i = (0, []))
    (e : Expr) (hs : small s e) : ∀ d ∈ next r e, d ∈ cover r e := by
  induction e with
  | stop => simp [next]
  | pref => simp [next, cover]
  | var i =>
    simp only [next, cover]
    rcases mask i with h | h
    · rw [h]
      obtain ⟨n, hn⟩ := hs
      intro d hd
      have hm := hn d hd
      cases he : (s i).2 with
      | nil => simp [he] at hd
      | cons x xs =>
        have hx := hn x (by simp [he])
        simp [hm, hx]
    · simp [h]
  | alt p q ih jh =>
    simp only [next, cover, List.mem_append]
    intro d hd
    exact Or.imp (ih hs.1 d) (jh hs.2 d) hd
  | par p q ih jh =>
    simp only [next, cover, List.mem_append, List.mem_map]
    intro d hd
    rcases hd with ⟨x, hx, he⟩ | ⟨x, hx, he⟩
    · exact Or.inl ⟨x, ih hs.1 x hx, he⟩
    · exact Or.inr ⟨x, jh hs.2 x hx, he⟩

def exampleTerm := par (alt (pref (var 0)) (pref (pref stop))) (pref stop)
theorem exampleDepths :
    next (fun _ => (1,[0])) exampleTerm = [2,2,2] ∧
    next (fun _ => (0,[])) exampleTerm = [1,2,2] := by decide

#print axioms cost
#print axioms complete
#print axioms exampleDepths
end MaskedDepth
