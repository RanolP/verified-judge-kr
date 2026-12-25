import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1995-10-13 선고 95누9877 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-10-13_95누9877.md` (sha256 `09e410f4c4c88dae…`).
문장 대장: `docs/vat26/ledger/95누9877.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C95Nu9877

namespace I1

/-!
## 쟁점 95누9877-1 — hold-out(사후 검증)

법원의 결론: 면세 대상이다
[s8] 원문: "원심의 위와 같은 판단은 정당하여 수긍할 수 있고"

**미증명** (no_facts): 빠진 사실: 원고가 과세 재화·용역을 함께 공급하는 겸영 사업자인지. 규칙은 '과세사업에 부수되지 아니함'을 겸영하지 않는 것으로만 담는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고가 1989.5.1.부터 남광엔지니어링이란 상호로" -/
  f1 : w.supplierForm = some .individual
  /-- [s8] 원문: "중소기계제작업체로부터 직접 의뢰를 받아 그 책임하에" -/
  f2 : w.orderedDirectly = true
  /-- [s8] 원문: "기계설계용역을 제공한" -/
  f3 : w.activity = .engineeringDesign
  /-- [s8] 원문: "원고가 1989.5.1.부터 남광엔지니어링이란 상호로" -/
  f4 : ∃ d, w.serviceStartDate = some d ∧ d < 19990101

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.suppliesMain = false → Exempt w := by
  intro h
  have hs : ∃ d, StartDate w = some d ∧ d < 19990101 := by
    obtain ⟨d, hd, hl⟩ := hf.f4
    exact ⟨d, by simp [StartDate, hd], hl⟩
  have ht : IndividualTechService w := ⟨hf.f1, hf.f2, h, Or.inl hf.f3, hs⟩
  simp [Exempt, MainExempt, ht]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplierForm := some .individual
    orderedDirectly := true
    activity := .engineeringDesign
    serviceStartDate := some 19890501 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C95Nu9877
