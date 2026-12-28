import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2002-12-24 선고 2000다69927 (주주총회결의부존재확인등)

원문: precedent-kr `민사/대법원/대법원_2002-12-24_2000다69927.md` (sha256 `94d40a0c1d4dc7e6…`).
문장 대장: `docs/shmeet376/ledger/2000다69927.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2000Da69927

namespace I1

/-!
## 쟁점 2000다69927-1 — 보정용

법원의 결론: 결의에 그런 하자가 없거나 치유되었다
[s11] 원문: "원심의 위와 같은 사실인정과 판단은 수긍할 수 있고"

**미증명** (no_facts): 주주 3명이 모두 출석했다는 사실은 있으나 총회 개최에 동의하고 이의 없이 결의했다는 구절이 없어 allAgreed로 옮길 수 없다. 소집권자와 소집통지에 관한 구절도 없어 부존재사유가 없다는 것도 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피고 회사의 1996. 6. 27. 자 임시주주총회" -/
  f1 : w.meetingDate = some 19960627
  /-- [s9] 원문: "소외 1 등 주주 3명이 모두 출석하여 적법하게 개최되어 원고들을 대표이사와 이사로 선임하는 등의 내용으로 결의한 사실" -/
  f2 : w.held = some true
  /-- [s9] 원문: "원고들을 대표이사와 이사로 선임하는 등의 내용으로 결의한 사실" -/
  f3 : w.matter = some .directorElection

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    meetingDate := some 19960627
    held := some true
    matter := some .directorElection }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2000다69927-2 — 보정용

법원의 결론: 결의에 하자(취소·부존재·무효 사유)가 있다
[s18] 원문: "1996. 11. 21. 자 임시주주총회의 소집절차에 관한 앞서의 하자가 치유되어 그것이 유효하게 된다고 볼 수는 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "이사회의 소집결의도 없이 단독으로 임시주주총회를 소집하여" -/
  f1 : w.boardDecided = some false
  /-- [s15] 원문: "소외 2와 함께 피고 회사의 1996. 11. 21. 자 임시주주총회를 개최하여" -/
  f2 : w.meetingDate = some 19961121
  /-- [s18] 원문: "피고 회사의 발행주식은 원고 1과 소외 1이 각 1,750주, 원고 1의 처인 소외 4가 1,500주를 소유하게 되었고" -/
  f3 : w.soleShareholder = some false
  /-- [s18] 원문: "피고 회사의 발행주식은 원고 1과 소외 1이 각 1,750주, 원고 1의 처인 소외 4가 1,500주를 소유하게 되었고, 이는 1996. 6. 27. 당시 피고 회사의 주주명부에도 등재되었는데, 그 이후 소외 1은 1996. 11. 21. 단지 원고 1이 위 약정에 따른 투자이행을 하지 않아 위 공동운영 약정 및 원고 1을 대표이사로 선임한 위 이사회의 결의가 무효가 되었다는 이유로, 원고 1에 대하여 위 사유를 이유로 한 약정 해제 혹은 취소의 의사표시를 발송한 후, 피고 회사의 주주명부상 주주 명의를 복구하거나 혹은 피고 회사에 대하여 그 명의의 복구를 요청함이 없이 곧바로 종전 주주이던 소외 2와 함께 위 임시주주총회를 개최한 사실" -/
  f4 : w.allAgreed = some false
  /-- [s15] 원문: "원고 1을 피고 회사의 대표이사 겸 이사에서 해임하는 등의 결의를 한 사실" -/
  f5 : w.matter = some .directorRemoval

theorem holding (w : World) (hf : Findings w) : CancelGround w ∧ ¬ Cured w := by
  exact ⟨Or.inl (Or.inl hf.f1), not_cured w hf.f4 hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    boardDecided := some false
    meetingDate := some 19961121
    soleShareholder := some false
    allAgreed := some false
    matter := some .directorRemoval }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.ShareholderMeeting.Cases.C2000Da69927
