import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2002-01-22 선고 99두8923 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2002-01-22_99두8923.md` (sha256 `6e660c918387d998…`).
문장 대장: `docs/devcharge5/ledger/99두8923.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C99Du8923

namespace I1

/-!
## 쟁점 99두8923-1 — 보정용

법원의 결론: 그 쟁점의 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s11] 원문: "어느 시점에 사실상 개발이 완료되었는지에 대하여 더 나아가 심리하지 아니한 채"

**미증명** (court_undetermined): 잔대금지급일·착공신고일에 사실상 개발이 끝났다고 단정한 원심을 심리 미진 등으로 파기했다. 합동개발방식에서는 "특별한 사정이 없는 한" 그렇게 볼 수 없다고 했을 뿐 개발이 언제 끝났는지는 정하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "토지만을 개발하는 사업시행자인 원고" -/
  f1 : w.works = some .landOnly
  /-- [s8] 원문: "실수요자·주택건설업자에게 분양하여" -/
  f2 : w.buyer = some .outsiders

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    works := some .landOnly
    buyer := some .outsiders }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C99Du8923
