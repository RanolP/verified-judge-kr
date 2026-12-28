import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2002-01-11 선고 2001다11659 (정리채권확정)

원문: precedent-kr `민사/대법원/대법원_2002-01-11_2001다11659.md` (sha256 `bbf0dc552b099f4d…`).
문장 대장: `docs/rehab152/ledger/2001다11659.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2001Da11659

namespace I1

/-!
## 쟁점 2001다11659-1 — 보정용

법원의 결론: 추후 보완신고가 허용되지 않는다
[s8] 원문: "대위변제액과 정리채권 신고액과의 차액인 나머지 금 101,214,850원 부분에 대하여는 원고가 그 구상권을 행사할 수 없다고 판단한 조치는 정당하고"

**미증명** (rule_gap): 법원의 근거는 채권자가 개시 당시 채권 전부를 신고하면 장래의 구상권자는 정리채권자로서 권리를 행사할 수 없고, 신고기간 뒤 대위변제로 구상금이 생겼어도 차액의 추완신고를 할 수 없다는 법리다(옛 회사정리법 제110조, 채무자회생법 제126조 제3항·제4항에 해당). 규칙에는 채권자의 전액 신고와 장래 구상권자의 참가 제한이 없다. 규칙의 Late153은 신고기간 뒤 생긴 채권을 1월 안에 신고하면 허용하므로, 신고 시기가 맞으면 법원과 반대 결론이 날 수 있다. 대위변제일·신고일·신고기간 말일도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "회사정리법 제110조, 제127조 등에 관한 법리를 오해한 위법이 없다" -/
  f1 : w.act = .cra

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .cra }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2001Da11659
