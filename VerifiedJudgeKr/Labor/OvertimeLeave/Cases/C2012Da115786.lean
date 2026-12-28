import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2014-05-29 선고 2012다115786 (임금)

원문: precedent-kr `민사/대법원/대법원_2014-05-29_2012다115786.md` (sha256 `aedda2ccc1cd347b…`).
문장 대장: `docs/overt56/ledger/2012다115786.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2012Da115786

namespace I1

/-!
## 쟁점 2012다115786-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s21] 원문: "통상임금 및 임금의 고정성에 관한 법리를 오해하여 필요한 심리를 다하지 아니함으로써 판결에 영향을 미친 위법이 있다"

**미증명** (court_undetermined): 대법원은 지급일 전에 퇴직한 근로자가 지급 대상이 아니었다고 "볼 여지가 충분히 있으며, 실제의 사정이 이러하다면" 통상임금이 아닐 것이라고 조건부로만 말하고(s19) 심리미진으로 파기환송했다(s20, s21). 재직조건이 있었는지 정하지 않았으므로 employedCond·proRata는 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이와 별도로 제3항에서 설과 추석의 각 귀성비" -/
  f1 : w.schedule = some .periodic

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Regular w := by
  exact hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    schedule := some .periodic }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.OvertimeLeave.Cases.C2012Da115786
