import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2019-02-14 선고 2015다255258 (주주총회결의취소의소)

원문: precedent-kr `민사/대법원/대법원_2019-02-14_2015다255258.md` (sha256 `535b7f0edc1d8c54…`).
문장 대장: `docs/shmeet376/ledger/2015다255258.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2015Da255258

namespace I1

/-!
## 쟁점 2015다255258-1 — 검증용(사후 검증)

법원의 결론: 결의를 다투는 소가 부적법하거나 기간이 지났다
[s20] 원문: "위 원고 등이 피고 회사에 대하여 이 사건 각 결의의 취소를 구할 수 없다는 이유로 위 원고 등의 이 부분 소는 부적법하다고 판단하였다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "선정자 3을 제외한 나머지 원고 등의 주주총회결의 취소의 소에 대하여, 위 원고 등이 이 사건 소제기 당시 이 사건 후행양도에 관하여 명의개서를 마쳤다거나" -/
  f1 : w.claimsAs = some [.shareholder]
  /-- [s16] 원문: "망인이 2012. 8. 13. 원고 등에게 피고 회사 주식 일부를 양도한 것" -/
  f2 : w.transferee = some true
  /-- [s20] 원문: "위 원고 등이 이 사건 소제기 당시 이 사건 후행양도에 관하여 명의개서를 마쳤다거나, 피고 회사가 위 원고 등으로부터 명의개서청구를 받고도 이를 부당하게 거절 또는 지체하였다는 사실을 인정할 만한 증거가 없으므로" -/
  f3 : w.entry = some .notListed
  /-- [s20] 원문: "선정자 3을 제외한 나머지 원고 등의 주주총회결의 취소의 소" -/
  f4 : w.suitKind = some .cancel

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "피고 회사가 위 원고 등으로부터 명의개서청구를 받고도 이를 부당하게 거절 또는 지체하였다는 사실을 인정할 만한 증거가 없으므로" -/
  a1 : ¬ w.renameRefused

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ClaimFails w ∧ ¬ w.renameRefused := by
  exact ⟨⟨_, hf.f1, by simp, by simp [CapacityFails, Unregistered, hf.f2, hf.f3]⟩, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimsAs := some [.shareholder]
    transferee := some true
    entry := some .notListed
    suitKind := some .cancel }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2015다255258-2 — 검증용(사후 검증)

법원의 결론: 이 영역의 조문이 아니라 다른 법리로 정해졌다
[s14] 원문: "위 선정자의 이 사건 주주총회결의 취소의 소 부분은 위 선정자의 사망으로 중단됨이 없이 종료되었다"

**미증명** (rule_gap): 이사인 원고가 소송 중 사망하면 이사 지위가 상속되지 않아 취소의 소가 그대로 종료된다는 소송법 법리다. 규칙은 원고 이사의 사망·지위 상실을 담고 있지 않다(lostShares는 주주만 다룬다).
-/

end I2

end VJK.Civil.ShareholderMeeting.Cases.C2015Da255258
