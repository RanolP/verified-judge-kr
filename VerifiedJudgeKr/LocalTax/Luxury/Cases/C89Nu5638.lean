import VerifiedJudgeKr.LocalTax.Luxury.Rules

/-!
# 대법원 1990-07-13 선고 89누5638 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-07-13_89누5638.md` (sha256 `5731fc1aee9b0634…`).
문장 대장: `docs/lux13/ledger/89누5638.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Luxury.Cases.C89Nu5638

namespace I1

/-!
## 쟁점 89누5638-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s21] 원문: "원심의 위와 같은 판단은 정당하고 소론과 같은 법리오해의 위법이 없다"

이 판결이 스스로 세운 법리로 증명함: golf_deemed
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "동 시행령(1989.8.24. 대통령령 제12783호로 개정되기 전의 것) 제73조 제8항" -/
  f1 : w.decreeBefore = some 12783
  /-- [s19] 원문: "골프장용 토지의 취득을 위한 비용으로 보고 이에 대한 중과세율 적용은 정당하다" -/
  f2 : w.tax = .acquisition
  /-- [s19] 원문: "골프장용 토지의 취득을 위한 비용으로 보고 이에 대한 중과세율 적용은 정당하다" -/
  f3 : w.ground = .golf
  /-- [s19] 원문: "1985.10.26. 이 사건 골프장공사를 준공한 사실을 인정하고" -/
  f4 : w.date = some 19851026
  /-- [s19] 원문: "원고가 1982.2.24. 이 사건 토지를 취득하여 골프장조성비와 잔디파종 및 식재비용 등을 들여 1985.10.26. 이 사건 골프장공사를 준공한 사실을 인정하고" -/
  f5 : w.inGolfCourse = true
  /-- [s18] 원문: "원래 지목이 전, 답, 임야 등이었던 이 사건 골프장용 토지" -/
  f6 : w.object = .land
  /-- [s19] 원문: "골프장조성비와 잔디파종 및 식재비용 등을 들여 1985.10.26. 이 사건 골프장공사를 준공한 사실" -/
  f7 : CourseCost.construction ∈ w.costsBeforeCompletion ∧ CourseCost.turf ∈ w.costsBeforeCompletion

theorem holding (w : World) (hf : Findings w) : (Heavy w ∧ ∀ c ∈ [CourseCost.construction, .turf], CostHeavy w c) := by
  have hg : Golf w := .acqOpen hf.f2 ⟨by simp [DecreeV, inForce, hf.f1], hf.f5, by simp [hf.f6]⟩
  refine ⟨by simpa only [Heavy, hf.f3] using hg, ?_⟩
  intro c hc
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hc
  rcases hc with rfl | rfl
  · exact ⟨hg, hf.f2, hf.f6, hf.f7.1⟩
  · exact ⟨hg, hf.f2, hf.f6, hf.f7.2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 12783
    ground := .golf
    date := some 19851026
    inGolfCourse := true
    object := .land
    costsBeforeCompletion := [.construction, .turf] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Luxury.Cases.C89Nu5638
