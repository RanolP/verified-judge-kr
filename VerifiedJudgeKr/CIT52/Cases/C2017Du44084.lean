import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2020-08-20 선고 2017두44084 (소득금액변동통지처분취소)

원문: precedent-kr `세무/대법원/대법원_2020-08-20_2017두44084.md` (sha256 `aefff3e1278c0c41…`).
원심: 서울고등법원 2017-04-14 선고 2016누68047, precedent-kr `세무/하급심/서울고등법원_2017-04-14_2016누68047.md` (sha256 `47e7c1043e9ac97e…`).
제1심: 서울행정법원 2016-09-22 선고 2015구합79192, precedent-kr `세무/하급심/서울행정법원_2016-09-22_2015구합79192.md` (sha256 `d9b6626e0d5eadff…`).
문장 대장: `docs/cit52/ledger/2017두44084.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2017Du44084

namespace I1

/-!
## 쟁점 2017두44084-1 — 검증용(사후 검증)

법원의 결론: 부당행위계산으로 부인한다
[s20] 원문: "이 사건 거래는 국제거래에서 부당행위계산 부인의 대상이 되는 경제적 합리성이 결여된 ‘수익이 없는 자산’의 매입에 해당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(2011. 12. 31. 법률 제11128호로 개정되기 전의 것) 제52조" -/
  f1 : w.lawBefore = some 11128
  /-- [m1] 원문: "구 법인세법 시행령(2012. 2. 2. 대통령령 제23589호로 개정되기 전의 것) 제88조 제1항 제2호" -/
  f2 : w.decreeBefore = some 23589
  /-- [s12] 원문: "원고는 2010. 7. 1.경부터 2011. 8. 1.경까지 ZAD로부터 이 사건 주식을 풋백옵션 행사가액에 매입하였고" -/
  f3 : w.form = .purchase
  /-- [s24] 원문: "원고가 공개시장에 주식을 상장하지 못한 사정" -/
  f4 : w.asset = .unlistedShare
  /-- [s9] 원문: "원고 발행의 제3자 배정 신주 665,000주(이하 ‘이 사건 주식’이라 한다)" -/
  f5 : w.qty = 665000

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s25] 원문: "구 법인세법상 특수관계자인 ZAD로부터" -/
  a1 : Related w
  /-- [s26] 원문: "‘수익이 없는 자산’인 이 사건 주식을 매입하였음에도" -/
  a2 : w.noYield
  /-- [s25] 원문: "경제적 합리성이 결여된" -/
  a3 : ¬ w.rational

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Denied w := by
  refine ⟨ha.a1, ?_, ha.a3⟩
  simp only [TypeMet, hf.f3]
  exact Or.inr (Or.inl ha.a2)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 11128
    decreeBefore := some 23589
    form := .purchase
    asset := .unlistedShare
    qty := 665000
    tiesFromTaxpayer := [.officerOrEmployee]
    noYield := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl⟩, ⟨Or.inl ⟨.officerOrEmployee, by simp [model, World.base], trivial⟩, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2017Du44084
