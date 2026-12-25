import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 2022-07-28 선고 2019두53235 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2022-07-28_2019두53235.md` (sha256 `0249f51223a14b18…`).
문장 대장: `docs/cit19/ledger/2019두53235.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C2019Du53235

namespace I1

/-!
## 쟁점 2019두53235-1 — 검증용(사후 검증)

법원의 결론: 손금에 산입하지 않는다
[s27] 원문: "원심판결 이유를 앞에서 본 규정과 관련 법리에 비추어 살펴보면, 원심의 이러한 판단에 상고이유 주장과 같이 잉여금 처분의 의미, 손비의 요건 및 재공제이익수수료의 성격에 관한 법리를 오해한 잘못이 없다"

**미증명** (rule_gap): 수수료의 실질이 잉여금 처분인지는 지급 조건·상대방·재보험수수료와의 차이 등을 종합한 판단이다. 그 사정을 잉여금 처분으로 잇는 원자 사실 규칙이 없고, '잉여금의 처분'을 받으면 결론을 되풀이한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "재공제이익수수료 명목으로 회원조합에 배분하고" -/
  f1 : w.paid = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    paid := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Deduction.Cases.C2019Du53235
