import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2017-01-12 선고 2016다217741 (회사에관한소송)

원문: precedent-kr `민사/대법원/대법원_2017-01-12_2016다217741.md` (sha256 `e096217a3f91ee3d…`).
문장 대장: `docs/shmeet376/ledger/2016다217741.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2016Da217741

namespace I1

/-!
## 쟁점 2016다217741-1 — 검증용(사후 검증)

법원의 결론: 결의에 그런 하자가 없거나 치유되었다
[s24] 원문: "피고 정관 제22조에 규정된 의사정족수는 충족되었다"

**미증명** (no_facts): 발행주식총수, 출석 의결권 수, 집중투표에서의 찬성 수를 말하는 구절이 없어 법정 정족수까지 포함한 ¬ QuorumFail은 증명하지 못한다. 다투어진 정관의 의사정족수를 채운 것은 주주 전원 참석에서 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "발행주식총수의 과반수에 해당하는 주식을 가진 주주의 출석을 요구하는 피고 정관 제22조의 의사정족수 규정" -/
  f1 : w.charterAttend = some (1, 2)
  /-- [s19] 원문: "2014. 8. 18. 이사 4명 선임안건 등을 결의하기 위하여 원고들을 비롯한 주주 7인 전원이 참석한 가운데 이 사건 주주총회가 개최되었는데" -/
  f2 : ∀ t e p, w.total = some t → w.nonvoting = some e → w.present = some p → t - e ≤ p ∧ 0 < p
  /-- [s21] 원문: "원고들과 소외 2 등 주주 6인은 회의장 안에 머무르면서 안건 상정을 거부하는 의사를 표시한 채 투표를 하지 아니하였고" -/
  f3 : w.matter = some .directorElection
  /-- [s19] 원문: "2014. 8. 18. 이사 4명 선임안건 등을 결의하기 위하여" -/
  f4 : w.meetingDate = some 20140818

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∀ t e p, w.total = some t → w.nonvoting = some e → w.present = some p → CharterAttendMet w (t - e) p := by
  intro t e p ht he hp a b hab
  rw [hf.f1] at hab
  cases hab
  have h := hf.f2 t e p ht he hp
  omega

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charterAttend := some (1, 2)
    matter := some .directorElection
    meetingDate := some 20140818 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C2016Da217741
