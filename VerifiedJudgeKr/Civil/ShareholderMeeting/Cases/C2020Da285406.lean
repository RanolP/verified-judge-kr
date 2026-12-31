import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2021-08-19 선고 2020다285406 (주주총회결의무효확인등)

원문: precedent-kr `민사/대법원/대법원_2021-08-19_2020다285406.md` (sha256 `6598625f365ff929…`).
문장 대장: `docs/shmeet376/ledger/2020다285406.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2020Da285406

namespace I1

/-!
## 쟁점 2020다285406-1 — 검증용(사후 검증)

법원의 결론: 결의에 하자(취소·부존재·무효 사유)가 있다
[s10] 원문: "원고에 대하여 상법 제385조 제1항에 따라 이루어진 이 사건 해임결의는 효력이 없다고 판단하였다"

이 판결이 스스로 세운 법리로 증명함: holdover_removal
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "임기만료로 퇴임하였으나 후임이사가 선임될 때까지 이사로서의 직무를 수행하고 있는 원고" -/
  f1 : w.beforeTermEnd = some false
  /-- [s10] 원문: "원고에 대하여 상법 제385조 제1항에 따라 이루어진 이 사건 해임결의" -/
  f2 : w.matter = some .directorRemoval
  /-- [s10] 원문: "임기만료로 퇴임하였으나 후임이사가 선임될 때까지 이사로서의 직무를 수행하고 있는 원고" -/
  f3 : w.holdover = some true

theorem holding (w : World) (hf : Findings w) : HoldoverRemoval w := by
  exact ⟨hf.f2, hf.f3, hf.f1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    beforeTermEnd := some false
    matter := some .directorRemoval
    holdover := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C2020Da285406
