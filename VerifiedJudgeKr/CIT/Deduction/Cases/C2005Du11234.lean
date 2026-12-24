import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 2007-06-28 선고 2005두11234 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-06-28_2005두11234.md` (sha256 `6fcb1e434f5fce6d…`).
문장 대장: `docs/cit19/ledger/2005두11234.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C2005Du11234

namespace I1

/-!
## 쟁점 2005두11234-1 — 보정용

법원의 결론: 손금에 산입한다
[s9] 원문: "위와 같은 원심의 사실인정과 판단은 정당하고"

**미증명** (other): 다툼은 '사업과 관련한 통상적·수익관련 비용인가' 하나다. 이는 법 제19조 제2항 손비 정의 자체여서 받으면 순환이고, 임직원 권유비를 그 정의로 잇는 원자 사실 규칙이 없다(같은 판결의 물건권유비는 직원 지급이어도 손금이 아니다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "일반공제권유비’라 한다)로 10,363,403,656원을 각 지급한 사실" -/
  f1 : w.paid = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    paid := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2005두11234-2 — 보정용

법원의 결론: 손금에 산입하지 않는다
[s9] 원문: "물건공제권유비는 손금산입 대상이 아니라고"

**미증명** (rule_gap): 회사 방침에 따른 가입이라 직원 노력의 성과가 아니라는 사정을 손비 부인으로 잇는 조문·법리가 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "물건공제권유비’라 한다)로 202,362,812원을" -/
  f1 : w.paid = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    paid := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Deduction.Cases.C2005Du11234
