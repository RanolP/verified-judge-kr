import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 2007-06-14 선고 2005두12251 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-06-14_2005두12251.md` (sha256 `44b09d788dccaa38…`).
문장 대장: `docs/cit19/ledger/2005두12251.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C2005Du12251

namespace I1

/-!
## 쟁점 2005두12251-1 — 보정용

법원의 결론: 손금에 산입한다
[s14] 원문: "주식회사 흥창이 지급한 지연이자 중 불량품으로 인하여 발생한 부분은 주식회사 흥창이 부담하여야 할 비용으로서 손금산입의 대상이 되나"

**미증명** (other): 다툼은 지연이자를 원고가 부담할 비용인가 하나다. 불량품 때문이라는 구분을 손금으로 잇는 사실 규칙이 없고 '부담하여야 할 비용'이라는 판단을 받으면 결론을 되풀이한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "지연이자를 추심의뢰은행과의 사전약정에 따라 추심의뢰은행에 지급한" -/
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
## 쟁점 2005두12251-2 — 보정용

법원의 결론: 손금에 산입하지 않는다
[s14] 원문: "나머지 부분은 제출된 증거만으로는 원고의 위 주장을 인정하기에 부족하다는 이유로 손금산입 대상이 되지 않는다고"

**미증명** (rule_gap): 원고 주장을 인정할 증거가 부족하다는 것만으로 손금을 부인하는 일반 증명책임 법리를 이 판결은 말하지 않는다(누락수입 대응비용 법리와는 사안이 다르다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "지연이자를 추심의뢰은행과의 사전약정에 따라 추심의뢰은행에 지급한" -/
  f1 : w.paid = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    paid := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2005두12251-3 — 보정용

법원의 결론: 손금에 산입하지 않는다
[s16] 원문: "법인세법상 손금산입 대상이 아니라고"

이 판결이 스스로 세운 법리로 증명함: others_burden
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "보증신용장(Standby Letter of Credit)의 발급 수수료를 주식회사 흥창이 부담한 사실" -/
  f1 : w.paid = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "해외현지법인들이 부담하여야 할 비용을 대신 지급한 것" -/
  a1 : w.othersBurden

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NotDeductible w := by
  exact .paidForOthers hf.f1 ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    paid := some true
    othersBurden := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.CIT.Deduction.Cases.C2005Du12251
