import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1993-06-11 선고 93다8702 (주주총회결의무효확인)

원문: precedent-kr `민사/대법원/대법원_1993-06-11_93다8702.md` (sha256 `45a73b314341ab35…`).
문장 대장: `docs/shmeet376/ledger/93다8702.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C93Da8702

namespace I1

/-!
## 쟁점 93다8702-1 — hold-out(사후 검증)

법원의 결론: 결의에 그런 하자가 없거나 치유되었다
[s11] 원문: "위 결의 자체가 존재하지 않는 경우에 해당한다고 볼 수 없다고 판단한 조치도 역시 옳고"

이 판결이 스스로 세운 법리로 증명함: one_person
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "1989.12.20.자 주주총회 의사록이 작성된 이상" -/
  f1 : w.meetingDate = some 19891220
  /-- [s11] 원문: "소외 2를 피고 회사의 이사로 선임하기로 결의하였다는 내용" -/
  f2 : w.matter = some .directorElection
  /-- [s11] 원문: "위 소외 1의 의사에 기하여 소외 2를 피고 회사의 이사로 선임하기로 결의하였다는 내용의 1989.12.20.자 주주총회 의사록이 작성된 이상" -/
  f3 : w.soleDecided = some true
  /-- [s8] 원문: "실질적으로 소외 1이 그 주식 전부를 소유하고 있는" -/
  f4 : w.soleShareholder = some true

theorem holding (w : World) (hf : Findings w) : w.special ∨ Cured w := by
  by_cases h : w.special
  · exact Or.inl h
  · exact Or.inr ⟨Or.inr ⟨⟨hf.f4, Or.inr ⟨_, hf.f1, by decide⟩⟩, hf.f3⟩, h⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    meetingDate := some 19891220
    matter := some .directorElection
    soleDecided := some true
    soleShareholder := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 93다8702-2 — hold-out(사후 검증)

법원의 결론: 결의에 그런 하자가 없거나 치유되었다
[s13] 원문: "주주총회가 적법한 소집절차를 결한 것이라는 이유로는 그 총회결의가 무효임을 주장할 수 없다 할 것이므로"

**미증명** (no_facts): 소집절차의 하자는 무효사유가 아니라는 판단이다. 규칙의 Void도 내용의 하자만 무효사유로 들지만, ¬ Void에는 결의 내용이 주식평등·정관에 위반하지 않는다는 구절이 있어야 하고 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "1989.12.20.자 주주총회 의사록이 작성된 이상" -/
  f1 : w.meetingDate = some 19891220

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    meetingDate := some 19891220 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.ShareholderMeeting.Cases.C93Da8702
