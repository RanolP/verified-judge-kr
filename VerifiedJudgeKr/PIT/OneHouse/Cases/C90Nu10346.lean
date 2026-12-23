import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1992-12-08 선고 90누10346 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-12-08_90누10346.md` (sha256 `842f89a00bea3bbc…`).
문장 대장: `docs/pit_onehouse/ledger/90누10346.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C90Nu10346

namespace I1

/-!
## 쟁점 90누10346-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 1세대1주택으로 비과세한다
[s8] 원문: "원심의 위 인정과 판단은이를 수긍할 수 있고"

**미증명** (no_facts): 양도 당시 원고 세대에 다른 주택이 없다는 사실을 말하는 구절이 대법원 판결문에 없다(원심 90구6905의 "국내에 위 무허가 건물만을 소유하면서"는 대법원 판결문에 옮겨져 있지 않고, 이 대장에는 원심 문장이 붙어 있지 않다). "1세대 1주택인 위 무허가건물"이라는 구절은 결론 문장 안의 평가여서 Single w의 전제로 받지 않았다. 양도 자산(조합원 분양권)과 보유기간 요건은 사실에서 증명된다(부분 증명).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s8] 원문: "1988.2.22. 재개발조합으로부터 판시 아파트 1채를 분양받은 후 같은 해 9.13. 분양처분고시 이전인 같은 해 5.2. 위 아파트분양권을 소외인에게 양도한 사실" -/
  f3 : w.transfer = some 19880502
  /-- [s8] 원문: "이를 위 무허가건물과 함께 재개발조합에 출자하고 그 대가로 관리처분계획에 따라 1988.2.22. 재개발조합으로부터 판시 아파트 1채를 분양받은 후 같은 해 9.13. 분양처분고시 이전인 같은 해 5.2. 위 아파트분양권을 소외인에게 양도한 사실" -/
  f4 : w.subject = .memberRight
  /-- [s8] 원문: "원고가 1983.3.29.부터 서울특별시 소유의 판시 대지 위에 무허가건물 주택 1동을 소유하면서" -/
  f5 : w.acquired = some 19830329
  /-- [s8] 원문: "원고가 1983.3.29.부터 서울특별시 소유의 판시 대지 위에 무허가건물 주택 1동을 소유하면서 생계를 같이하는 가족과 함께 거주하여 오던 중 1986.7.30. 위 건물을 포함한 그 부근 일대에 관하여 도시재개발법에 의한 재개발사업시행인가고시가 되자 같은 해 10.30. 가족과 함께 타처로 이사하고" -/
  f6 : w.resMonths = some 43

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : SubjectOk w ∧ PeriodOk w := by
  refine ⟨by simp [SubjectOk, hf.f4], 19880502, ?_, ?_⟩
  · exact Or.inl ⟨hf.f3, Or.inr (by simp [Off, hf.f2, hf.f3])⟩
  · simp [PeriodBy, On, Off, HoldBy, plusYears, hf.f2, hf.f3, hf.f5]
    exact Or.inr ⟨19830329, Or.inl rfl, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transfer := some 19880502
    subject := .memberRight
    acquired := some 19830329
    resMonths := some 43 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C90Nu10346
