import VerifiedJudgeKr.Crim.Defamation

/-!
# 명예훼손 판례 법리의 일반 정리

보정 규칙 `calibrated`가 모든 사실관계에 대해 판례 법리를 따른다는 theorem.
-/

namespace VJK.Crim.Defamation

theorem and2_false_right (x : Option Bool) : and2 x (some false) = some false := by
  cases x with
  | none => rfl
  | some b => cases b <;> rfl

theorem and2_false_left (x : Option Bool) : and2 (some false) x = some false := by
  cases x with
  | none => rfl
  | some b => cases b <;> rfl

theorem andAll_false_of_mem : ∀ (xs : List (Option Bool)), some false ∈ xs → andAll xs = some false
  | [], h => absurd h (by simp)
  | x :: xs, h => by
    simp only [andAll]
    rcases List.mem_cons.mp h with h | h
    · subst h; exact and2_false_left _
    · rw [andAll_false_of_mem xs h]; exact and2_false_right x

theorem toVerdict_false_of_mem (xs : List (Option Bool)) (h : some false ∈ xs) :
    toVerdict (andAll xs) = .notGuilty := by
  rw [andAll_false_of_mem xs h]; rfl

/-- 의견 표현은 명예훼손죄(제307·309조, 정보통신망법 제70조)가 되지 않는다(2006도5924, 98도2188, 2010도17237). -/
theorem opinion_not_defamation (f : Facts) (hc : f.charge ≠ .insult) (ho : f.isFact = false) :
    calibrated f = .notGuilty := by
  have : (f.charge == .insult) = false := by simpa using hc
  simp only [calibrated, this]
  exact toVerdict_false_of_mem _ (by simp [ho])

/-- 공공의 이익에 관한 사실이면 비방 목적이 부정되어 제309조·정보통신망법 제70조가 성립하지 않는다
(2003도2137, 2005도5068, 2006도7915). -/
theorem public_interest_negates_purpose (f : Facts) (hp : f.charge.needsPurpose = true)
    (hpi : f.publicInterest = some true) : calibrated f = .notGuilty := by
  have hc : (f.charge == .insult) = false := by
    cases h : f.charge <;> simp_all [Charge.needsPurpose]
  simp only [calibrated, hc]
  exact toVerdict_false_of_mem _ (by simp [hp, Cal.purpose, hpi])

/-- 허위사실 명예훼손에서 허위가 증명되지 않거나 중요 부분이 진실이면 무죄다(99도4757, 2004도1632). -/
theorem falsity_needed (f : Facts) (hn : f.charge.needsFalsity = true)
    (ht : f.truth = some .unproven ∨ f.truth = some .mainlyTrue ∨ f.truth = some .truth) :
    calibrated f = .notGuilty := by
  have hc : (f.charge == .insult) = false := by
    cases h : f.charge <;> simp_all [Charge.needsFalsity]
  have hf : and2 (Cal.falsity f.truth) (some f.knewFalsity) = some false := by
    rcases ht with h | h | h <;> simp [h, Cal.falsity, and2]
  simp only [calibrated, hc]
  exact toVerdict_false_of_mem _ (by simp [hn, hf])

/-- 진실이라고 믿을 상당한 이유가 있고 공공의 이익에 관한 것이면 제307조 제1항은 위법성이 조각된다(2006도2074). -/
theorem reasonable_belief (f : Facts) (hc : f.charge = .fact) (hpi : f.publicInterest = some true)
    (hb : f.belief = some .reasonable) : calibrated f = .notGuilty := by
  simp only [calibrated, hc]
  exact toVerdict_false_of_mem _ (by simp [Cal.art310, hc, hpi, hb])

/-- 모욕죄에는 제310조가 적용되지 않는다(2003도4934): 공익성·진실성은 결론에 영향이 없다. -/
theorem insult_ignores_310 (f : Facts) (hc : f.charge = .insult) (pi : Option Bool) (b : Option Belief) :
    calibrated { f with publicInterest := pi, belief := b } = calibrated f := by
  simp [calibrated, hc]

/-- 전파가능성이 인정되면 특정 소수에게 한 말도 공연성이 있다(2004도340, 2008도6515). -/
theorem spread_is_public : Cal.publicity (.few (some true)) = some true := rfl

end VJK.Crim.Defamation
