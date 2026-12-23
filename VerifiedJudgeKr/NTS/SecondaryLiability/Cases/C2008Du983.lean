import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 2008-09-11 선고 2008두983 (제2차납세의무자지정및관세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-09-11_2008두983.md` (sha256 `1865a80f41898e15…`).
문장 대장: `docs/nts39/ledger/2008두983.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C2008Du983

namespace I1

/-!
## 쟁점 2008두983-1 — 보정용

법원의 결론: 제2차 납세의무를 진다
[s36] 원문: "법 제39조 제2항 소정의 과점주주에 해당한다고 판단하였는바, 위 법리와 관계 법령 및 기록에 비추어 살펴보면, 위와 같은 원심의 판단은 옳고"

이 판결이 스스로 세운 법리로 증명함: exercise_status, register_proof
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 국세기본법(2006. 4. 28. 법률 제7930호로 개정되기 전의 것) 제39조 제1항 제2호," -/
  f1 : w.lawBefore = some 7930
  /-- [s32] 원문: "소외 4 주식회사의 주주이자" -/
  f2 : w.role = .shareholder
  /-- [s33] 원문: "그들의 보유주식(100분의 68)이 발행주식총수의 100분의 51 이상에 해당하므로" -/
  f3 : ∃ s a b : Nat, s + a + b = 6800 ∧ [({ rel := .self, bp := s } : Holder), { rel := .paternalBlood 3, bp := a }, { rel := .blood 1, bp := b }].Sublist w.holders
  /-- [s37] 원문: "자신의 주식보유비율(17/100)" -/
  f4 : ∀ h, h ∈ w.holders → h.rel = .self → h.bp = 1700

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s77] 원문: "자신들의 소유주식에 관한 권리를 실질적으로 행사하였거나 행사할 지위에 있었다고 봄이 상당하고" -/
  a1 : w.exercises
  /-- [s29] 원문: "소외 1에 의하여 주주명의를 도용당하였거나 명의상 주주에 불과하다는 원고의 주장을 배척하고" -/
  a2 : ∀ h, h ∈ w.holders → h.rel = .self → ¬ w.nominal h

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Obligor39 w := by
  obtain ⟨s, a, b, hsum, hsub⟩ := hf.f3
  have hY : Y1999 w := by simp [Y1999, hf.f1]
  have hO : OldRel w := Or.inr (Or.inr hY)
  refine .exercise1999 hY ⟨Or.inl hf.f2, ?_⟩ ha.a1
  refine ⟨_, hsub, ⟨_, List.mem_cons_self _ _, rfl⟩, ?_, ?_⟩
  · intro x hx
    simp at hx
    rcases hx with rfl | rfl | rfl
    · exact ⟨Or.inl rfl, Or.inl trivial⟩
    · exact ⟨Or.inl rfl, Or.inl (Or.inl ⟨hO, by decide⟩)⟩
    · exact ⟨Or.inl rfl, Or.inl (Or.inl ⟨hO, by decide⟩)⟩
  · refine Or.inl ⟨by simp [Thr51, hf.f1], ?_⟩
    simp only [bpSum]
    omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7930
    role := .shareholder
    holders := [{ rel := .self, bp := 1700 }, { rel := .paternalBlood 3, bp := 2600 }, { rel := .blood 1, bp := 2500 }]
    exercises := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ⟨1700, 2600, 2500, by decide, List.Sublist.refl _⟩, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2008두983-2 — 보정용

법원의 결론: 제2차 납세의무를 진다
[s81] 원문: "법 제39조 제1항 제2호 (가)목 소정의 제2차 납세의무를 지는 과점주주에 해당한다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: exercise_status, register_proof
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 국세기본법(2006. 4. 28. 법률 제7930호로 개정되기 전의 것) 제39조 제1항 제2호," -/
  f1 : w.lawBefore = some 7930
  /-- [s32] 원문: "소외 4 주식회사의 주주이자" -/
  f2 : w.role = .shareholder
  /-- [s33] 원문: "그들의 보유주식(100분의 68)이 발행주식총수의 100분의 51 이상에 해당하므로" -/
  f3 : ∃ s a b : Nat, s + a + b = 6800 ∧ [({ rel := .self, bp := s } : Holder), { rel := .paternalBlood 3, bp := a }, { rel := .blood 1, bp := b }].Sublist w.holders
  /-- [s37] 원문: "자신의 주식보유비율(17/100)" -/
  f4 : ∀ h, h ∈ w.holders → h.rel = .self → h.bp = 1700

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s77] 원문: "자신들의 소유주식에 관한 권리를 실질적으로 행사하였거나 행사할 지위에 있었다고 봄이 상당하고" -/
  a1 : w.exercises
  /-- [s29] 원문: "소외 1에 의하여 주주명의를 도용당하였거나 명의상 주주에 불과하다는 원고의 주장을 배척하고" -/
  a2 : ∀ h, h ∈ w.holders → h.rel = .self → ¬ w.nominal h

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Obligor39 w := by
  obtain ⟨s, a, b, hsum, hsub⟩ := hf.f3
  have hY : Y1999 w := by simp [Y1999, hf.f1]
  have hO : OldRel w := Or.inr (Or.inr hY)
  refine .exercise1999 hY ⟨Or.inl hf.f2, ?_⟩ ha.a1
  refine ⟨_, hsub, ⟨_, List.mem_cons_self _ _, rfl⟩, ?_, ?_⟩
  · intro x hx
    simp at hx
    rcases hx with rfl | rfl | rfl
    · exact ⟨Or.inl rfl, Or.inl trivial⟩
    · exact ⟨Or.inl rfl, Or.inl (Or.inl ⟨hO, by decide⟩)⟩
    · exact ⟨Or.inl rfl, Or.inl (Or.inl ⟨hO, by decide⟩)⟩
  · refine Or.inl ⟨by simp [Thr51, hf.f1], ?_⟩
    simp only [bpSum]
    omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7930
    role := .shareholder
    holders := [{ rel := .self, bp := 1700 }, { rel := .paternalBlood 3, bp := 2600 }, { rel := .blood 1, bp := 2500 }]
    exercises := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ⟨1700, 2600, 2500, by decide, List.Sublist.refl _⟩, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.SecondaryLiability.Cases.C2008Du983
