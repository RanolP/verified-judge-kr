import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1985-11-26 선고 83누665 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-11-26_83누665.md` (sha256 `9c9023c09bb0b4f2…`).
문장 대장: `docs/pit88/ledger/83누665.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C83Nu665

namespace I1

/-!
## 쟁점 83누665-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 있다
[s13] 원문: "상고를 기각"

**미증명** (rule_gap): 다툼은 종합소득세(공동사업)를 낸 토지에 양도소득세를 다시 부과하는 것이 이중과세인지였다(s11, s12). 규칙에 사업소득과의 관계가 없어 매도 사실만으로는 그 판단 없이 성립한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 토지" -/
  f1 : w.asset = some .realEstate
  /-- [s9] 원문: "소외 보민건설주식회사에게 매도하여" -/
  f2 : w.form = some .sale

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Onerous w := by
  simp [Onerous, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .realEstate
    form := some .sale }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C83Nu665
