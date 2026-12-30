import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2010-01-28 선고 2009다3920 (주주총회결의부존재확인)

원문: precedent-kr `민사/대법원/대법원_2010-01-28_2009다3920.md` (sha256 `184386ee44d6325f…`).
문장 대장: `docs/shmeet376/ledger/2009다3920.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2009Da3920

namespace I1

/-!
## 쟁점 2009다3920-1 — 보정용

법원의 결론: 결의에 그런 하자가 없거나 치유되었다
[s8] 원문: "이 사건 주주총회 결의에 가결정족수 미달의 하자가 있다고 할 수 없다고 하여"

**미증명** (rule_gap): 쟁점은 의결권행사금지 가처분(강제조정)에 위반한 의결권 행사가 본안에서 피보전권리가 없음이 확정되면 유효한지이고, 규칙에는 이 법리가 없다. 다툰 표의 유효를 votesFor로 받으면 순환이다. 발행주식총수도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "2007. 8. 13. 자 피고 회사의 임시주주총회" -/
  f1 : w.meetingDate = some 20070813
  /-- [s8] 원문: "소외 2 외 4인의 이사선임안이 찬성 84,000주, 반대 76,000주로" -/
  f2 : w.matter = some .directorElection

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    meetingDate := some 20070813
    matter := some .directorElection }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C2009Da3920
