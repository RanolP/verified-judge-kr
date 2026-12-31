import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 1989-07-25 선고 87다카2316 (주주총회결의부존재확인)

원문: precedent-kr `민사/대법원/대법원_1989-07-25_87다카2316.md` (sha256 `8a6cc059d3217442…`).
문장 대장: `docs/corpnull429/ledger/87다카2316.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C87DaKa2316

namespace I1

/-!
## 쟁점 87다카2316-1 — 검증용(사후 검증)

법원의 결론: 회사에 대한 관계에서 주식 양수인이 주주가 아니다
[s26] 원문: "상법이 정하는 주식양도방법에 따라 주권을 교부받기 전까지는 양수주식의 주주가 될 수 없다고 할 것이어서"

이 판결이 스스로 세운 법리로 증명함: era_limit
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피고 회사는 1972.3.7 상호를 중앙내화공업주식회사(그 후 수차례 상호변경을 거쳐 현상호로 최종 변경되었다)로 하고 회사가 발행할 주식의 총수 및 설립시에 발행하는 주식의 총수를 각 20,000주(1주당 금액 금 500원)로 하여 그 설립등기를 마치고" -/
  f1 : w.baseOn = some 19720307
  /-- [s9] 원문: "1973.6.27. 원고 이대곤은 대표이사직에서 사임하고 소외 여달용이 그 후임 대표이사로 선임되면서 위 원고는 그 소유주식 6,000주(을제5호증의 1의 양도증에는 “본인의 지분주식”이라고 기재되어 있는데 당시 위 원고는 6,000주만을 소유하고 있었으므로 이를 양도한 것으로 보인다)를 주권미발행인 채로 같은 해 8.30. 위 여달용에게 대금 10,000,000원에 양도한 사실" -/
  f2 : w.transferOn = some 19730830
  /-- [s9] 원문: "1973.6.27. 원고 이대곤은 대표이사직에서 사임하고 소외 여달용이 그 후임 대표이사로 선임되면서 위 원고는 그 소유주식 6,000주(을제5호증의 1의 양도증에는 “본인의 지분주식”이라고 기재되어 있는데 당시 위 원고는 6,000주만을 소유하고 있었으므로 이를 양도한 것으로 보인다)를 주권미발행인 채로 같은 해 8.30. 위 여달용에게 대금 10,000,000원에 양도한 사실" -/
  f3 : w.transferMade = some true
  /-- [s9] 원문: "주권미발행인 채로 같은 해 8.30. 위 여달용에게 대금 10,000,000원에 양도한" -/
  f4 : w.certIssued = some false
  /-- [s16] 원문: "같은 해 5.6.에 이르러 처음으로 원시주식 20,000주와 위 신주 180,000주에 대하여 기명주권을 발행하여 원시주주들에게 당초의 해당 인수주식들에 대한 각 주권을 교부하고" -/
  f5 : w.era = some .issuedBefore

theorem holding (w : World) (hf : Findings w) : ¬ HoldsShares w := by
  have _ := hf.f1
  have _ := hf.f3
  exact fun h => not_transferOk_of_era w hf.f4 hf.f5 hf.f2 (by decide) h.2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    baseOn := some 19720307
    transferOn := some 19730830
    transferMade := some true
    certIssued := some false
    era := some .issuedBefore }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 87다카2316-2 — 검증용(사후 검증)

법원의 결론: 제소기간을 지켰다
[s36] 원문: "신주발행무효의 소의 제기기간에 구애되거나 신주발행무효의 소에 의하지 아니하고 부존재확인의 소를 제기할 수 있으며"

이 판결이 스스로 세운 법리로 증명함: era_limit, exclusive_suit, issuance_nonexistent, meeting_nonexistent
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s36] 원문: "같은 해 9.5.자 신주발행" -/
  f1 : w.act = some .shares
  /-- [s36] 원문: "위 신주발행에 관한 이사회 결의에 대하여" -/
  f2 : w.form = some .indirect
  /-- [s9] 원문: "1973.6.27. 원고 이대곤은 대표이사직에서 사임하고 소외 여달용이 그 후임 대표이사로 선임되면서 위 원고는 그 소유주식 6,000주(을제5호증의 1의 양도증에는 “본인의 지분주식”이라고 기재되어 있는데 당시 위 원고는 6,000주만을 소유하고 있었으므로 이를 양도한 것으로 보인다)를 주권미발행인 채로 같은 해 8.30. 위 여달용에게 대금 10,000,000원에 양도한 사실" -/
  f3 : w.transferOn = some 19730830
  /-- [s9] 원문: "주권미발행인 채로 같은 해 8.30. 위 여달용에게 대금 10,000,000원에 양도한" -/
  f4 : w.certIssued = some false
  /-- [s16] 원문: "같은 해 5.6.에 이르러 처음으로 원시주식 20,000주와 위 신주 180,000주에 대하여 기명주권을 발행하여 원시주주들에게 당초의 해당 인수주식들에 대한 각 주권을 교부하고" -/
  f5 : w.era = some .issuedBefore
  /-- [s33] 원문: "위 여달용이 원고 이대곤으로부터 원시주식 20,000주 전부를 양도받은 것으로 하여 그 중 소외 김재경에게 5,000주를, 위 여달용에게 6,000주를 각 양도한 다음, 같은 달 29. 위 여말용은 위 법원으로부터 임시주주총회소집 등을 내용으로 하는 대표이사직무대행자의 상무외 행위의 허가결정을 받고 같은 달 31. 종전주주인 원고들에게 통지하거나 동인들의 참석없이 위 여달용, 김재경, 여말용 등 3인이 주주자격으로 모여 임시주주총회를 개최하여" -/
  f6 : w.onlyTransfereesMet = some true
  /-- [s33] 원문: "같은 날 위 신임이사들로 구성된 이사회에서 신주 300,000주를 보통주식으로 납입기일 같은 해 9.5.로 하여 발행하기로 결의한 사실" -/
  f7 : w.boardFromMeeting = some true
  /-- [s35] 원문: "그 이사들에 의하여 선임된 대표이사도 역시 부존재한 이사회에서 선임된 자이어서" -/
  f8 : w.repFromBoard = some true

theorem holding (w : World) (hf : Findings w) : FreeOfNullitySuit w := by
  refine ⟨hf.f2, hf.f1, ⟨hf.f6, ?_⟩, hf.f7, hf.f8⟩
  exact fun h => not_transferOk_of_era w hf.f4 hf.f5 hf.f3 (by decide) h.2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .shares
    form := some .indirect
    transferOn := some 19730830
    certIssued := some false
    era := some .issuedBefore
    onlyTransfereesMet := some true
    boardFromMeeting := some true
    repFromBoard := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CorpNullity.Cases.C87DaKa2316
