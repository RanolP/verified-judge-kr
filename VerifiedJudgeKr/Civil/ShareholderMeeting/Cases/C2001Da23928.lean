import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2001-06-15 선고 2001다23928 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2001-06-15_2001다23928.md` (sha256 `5324b325de50f5f5…`).
문장 대장: `docs/shmeet376/ledger/2001다23928.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2001Da23928

namespace I1

/-!
## 쟁점 2001다23928-1 — 보정용

법원의 결론: 제385조 제1항 단서의 손해배상 책임이 없다
[s8] 원문: "피고 회사의 정관에 대하여 이사의 임기를 3년으로 정하는 취지라고 해석할 수는 없으며"

이 판결이 스스로 세운 법리로 증명함: term_cap_clause, term_fixed
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "임기를 정하지 않은 채 피고 회사의 이사로 선임되었다가 주주총회의 특별결의로 해임되었다고 본 원심의 사실인정과 판단은 정당한 것으로 수긍이 되고" -/
  f1 : w.termAtElection = some false
  /-- [s8] 원문: "피고 회사의 이사로 선임되었다가 주주총회의 특별결의로 해임되었다" -/
  f2 : w.removedByMeeting = some true
  /-- [s8] 원문: "피고 회사의 이사로 선임되었다가 주주총회의 특별결의로 해임되었다" -/
  f3 : w.removedFrom = some .board
  /-- [s8] 원문: ""이사의 임기는 3년을 초과하지 못한다."고 규정하고 있는 피고 회사의 정관" -/
  f4 : w.termClause = some .notOver

theorem holding (w : World) (hf : Findings w) : NoRemovalDamages w := by
  exact Or.inl ⟨hf.f1, hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    termAtElection := some false
    termClause := some .notOver
    removedByMeeting := some true
    removedFrom := some .board }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C2001Da23928
