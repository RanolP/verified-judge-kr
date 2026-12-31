import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2009-12-24 선고 2007두16974 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-12-24_2007두16974.md` (sha256 `71a1017d9cf09161…`).
문장 대장: `docs/nts26/ledger/2007두16974.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2007Du16974

namespace I1

/-!
## 쟁점 2007두16974-1 — 보정용

법원의 결론: 부과제척기간이 지난 뒤의 처분이다(부과할 수 없다)
[s14] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (rule_gap): 법원은 세금계산서합계표 불성실가산세에 포탈세액이 없으면 제1항 제3호의 5년이 적용된다고 보았다. 부정행위가 있는데도 포탈이 없는지(가공 매입·매출이 같은 금액이면 포탈세액이 없는지, s12)가 상고심의 다툼인데 규칙에는 포탈세액을 셈하는 법리가 없어 그 판단(a1)을 그대로 받아야 하고, 제2호(무신고)가 아니라는 것도 "제3호에 의하여 5년"이라는 결론 구절밖에 없다. 이 가산세(levy = otherPenalty)의 기간을 정하는 규칙도 없다. 부정행위가 있어도 포탈세액이 없으면 10년 요건이 아니라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고는 1997년 제1기부터 1998년 제1기까지의 부가가치세 과세기간 동안" -/
  f1 : w.tax = .vat
  /-- [s13] 원문: "매출처 및 매입처별 세금계산서합계표 불성실가산세 부과처분" -/
  f2 : w.levy = .otherPenalty
  /-- [s13] 원문: "피고가 2004. 1. 8.에 한 위 각 과세기간에 대한 매출처 및 매입처별 세금계산서합계표 불성실가산세 부과처분" -/
  f3 : w.assessed = 20040108
  /-- [s13] 원문: "원고가 발행한 가공의 매출세금계산서상 공급가액" -/
  f4 : w.liable = .taxpayer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "원고의 부가가치세 포탈세액은 존재하지 아니하므로" -/
  a1 : ¬ w.evaded

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ FraudEvasion w := by
  exact not_fraudEvasion_of_not_evaded w ha.a1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .vat
    levy := .otherPenalty
    assessed := 20040108 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl⟩, ⟨fun h => h⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Limitation.Cases.C2007Du16974
