import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 1985-12-24 선고 85누430 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-12-24_85누430.md` (sha256 `abeed551bae9d0e0…`).
문장 대장: `docs/acq10/ledger/85누430.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C85Nu430

namespace I1

/-!
## 쟁점 85누430-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s16] 원문: "이 사건 동산취득을 위하여 차입한 건설자금의 이자로서 지급된 것인지의 여부에 관하여 심리판단하고"

**미증명** (court_undetermined): 대법원은 취득을 위한 차입금의 이자는 과세표준에 합산한다는 법리만 밝히고, 이 사건 건설자금이자가 실제로 취득을 위하여 차입한 자금의 이자로 지급된 것인지(loanForAcq)는 원심이 심리하지 않았다고 하여 파기환송했다. 합산의 적법 여부는 결론이 나지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s16] 원문: "원고가 그 장부상계상한 건설자금이자 금 67,557,478원" -/
  f3 : w.costKind = some .constructionInterest
  /-- [s16] 원문: "이를 취득세의 과세표준으로 합산한 조치" -/
  f4 : w.costInBase = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    costKind := some .constructionInterest
    costInBase := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.AcqBase.Cases.C85Nu430
