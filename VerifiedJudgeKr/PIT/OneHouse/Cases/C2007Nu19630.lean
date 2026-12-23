import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 서울고등법원 2008-02-12 선고 2007누19630 (양도소득세부과처분취소)

원문: precedent-kr `세무/하급심/서울고등법원_2008-02-12_2007누19630.md` (sha256 `84bb65f50cc56920…`).
문장 대장: `docs/pit_onehouse/ledger/2007누19630.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2007Nu19630

namespace I1

/-!
## 쟁점 2007누19630-1 — 옛 hold-out(사후 검증)

법원의 결론: 1세대1주택이나 고가주택이어서 기준금액 초과분만 과세한다
[s149] 원문: "이 사건 계쟁주택은 결국, 상시적으로 사용하는 주택이 아닌 별장에 해당한다고 할 것이므로, 이 사건 아파트의 양도가 1세대 1주택의 양도에 해당하지 아니한다고 보고서 한 피고의 이 사건 처분은 위법하다"

**미증명** (rule_gap): 법원은 계쟁주택이 구조·기능상 소득세법상 주택이라고 보면서도(s127), 과세관청에 '별장은 1세대1주택 판정에서 주택으로 보지 않는다'는 비과세 관행이 형성되어 있고(s131) 계쟁주택은 상시 주거용이 아닌 별장이라는 이유로(s140, s149) 1세대1주택의 양도로 보았다. 규칙에는 비과세 관행이나 별장을 주택 수에서 빼는 법리가 없다. IsHouse는 다투어진 건물을 dwelling(구조·기능)으로만 판정하므로, 인정사실과 법원의 dwelling 판단을 그대로 넣으면 계쟁주택이 양도일 현재 주택으로 세어져 Single w가 나오지 않는다(오히려 계쟁주택이 유일한 다른 주택이면 ¬ Single w 쪽이다). 양도 자산, 보유·거주기간, 고가주택 해당만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2005. 12. 31. 법률 제7837호로 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 7837
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s12] 원문: "아파트(이하 ‘이 사건 아파트’라 한다)를 1983. 6. 23.경 취득하여" -/
  f3 : w.acquired = some 19830623
  /-- [s12] 원문: "2004. 10. 29.경 800,000,000원에 매도하였다" -/
  f4 : w.transfer = some 20041029
  /-- [s12] 원문: "800,000,000원에 매도하였다" -/
  f5 : w.price = some 800000000
  /-- [s12] 원문: "아파트(이하 ‘이 사건 아파트’라 한다)를 1983. 6. 23.경 취득하여" -/
  f6 : w.subject = .house
  /-- [s12] 원문: "아파트(이하 ‘이 사건 아파트’라 한다)" -/
  f7 : w.apartment = true
  /-- [s12] 원문: "취득하여 2년 이상 거주하면서 보유하다가" -/
  f8 : ∃ r, w.resMonths = some r ∧ 24 ≤ r
  /-- [s11] 원문: "서울 성동구 옥수동" -/
  f9 : w.inResArea = true
  /-- [s19] 원문: "1976. 7. 14.경 위 지상에 지하 8.25㎡, 1층 69.33㎡의 주택 1동(이하 ‘이 사건 계쟁주택’이라 한다)과 축사 3동 및 부속사 1동을 신축하여 이 사건 아파트 양도 당시까지 보유해 오고 있었다" -/
  f10 : ({ kind := .building, how := .built, acquired := some 19760714 } : Holding) ∈ w.others

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s127] 원문: "언제든지 원고나 제3자가 주택으로 사용할 수 있는 상태에 있었다 할 것이므로 이는 소득세법상 주택으로 봄이 상당하다" -/
  a1 : w.dwelling ({ kind := .building, how := .built, acquired := some 19760714 } : Holding)

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : SubjectOk w ∧ PeriodOk w ∧ HighPrice w := by
  refine ⟨by simp [SubjectOk, hf.f6], ⟨20041029, Or.inl ⟨hf.f4, Or.inl (by simp [hf.f6])⟩, ?_⟩, 800000000, hf.f5, Or.inl ⟨by simp [LawOn, hf.f1, hf.f4], by simp [Off, hf.f2, hf.f4], by decide⟩⟩
  refine Or.inr (Or.inr (Or.inr (Or.inl ⟨?_, ?_, ?_, Or.inl ⟨19830623, Or.inl hf.f3, by decide⟩⟩)))
  · simp [On, hf.f2, hf.f4]
  · simp [Off, hf.f2, hf.f4]
  · exact Or.inr (Or.inr (Or.inr (Or.inr ⟨by simp [On, hf.f2, hf.f4], by simp [Off, hf.f2, hf.f4], Or.inl (Or.inl hf.f8)⟩)))

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7837
    acquired := some 19830623
    transfer := some 20041029
    price := some 800000000
    apartment := true
    resMonths := some 24
    inResArea := true
    others := [{ kind := .building, how := .built, acquired := some 19760714 }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C2007Nu19630
