import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1980-10-27 선고 79다2267 (주주총회결의부존재확인)

원문: precedent-kr `민사/대법원/대법원_1980-10-27_79다2267.md` (sha256 `49482d192f3a7398…`).
문장 대장: `docs/shmeet376/ledger/79다2267.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C79Da2267

namespace I1

/-!
## 쟁점 79다2267-1 — hold-out(사후 검증)

법원의 결론: 결의를 다투는 소가 부적법하거나 기간이 지났다
[s16] 원문: "채권자인 원고들의 권리나 법적지위가 현실적으로 직접 어떠한 구체적인 영향을 받았다고도 할 수 없으니, 이 점에 관한 원고들의 청구는 배척되고 말것이 뚜렷하므로"

**미증명** (rule_gap): 회사 채권자는 총회결의가 그 권리나 법적 지위를 구체적으로 침해하고 직접 영향을 미치는 때에만 부존재확인의 이익이 있다는 법리가 규칙에 없다(NoInterest는 후임 임원이 선임된 경우만 다룬다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "채권자인 원고들의" -/
  f1 : w.plaintiff = some .creditor

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    plaintiff := some .creditor }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C79Da2267
