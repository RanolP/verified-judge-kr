import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2014-04-10 선고 2013두20127 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-04-10_2013두20127.md` (sha256 `b0115db732851a58…`).
원심: 대구고등법원 2013-08-16 선고 2012누2482, precedent-kr `세무/하급심/대구고등법원_2013-08-16_2012누2482.md` (sha256 `f2392a10e1221537…`).
문장 대장: `docs/cit52/ledger/2013두20127.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2013Du20127

namespace I2

/-!
## 쟁점 2013두20127-2 — 보정용

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s24] 원문: "이러한 원심판단에는 법인세법 제52조, 법인세법 시행령 제88조 제1항 제2호, 제9호 소정의 부당행위계산에 관한 법리를 오해함으로써 판결에 영향을 미친 잘못이 있다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(2011. 12. 31. 법률 제11128호로 개정되기 전의 것) 제52조" -/
  f1 : w.lawBefore = some 11128
  /-- [m1] 원문: "구 법인세법 시행령(2009. 2. 4. 대통령령 제21302호로 개정되기 전의 것) 제88조 제1항 제2호, 제9호" -/
  f2 : w.decreeBefore = some 21302
  /-- [s12] 원문: "이 사건 아파트’라고 한다)를 매수하는 계약을 체결하고" -/
  f3 : w.form = .purchase

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "원고가 매입한 이 사건 아파트와 호텔을 원고의 수익과 전혀 관련이 없는 자산에 해당한다거나 원고의 매입행위가 건전한 사회통념이나 상관행에 비추어 경제적 합리성을 결여한 비정상적인 행위라고 할 수 없고" -/
  a1 : ¬ w.noYield
  /-- [s23] 원문: "원고가 매입한 이 사건 아파트와 호텔을 원고의 수익과 전혀 관련이 없는 자산에 해당한다거나 원고의 매입행위가 건전한 사회통념이나 상관행에 비추어 경제적 합리성을 결여한 비정상적인 행위라고 할 수 없고" -/
  a2 : ¬ ¬ w.rational
  /-- [s23] 원문: "원고가 무수익 자산을 매입하거나 이에 준하는 행위를 함으로써 우회적으로 특수관계에 있는 소외 1 회사에 이익분여행위를 한 것으로 볼 수도 없다" -/
  a3 : ¬ w.benefitConferred

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Denied w := by
  intro ⟨_, _, hn⟩
  exact ha.a2 hn

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 11128
    decreeBefore := some 21302
    form := .purchase
    rational := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT52.Cases.C2013Du20127
