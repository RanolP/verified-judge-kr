import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1964-05-26 선고 63다670 (임시주주총회결의무효확인)

원문: precedent-kr `민사/대법원/대법원_1964-05-26_63다670.md` (sha256 `4fe323c44b1ffdd0…`).
문장 대장: `docs/shmeet376/ledger/63다670.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C63Da670

namespace I1

/-!
## 쟁점 63다670-1 — hold-out(사후 검증)

법원의 결론: 결의에 하자(취소·부존재·무효 사유)가 있다
[s9] 원문: "이는 피고회사의 임시주주 총회의 결의라고 할 수 없으며 따라서 동 주주총회 결의의 부존재확인을 구하는 원고의 청구는 이유있다"

이 판결이 스스로 세운 법리로 증명함: stray_meeting
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "동일 오후 4시 30분경에 위 같은 장소에서 주주 소외 2, 소외 3 두사람이 모여서 총회를 개회하였다" -/
  f1 : w.held = some true
  /-- [s7] 원문: "동일 오전 10시에 개최될 총회를 개회하지 못하고 있다가 동일 오후 4시 30분경에" -/
  f2 : w.heldAsNoticed = some false
  /-- [s8] 원문: "동일 오후 4시 30분에 임시 주주총회를 개최한다는 총회소집권자의 적법한 새로운 소집절차나 또는 동일 오전 10시에 개최된 총회에서의 적법한 결의에 의한 것임을 발견할 수 없는" -/
  f3 : w.reconvened = some false
  /-- [s8] 원문: "주주 소외 2, 소외 3 두 사람만이 참여하여" -/
  f4 : w.allAgreed = some false
  /-- [s7] 원문: "주주 소외 2, 소외 3 두사람이 모여서" -/
  f5 : w.soleShareholder = some false

theorem holding (w : World) (hf : Findings w) : StrayMeeting w ∧ Uncured w := by
  exact ⟨⟨hf.f2, hf.f3, hf.f4⟩, uncured w hf.f4 hf.f5⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    held := some true
    heldAsNoticed := some false
    reconvened := some false
    allAgreed := some false
    soleShareholder := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C63Da670
