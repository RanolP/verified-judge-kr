import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 1990-07-10 선고 90누2109 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-07-10_90누2109.md` (sha256 `3a6186f37d4373da…`).
문장 대장: `docs/pit98/ledger/90누2109.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C90Nu2109

namespace I1

/-!
## 쟁점 90누2109-1 — hold-out(사후 검증)

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 어긋난다(시기 판단에서 처분이 위법하다)
[s9] 원문: "원심이 위와 같이 등기원인일을 기준으로 하여 취득 및 양도시기를 확정하였음은 적법하고, 이는 위 재산제세조사사무처리규정 제72조 제3항 제5호가 정하는 부동산을 취득하여 1년내에 양도한 때'에 해당하지 아니함이 분명하므로 같은 취지의 원심판단은 옳고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [s9] 원문: "같은법시행령(1988.12.31. 대통령령 제12564호로 개정되기 전의 것) 제53조 제1항 제1호" -/
  f2 : w.decreeBefore = some 12564
  /-- [s8] 원문: "임야의 2분의1 지분을 1986.12.10.(2.10.은 12.10.의 착오기재로 보임) 소외 1로부터 취득하여" -/
  f3 : w.regCause = some 19861210
  /-- [s9] 원문: "원심이 위와 같이 등기원인일을 기준으로 하여 취득 및 양도시기를 확정하였음은 적법하고" -/
  f4 : w.acquisition = true
  /-- [s8] 원문: "1987.12.21. 소외 2 등에게 양도한 사실" -/
  f5 : w.transferDate = some 19871221
  /-- [s9] 원문: "등기원인일로부터 등기접수일까지의 기간이 1월을 초과하지 아니하므로" -/
  f6 : w.regGapOverMonth = some false
  /-- [s8] 원문: "피고가 위 거래를 위 규정에 해당하는 투기거래로 보고" -/
  f7 : w.premiseWithinYear = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "실지로 각 대금을 청산한 날이 언제인지는 분명하지 아니하다고 할 것이고" -/
  a1 : w.payUnclear

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : WithinYearWrong w := by
  exact ⟨hf.f7, .regCause, 19861210, .regCause 19861210 (newAct_of_date (by simp [hf.f1]) (by simp [decreeAllows, hf.f2]) (by decide)) (Or.inl (by simp [decreeLacks, hf.f2])) (Or.inl ha.a1) hf.f3 (Or.inl hf.f6), Or.inl ⟨hf.f4, 19871221, hf.f5, by decide⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 12564
    regCause := some 19861210
    acquisition := true
    transferDate := some 19871221
    regGapOverMonth := some false
    premiseWithinYear := true
    payUnclear := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 90누2109-2 — hold-out(사후 검증)

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 어긋난다(시기 판단에서 처분이 위법하다)
[s9] 원문: "원심이 위와 같이 등기원인일을 기준으로 하여 취득 및 양도시기를 확정하였음은 적법하고, 이는 위 재산제세조사사무처리규정 제72조 제3항 제5호가 정하는 부동산을 취득하여 1년내에 양도한 때'에 해당하지 아니함이 분명하므로 같은 취지의 원심판단은 옳고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [s9] 원문: "같은법시행령(1988.12.31. 대통령령 제12564호로 개정되기 전의 것) 제53조 제1항 제1호" -/
  f2 : w.decreeBefore = some 12564
  /-- [s8] 원문: "1987.12.21. 소외 2 등에게 양도한 사실" -/
  f3 : w.regCause = some 19871221
  /-- [s9] 원문: "원심이 위와 같이 등기원인일을 기준으로 하여 취득 및 양도시기를 확정하였음은 적법하고" -/
  f4 : w.acquisition = false
  /-- [s9] 원문: "등기원인일로부터 등기접수일까지의 기간이 1월을 초과하지 아니하므로" -/
  f5 : w.regGapOverMonth = some false
  /-- [s8] 원문: "피고가 위 거래를 위 규정에 해당하는 투기거래로 보고" -/
  f6 : w.premiseWithinYear = true
  /-- [s8] 원문: "1986.12.10.(2.10.은 12.10.의 착오기재로 보임) 소외 1로부터 취득하여" -/
  f7 : w.acqDate = some 19861210

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "실지로 각 대금을 청산한 날이 언제인지는 분명하지 아니하다고 할 것이고" -/
  a1 : w.payUnclear

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : WithinYearWrong w := by
  exact ⟨hf.f6, .regCause, 19871221, .regCause 19871221 (newAct_of_date (by simp [hf.f1]) (by simp [decreeAllows, hf.f2]) (by decide)) (Or.inl (by simp [decreeLacks, hf.f2])) (Or.inl ha.a1) hf.f3 (Or.inl hf.f5), Or.inr ⟨hf.f4, 19861210, hf.f7, by decide⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 12564
    regCause := some 19871221
    regGapOverMonth := some false
    premiseWithinYear := true
    acqDate := some 19861210
    payUnclear := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.TransferDate.Cases.C90Nu2109
