import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1991-05-28 선고 90다6774 (주주총회결의등무효확인)

원문: precedent-kr `민사/대법원/대법원_1991-05-28_90다6774.md` (sha256 `865506003cc3d4fa…`).
문장 대장: `docs/shmeet376/ledger/90다6774.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C90Da6774

namespace I1

/-!
## 쟁점 90다6774-1 — hold-out(사후 검증)

법원의 결론: 결의를 다투는 소가 부적법하거나 기간이 지났다
[s10] 원문: "원고들이 피고 회사의 주주로서 이 사건 주주총회 및 이사회결의무효확인을 소구할 이익이 없다고 하여 위 주장을 배척하였는바, 원심판결이 적시한 증거들을 기록과 대조하여 살펴보면 위와 같은 원심의 사실인정은 수긍할 수 있고 그 판단도 정당하다"

이 판결이 스스로 세운 법리로 증명함: register_entry
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1985.4.16. 자 피고 회사 임시주주총회" -/
  f1 : w.meetingDate = some 19850416
  /-- [s10] 원문: "원고들이 피고 회사의 주주로서 이 사건 주주총회 및 이사회결의무효확인을 소구할 이익이 없다고 하여" -/
  f2 : w.claimsAs = some [.shareholder]
  /-- [s10] 원문: "원고들은 위 주식 중 일부를 판시와 같은 경위로 전전 양도받았다는 이유로 주주로서의 권리를 주장하여" -/
  f3 : w.transferee = some true
  /-- [s10] 원문: "원고들이 원판시 기명주식에 관하여 피고회사의 주주명부에 명의개서를 한 사실이 있다고 인정할 증거가 없으므로" -/
  f4 : w.entry = some .notListed

theorem holding (w : World) (hf : Findings w) : w.renameRefused ∨ ClaimFails w := by
  by_cases h : w.renameRefused
  · exact Or.inl h
  · exact Or.inr ⟨_, hf.f2, by simp, by simp [CapacityFails, Unregistered, RefusalExcluded, hf.f3, hf.f4, h]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    meetingDate := some 19850416
    claimsAs := some [.shareholder]
    transferee := some true
    entry := some .notListed }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 90다6774-2 — hold-out(사후 검증)

법원의 결론: 결의에 그런 하자가 없거나 치유되었다
[s9] 원문: "정족수가 넘는 주주의 출석으로 적법한 결의를 하였다는 취지에서 한 판단이라고 못볼 바 아니므로"

**미증명** (no_facts): 소집통지 발송일, 통지의 범위와 방식, 출석한 주식 수를 말하는 인정사실이 없다. 법정기간을 지킨 서면통지가 없었다는 부분은 가정(하였다 하더라도)이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1985.4.16. 자 피고 회사 임시주주총회" -/
  f1 : w.meetingDate = some 19850416

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    meetingDate := some 19850416 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.ShareholderMeeting.Cases.C90Da6774
