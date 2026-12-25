import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1995-02-14 선고 94누13381 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-02-14_94누13381.md` (sha256 `308c35099d904436…`).
문장 대장: `docs/vat26/ledger/94누13381.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C94Nu13381

namespace I1

/-!
## 쟁점 94누13381-1 — hold-out(사후 검증)

법원의 결론: 면세 대상이 아니다
[s13] 원문: "면세대상에 해당한다고 한 것은 위와 같은 법리를 오해하여"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "국방부로부터 공급받은 배추, 무우, 고추가루, 마늘, 젓갈류등에 생강, 천일염, 제제염, 설탕, 화학조미료등을 첨가하여 만든 김치를 국방부에 납품하고" -/
  f1 : w.activity = .materialsProcessing

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "그 용역이 이 사건과 같이 별도로 공급되는 때에는" -/
  a1 : w.suppliesMain = false

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ FoodExempt w ∧ ¬ Incidental w := by
  simp [FoodExempt, Incidental, hf.f1, ha.a1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    activity := .materialsProcessing
    suppliesMain := false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C94Nu13381
