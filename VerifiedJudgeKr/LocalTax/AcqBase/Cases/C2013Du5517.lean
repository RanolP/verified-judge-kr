import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 2013-09-12 선고 2013두5517 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-09-12_2013두5517.md` (sha256 `a27c6d984adbc1bf…`).
문장 대장: `docs/acq10/ledger/2013두5517.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C2013Du5517

namespace I1

/-!
## 쟁점 2013두5517-1 — 보정용

법원의 결론: 처분(신고)이 삼은 과세표준이 적법하다
[s19] 원문: "특정차입금이 실제로 건설자금에 사용되기 전까지 발생한 이자를 취득세의 과세표준에 산입할 건설자금이자에서 제외하여야 한다는 원고의 상고이유 제1, 2점"

이 판결이 스스로 세운 법리로 증명함: preuse_interest
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2010. 1. 1. 법률 제9924호로 개정되기 전의 것) 제111조 제7항" -/
  f1 : w.lawBefore = some 9924
  /-- [m1] 원문: "구 지방세법 시행령(2010. 1. 1. 대통령령 제21975호로 개정되기 전의 것) 제82조의3 제1항" -/
  f2 : w.decreeBefore = some 21975
  /-- [s15] 원문: "이 사건 특정차입금에 대한 이자로 합계 6,887,924,599원을 지출하였고" -/
  f3 : w.costKind = some .constructionInterest
  /-- [s22] 원문: "2006. 1. 24. 후에 발생한 이자만을 취득세의 과세표준에 산입하여 이 사건 처분을 하였으나" -/
  f4 : w.costInBase = some true
  /-- [s25] 원문: "이 사건 골프장의 취득일인 2007. 9. 6." -/
  f5 : w.acqDate = 20070906
  /-- [s15] 원문: "이 사건 골프장을 건설할 목적으로 550억 원(이하 ‘이 사건 특정차입금’이라 한다)을 차입하여" -/
  f6 : w.loanUse = some .direct
  /-- [s15] 원문: "2006. 1. 24.부터 2007. 9. 6.까지 이 사건 특정차입금에 대한 이자로 합계 6,887,924,599원을 지출하였고" -/
  f7 : w.costBeforeAcq = some true

theorem holding (w : World) (hf : Findings w) : CostLawful w := by
  refine costLawful_of_in w .named hf.f4 hf.f7 ?_ ?_
  · simp only [CostGroundMet, NamedIn, hf.f3]
    exact ⟨by simp [decOn, hf.f2], by simp [LoanForAcq, hf.f6]⟩
  · simp [NamedOut, hf.f3, decOn, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9924
    decreeBefore := some 21975
    costKind := some .constructionInterest
    costInBase := some true
    acqDate := 20070906
    loanUse := some .direct
    costBeforeAcq := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2013두5517-2 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s21] 원문: "건설자금이자의 자본화시기에 관한 법리를 오해하여 필요한 심리를 다하지 아니함으로써 판결에 영향을 미친 위법이 있고"

**미증명** (court_undetermined): 대법원은 자본화가 이자 발생일(2005. 11. 3.)부터 개시된다고 하면서도 원심의 피고 패소 부분을 파기환송했고, 2006. 1. 23. 이전에 발생한 이자에 관한 비과세 관행 여부를 심리하라고 했다(s23). 처분 중 원심이 위법하다고 본 부분이 적법한지는 결론을 내지 않았다. 이자 금액의 산정(자본화 기간, 수입이자 차감)을 다루는 규칙·어휘도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2010. 1. 1. 법률 제9924호로 개정되기 전의 것) 제111조 제7항" -/
  f1 : w.lawBefore = some 9924
  /-- [m1] 원문: "구 지방세법 시행령(2010. 1. 1. 대통령령 제21975호로 개정되기 전의 것) 제82조의3 제1항" -/
  f2 : w.decreeBefore = some 21975
  /-- [s15] 원문: "이 사건 특정차입금에 대한 이자로 합계 6,887,924,599원을 지출하였고" -/
  f3 : w.costKind = some .constructionInterest
  /-- [s25] 원문: "이 사건 골프장의 취득일인 2007. 9. 6." -/
  f4 : w.acqDate = 20070906

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "이 사건 골프장을 건설할 목적으로 550억 원(이하 ‘이 사건 특정차입금’이라 한다)을 차입하여" -/
  a1 : w.loanForAcq

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9924
    decreeBefore := some 21975
    costKind := some .constructionInterest
    acqDate := 20070906
    loanForAcq := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2013두5517-3 — 보정용

법원의 결론: 처분(신고)이 삼은 과세표준이 적법하다
[s26] 원문: "원심의 이러한 판단에 상고이유로 주장하는 바와 같이 취득세의 과세표준에 포함되는 비용에 관한 증명책임 및 조세평등주의에 관한 법리를 위반하거나 논리와 경험의 법칙에 반하여 자유심증주의의 한계를 벗어나는 등의 위법이 없다"

**미증명** (vocab_gap): 원심의 판단은 그 금액이 '이 사건 골프장의 취득에 관한 비용에 해당한다'는 것뿐인데(s25), 이것을 옮길 포함 근거 술어가 없다(물건 자체의 가격, 실제로 그 가격으로 지급된 것, 취득절차비용, 필요불가결한 준비행위 가운데 어느 것인지 판결문이 말하지 않는다). 처분이 이 금액을 과세표준에 넣었다고 말하는 문장도 없다(산입되어야 한다는 원심 판단뿐이다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2010. 1. 1. 법률 제9924호로 개정되기 전의 것) 제111조 제7항" -/
  f1 : w.lawBefore = some 9924
  /-- [m1] 원문: "구 지방세법 시행령(2010. 1. 1. 대통령령 제21975호로 개정되기 전의 것) 제82조의3 제1항" -/
  f2 : w.decreeBefore = some 21975
  /-- [s25] 원문: "이 사건 골프장의 취득일인 2007. 9. 6." -/
  f3 : w.acqDate = 20070906
  /-- [s25] 원문: "급여, 상여금, 보험료, 복리후생비, 여비교통비, 차량유지비, 통신비, 수도광열비, 운반비, 도서인쇄비 중 이 사건 골프장의 취득일인 2007. 9. 6. 이전에 지출된 금액" -/
  f4 : w.costKind = some .other ∧ w.costBeforeAcq = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9924
    decreeBefore := some 21975
    acqDate := 20070906
    costKind := some .other
    costBeforeAcq := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.LocalTax.AcqBase.Cases.C2013Du5517
