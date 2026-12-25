import VerifiedJudgeKr.NTS.Penalty.Rules

/-!
# 대법원 2004-09-24 선고 2003두10350 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-09-24_2003두10350.md` (sha256 `25d7ae6dc4668f8a…`).
문장 대장: `docs/nts48/ledger/2003두10350.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Penalty.Cases.C2003Du10350

namespace I2

/-!
## 쟁점 2003두10350-2 — 보정용

법원의 결론: 가산세 부과가 적법하다(면제할 정당한 사유가 없다)
[s22] 원문: "이러한 원심의 조치도 옳은 것으로 수긍이 가고"

**미증명** (rule_gap): 다툼: 취득가액을 기준시가로 할 수 있다고 믿은 것이 정당한 사유인가(과세관청 내부 논란). 규칙의 부정 목표 가운데 이 사정에 맞는 것이 없다. own_reading은 의무가 면제된다고 본 경우의 법리이고, 공무원의 설명을 들었다는 사실은 없다(s21의 설명 부분은 원심의 일반론이다). 과세관청에 논란이 있었다는 것은 원고의 주장(s20)이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "취득가액은 의제취득일 현재의 기준시가에 의하여 양도차익을 계산하고 양도소득과세표준 예정신고를 한" -/
  f1 : w.reportedShort = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reportedShort := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Penalty.Cases.C2003Du10350
