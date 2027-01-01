import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2019-05-30 선고 2016두54213 (법인세부과처분등취소(법인세법상 부당행위계산 부인과 관련하여 경영권 프리미엄, 특수관계자 외의 자를 통하여 이루어진 거래 등이 문제된 사건))

원문: precedent-kr `세무/대법원/대법원_2019-05-30_2016두54213.md` (sha256 `829f5cd3d65b0127…`).
원심: 서울고등법원 2016-09-02 선고 2015누66068, precedent-kr `세무/하급심/서울고등법원_2016-09-02_2015누66068.md` (sha256 `489dd379fe4acfce…`).
제1심: 인천지방법원 2015-10-22 선고 2014구합33377, precedent-kr `세무/하급심/인천지방법원_2015-10-22_2014구합33377.md` (sha256 `06389a5e7a1e382d…`).
문장 대장: `docs/cit52/ledger/2016두54213.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2016Du54213

namespace I1

/-!
## 쟁점 2016두54213-1 — 검증용(사후 검증)

법원의 결론: 부당행위계산으로 부인한다
[s13] 원문: "원심의 위와 같은 판단에 상고이유 주장과 같이 법인세법상 부당행위계산 부인 규정에서 말하는 시가, 경제적 합리성, 거래 등에 관한 법리를 오해하거나 판단을 누락한 잘못이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(2010. 12. 30. 법률 제10423호로 개정되기 전의 것) 제52조" -/
  f1 : w.lawBefore = some 10423
  /-- [m1] 원문: "구 법인세법 시행령(2010. 6. 8. 대통령령 제22184호로 개정되기 전의 것) 제88조 제1항" -/
  f2 : w.decreeBefore = some 22184
  /-- [s12] 원문: "원고 회사의 이사들인 소외 1, 소외 2, 소외 3" -/
  f3 : Tie.officerOrEmployee ∈ w.tiesFromTaxpayer
  /-- [s12] 원문: "하나의 계약으로 일괄하여 111억 원에 소외 4에게 매도하고 위 돈을 지급받아 각자가 양도한 주식 수의 비율대로 이를 나누어 가졌는데" -/
  f4 : w.form = .other
  /-- [s12] 원문: "원고 회사가 보유한 코스닥 상장법인 주식회사 다휘(이하 ‘다휘’라고만 한다) 발행 주식 전부" -/
  f5 : w.asset = .listedShare
  /-- [s12] 원문: "다휘에 대한 경영권과 이 사건 이사들이 보유한 다휘 발행 주식 중 약 1/3에 해당하는 주식을 하나의 계약으로 일괄하여" -/
  f6 : w.dealWithControl = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "원고 회사가 특수관계자인 이 사건 이사들에게 원고 회사가 받아야 할 경영권 프리미엄 중 일부를 분여한 것" -/
  a1 : w.benefitConferred
  /-- [s12] 원문: "이 사건 이사들은 위 돈 중 경영권 프리미엄에 해당하는 부분을 분배받을 만한 경제적이고 합리적인 이유가 없으므로" -/
  a2 : ¬ w.rational

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Denied w := by
  refine ⟨Or.inl ⟨.officerOrEmployee, hf.f3, by simp [TieQualifies]⟩, ?_, ha.a2⟩
  simp only [TypeMet, hf.f4]
  exact Or.inl ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 10423
    decreeBefore := some 22184
    tiesFromTaxpayer := [.officerOrEmployee]
    form := .other
    asset := .listedShare
    dealWithControl := true
    benefitConferred := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, by simp [model], rfl, rfl, rfl⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2016Du54213
