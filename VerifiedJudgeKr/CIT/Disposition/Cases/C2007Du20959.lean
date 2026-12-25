import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 2010-01-28 선고 2007두20959 (근로소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-01-28_2007두20959.md` (sha256 `743316e43742a97d…`).
문장 대장: `docs/cit67/ledger/2007두20959.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C2007Du20959

namespace I1

/-!
## 쟁점 2007두20959-1 — 보정용

법원의 결론: 처분(과세)을 적법하다고 보았다
[s11] 원문: "이 사건 횡령금이 사외유출되어 소외 1에게 귀속되었다고 본 결론에 있어서는 정당하고"

**미증명** (rule_gap): 특별사정(소외 1의 의사를 회사 의사와 동일시할 수 있는지)에 관한 대법원의 판단 문장이 없고, "1인 주주"라는 원자 사실에서 동일시를 끌어내는 규칙도 없다. 동일시를 전제로 넣으면 판결에 없는 전제가 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "소외 2 회사를 실질적으로 경영하는 1인 주주" -/
  f1 : w.position = some .unregisteredManager
  /-- [s10] 원문: "실질적으로 경영하는" -/
  f2 : w.performed = some true
  /-- [s10] 원문: "소외 2 회사의 자금 중 60억 원을 빼돌려" -/
  f3 : w.gain = some .misappropriated

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Outflowed w ∧ Insider w := by
  refine ⟨?_, ?_⟩ <;> simp [Outflowed, EmployeeRetention, RealManager, Insider, hf.f1, hf.f2, hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    position := some .unregisteredManager
    performed := some true
    gain := some .misappropriated }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Disposition.Cases.C2007Du20959
