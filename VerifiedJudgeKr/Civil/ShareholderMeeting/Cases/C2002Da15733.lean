import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2002-07-23 선고 2002다15733 (주주총회및이사회결의무효확인)

원문: precedent-kr `민사/대법원/대법원_2002-07-23_2002다15733.md` (sha256 `09987915f9e1ff3e…`).
문장 대장: `docs/shmeet376/ledger/2002다15733.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2002Da15733

namespace I1

/-!
## 쟁점 2002다15733-1 — 보정용

법원의 결론: 결의에 그런 하자가 없거나 치유되었다
[s17] 원문: "그 총회 결의는 유효하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "총회 소집권한이 없는 이사 소외 3이" -/
  f1 : w.convenor = some .noAuthority
  /-- [s17] 원문: "이사회의 결의도 없이 단독으로 소집한 것" -/
  f2 : w.boardDecided = some false
  /-- [s17] 원문: "피고의 주주 전원이 참석하여 아무런 이의 없이 일치된 의견으로 총회 개최에 동의하고 이사 선임결의를 하였으므로" -/
  f3 : w.allAgreed = some true
  /-- [s12] 원문: "2000. 4. 13. 소외 1 등 피고의 주주 전원이 출석하여 총회를 개최한 뒤" -/
  f4 : w.meetingDate = some 20000413

theorem holding (w : World) (hf : Findings w) : Cured w := by
  exact Or.inl hf.f3

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    convenor := some .noAuthority
    boardDecided := some false
    allAgreed := some true
    meetingDate := some 20000413 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C2002Da15733
