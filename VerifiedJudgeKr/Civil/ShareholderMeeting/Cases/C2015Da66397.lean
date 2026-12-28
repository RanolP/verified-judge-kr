import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2016-07-22 선고 2015다66397 (주주총회결의무효확인등)

원문: precedent-kr `민사/대법원/대법원_2016-07-22_2015다66397.md` (sha256 `abbb9a671adee6f1…`).
문장 대장: `docs/shmeet376/ledger/2015다66397.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2015Da66397

namespace I1

/-!
## 쟁점 2015다66397-1 — 검증용(사후 검증)

법원의 결론: 결의를 다투는 소가 부적법하거나 기간이 지났다
[s17] 원문: "원고들은 이 사건 주주총회결의 부존재의 확인을 구할 법률상 이익을 가진다고 할 수 없다"

**미증명** (rule_gap): 결의 부존재 확인의 이익이 없다는 판단이다. 규칙은 그 이익이 없는 경우로 임원이 모두 물러나고 후임이 선임된 때(NoInterest)만 두었고, 주식교환으로 완전모회사의 주주가 된 사람의 이해관계가 사실상·경제상의 것이라는 법리와 더 유효·적절한 수단이 있다는 법리는 담고 있지 않다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "원고들이 이 사건 주주총회결의 당시부터 피고의 주주였으나" -/
  f1 : w.plaintiff = some .shareholder
  /-- [s23] 원문: "이 사건 소송의 계속 중 피고와 소외 회사가 이 사건 주식교환을 완료하여 소외 회사가 피고의 100% 주주가 되고 원고들은 더 이상 피고의 주주가 아니게 되었으므로" -/
  f2 : w.lostShares = some true
  /-- [s11] 원문: "피고는 2011. 3. 31. 이 사건 주주총회를 개최하여" -/
  f3 : w.meetingDate = some 20110331

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    plaintiff := some .shareholder
    lostShares := some true
    meetingDate := some 20110331 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2015다66397-2 — 검증용(사후 검증)

법원의 결론: 결의를 다투는 소가 부적법하거나 기간이 지났다
[s24] 원문: "원심의 판단은 앞서 본 법리에 따른 것으로서 정당하고"

이 판결이 스스로 세운 법리로 증명함: lost_shares
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "원고들이 이 사건 주주총회결의 당시부터 피고의 주주였으나" -/
  f1 : w.plaintiff = some .shareholder
  /-- [s23] 원문: "이 사건 소송의 계속 중 피고와 소외 회사가 이 사건 주식교환을 완료하여 소외 회사가 피고의 100% 주주가 되고 원고들은 더 이상 피고의 주주가 아니게 되었으므로" -/
  f2 : w.lostShares = some true
  /-- [s11] 원문: "피고는 2011. 3. 31. 이 사건 주주총회를 개최하여" -/
  f3 : w.meetingDate = some 20110331
  /-- [s23] 원문: "이 사건 주주총회결의 취소의 소를 제기할 원고적격이 인정되지 않는다" -/
  f4 : w.suitKind = some .cancel

theorem holding (w : World) (hf : Findings w) : StandingBad w := by
  exact ⟨hf.f4, Or.inr (Or.inr ⟨hf.f1, hf.f2⟩)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    plaintiff := some .shareholder
    lostShares := some true
    meetingDate := some 20110331
    suitKind := some .cancel }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.ShareholderMeeting.Cases.C2015Da66397
