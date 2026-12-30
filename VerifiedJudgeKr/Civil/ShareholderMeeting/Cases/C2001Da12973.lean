import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2001-05-15 선고 2001다12973 (주주총회결의부존재확인)

원문: precedent-kr `민사/대법원/대법원_2001-05-15_2001다12973.md` (sha256 `9683f26397d4360b…`).
문장 대장: `docs/shmeet376/ledger/2001다12973.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2001Da12973

namespace I1

/-!
## 쟁점 2001다12973-1 — 보정용

법원의 결론: 결의에 그런 하자가 없거나 치유되었다
[s21] 원문: "주주들이 임시의장을 선출하여 총회를 진행한 것은 적법하다고 할 것이므로"

**미증명** (rule_gap): 의장이 주주들의 의사에 반해 자진 퇴장하면 총회가 끝난 것이 아니고 남은 주주들이 임시의장을 뽑아 한 결의도 적법하다는 법리가 규칙에 없다. 의결권 대리행사 위임의 하자, 의사진행 방해가 없다는 판단은 다툰 점에 대한 결론이라 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피고 회사는 1999. 3. 27. 제39차 정기주주총회(이하 '이 사건 주주총회'라고 한다)를 개최한 바 있고" -/
  f1 : w.meetingDate = some 19990327
  /-- [s8] 원문: "액면가 5,000원의 기명식 보통주식 134만 주를 발행하여" -/
  f2 : w.total = some 1340000
  /-- [s10] 원문: "참석한 549,015주(발행주식 총수의 40.9%)의 주주 전원의 동의로" -/
  f3 : w.present = some 549015
  /-- [s10] 원문: "참석한 549,015주(발행주식 총수의 40.9%)의 주주 전원의 동의로" -/
  f4 : w.votesFor = some 549015
  /-- [s10] 원문: "위 소외 5 및 소외 6, 소외 7, 소외 8, 소외 9를 이사로, 소외 10을 감사로 각 선임한 후" -/
  f5 : w.matter = some .directorElection
  /-- [s8] 원문: "피고 회사는 1999. 3. 27. 제39차 정기주주총회(이하 '이 사건 주주총회'라고 한다)를 개최한 바 있고" -/
  f6 : w.held = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : QuorumMet w ∧ w.held ≠ some false := by
  refine ⟨⟨19990327, .directorElection, 1340000, 549015, 549015, hf.f1, hf.f5, hf.f2, hf.f3, hf.f4, ?_⟩, by simp [hf.f6]⟩
  simp only [Meets, level, base]
  rw [if_neg (by decide)]
  omega

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    meetingDate := some 19990327
    total := some 1340000
    present := some 549015
    votesFor := some 549015
    matter := some .directorElection
    held := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2001다12973-2 — 보정용

법원의 결론: 문제된 의결권을 행사할 수 있다
[s13] 원문: "의결권을 대리행사하는 경우에는 위 규정이 유추적용되지 않는다고 판단하여 이 점에 관한 원고의 주장을 모두 배척하였는바"

**미증명** (rule_gap): 다른 회사 주식의 10분의 1을 넘는 의결권을 대리행사할 권한을 얻은 때 제342조의3의 통지의무가 유추적용되는지에 관한 규칙이 없다. 상호주(CrossHeld)는 시그마창투와 피고 회사의 주식 보유 관계에 관한 것인데 피고 회사가 시그마창투 주식을 가졌는지는 적혀 있지 않다.
-/

end I2

end VJK.Civil.ShareholderMeeting.Cases.C2001Da12973
