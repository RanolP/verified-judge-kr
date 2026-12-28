import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 1998-06-26 선고 98두6098 (개별공시지가결정처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1998-06-26_98두6098.md` (sha256 `c79afca7f544e4c9…`).
문장 대장: `docs/admappeal27/ledger/98두6098.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C98Du6098

namespace I1

/-!
## 쟁점 98두6098-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s9] 원문: "그 청구기간을 지키지 못한 데에 대한 정당한 사유가 없는 한 부적법하다고 할 것이고"

**미증명** (court_undetermined): 재조사청구가 청구기간을 도과했다고 하면서도 정당한 사유가 없는 한 부적법하다고만 하고, 원심이 전심절차의 적법 여부를 심리하지 않았다는 이유로 파기환송했다. 정당한 사유의 유무에 관한 결론이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이를 1994. 6. 30. 공고한 사실" -/
  f1 : w.acted = some 19940630
  /-- [s9] 원문: "원고는 1995. 8. 30. 피고에게 위 개별토지가격결정에 대하여 재조사청구를 하였으나" -/
  f2 : w.docOn = some 19950830
  /-- [s9] 원문: "피고에게 위 개별토지가격결정에 대하여 재조사청구를 하였으나" -/
  f3 : w.docToAgency = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.actedMonths = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∃ f, w.docOn = some f ∧ PastActed w f := by
  have _ := hf.f3
  exact ⟨19950830, hf.f2, 19940630, hf.f1, Or.inl ⟨hf.f4, not_within_of w (by decide)⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acted := some 19940630
    docOn := some 19950830
    docToAgency := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C98Du6098
