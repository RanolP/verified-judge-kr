import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대구고등법원 2018-06-21 선고 2017나23555 (이사회결의및주주총회결의부존재확인)

원문: precedent-kr `민사/하급심/대구고등법원_2018-06-21_2017나23555.md` (sha256 `04e40b5c10ada36b…`).
문장 대장: `docs/corpnull429/ledger/2017나23555.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2017Na23555

namespace I1

/-!
## 쟁점 2017나23555-1 — hold-out(사후 검증)

법원의 결론: 주권발행 전 주식 양도가 회사에 효력이 있다
[s59] 원문: "피고 회사의 성립 후 6월이 경과하였으므로 피고 회사의 주권발행 전 주식은 당사자의 의사표시만으로 양도할 수 있고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "2013. 3. 22. ‘시라아트 주식회사’라는 상호로 설립된 주식회사" -/
  f1 : w.baseOn = some 20130322
  /-- [s23] 원문: "회사 설립 후 현재까지 주권을 발행하지 아니하였다" -/
  f2 : w.certIssued = some false
  /-- [s29] 원문: "원고들은 2016. 8. 19. 피고보조참가인(이하 ‘참가인’이라 한다)과 사이에, 원고들이 참가인에게 이 사건 주식 300,000주를 1,300,000,000원에 양도하는 주식양도·양수계약" -/
  f3 : w.transferOn = some 20160819

theorem holding (w : World) (hf : Findings w) : TransferOk w := by
  exact Or.inl ⟨hf.f2, Or.inl ⟨_, hf.f3, by decide⟩, Or.inl (Or.inr ⟨_, _, hf.f1, hf.f3, by decide⟩)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    baseOn := some 20130322
    certIssued := some false
    transferOn := some 20160819 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017나23555-2 — hold-out(사후 검증)

법원의 결론: 회사에 대한 관계에서 주식 양수인이 주주다
[s67] 원문: "이 사건 계약 해제로 이 사건 주식 전부가 원고들에게 복귀하였으므로"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "회사 설립 후 현재까지 주권을 발행하지 아니하였다" -/
  f1 : w.certIssued = some false
  /-- [s23] 원문: "2013. 3. 22. ‘시라아트 주식회사’라는 상호로 설립된 주식회사" -/
  f2 : w.baseOn = some 20130322
  /-- [s29] 원문: "원고들은 2016. 8. 19. 피고보조참가인(이하 ‘참가인’이라 한다)과 사이에, 원고들이 참가인에게 이 사건 주식 300,000주를 1,300,000,000원에 양도하는 주식양도·양수계약" -/
  f3 : w.transferOn = some 20160819
  /-- [s31] 원문: "원고들은 2016. 8. 22.경 참가인에게 이 사건 주식을 양도하여 주었고" -/
  f4 : w.transferMade = some true
  /-- [s32] 원문: "이 사건 계약에서 정한 2016. 9. 22.까지 원고들에게 위 200,000,000원을 지급하지 않았다" -/
  f5 : w.priceDueOn = some 20160922
  /-- [s34] 원문: "이에 원고 1은 2016. 10. 11.경 참가인에게 이 사건 시행요구서를 촬영한 사진이 첨부된 문자메시지 및 카카오톡 메시지를 보냈고, 참가인은 그 무렵 이를 확인하였다" -/
  f6 : w.demandOn = some 20161011
  /-- [s82] 원문: "그로부터 7일 이내에 해당 위반사항을 시정하지 않으면 이 사건 계약을 해제할 수 있다" -/
  f7 : w.cureDays = some 7
  /-- [s38] 원문: "원고들이 이 사건 계약을 해제하는 의사표시가 담긴 2018. 4. 5.자 청구취지 및 청구원인 변경신청서 부본이 2018. 4. 9. 참가인의 대리인에게 송달되었다" -/
  f8 : w.rescindedOn = some 20180409
  /-- [s39] 원문: "참가인은 현재까지 원고들에게 이 사건 계약에서 정한 주식양도대금을 지급하지 않고 있다" -/
  f9 : w.priceUnpaid = some true
  /-- [s106] 원문: "참가인이 피고에게 확정일자 있는 증서로 소외 2 및 소외 1에 대한 주식 양도를 통지하였다거나 피고가 같은 방법으로 이를 승낙하였다고 볼 만한 증거가 없으므로" -/
  f10 : w.resalePerfected = some false

theorem holding (w : World) (hf : Findings w) : ReturnsToTransferor w := by
  refine ⟨hf.f1, ⟨hf.f4, Or.inl ⟨hf.f1, Or.inl ⟨_, hf.f3, by decide⟩, Or.inl (Or.inr ⟨_, _, hf.f2, hf.f3, by decide⟩)⟩⟩, ?_, Or.inr hf.f10⟩
  exact ⟨_, _, _, _, hf.f5, hf.f6, hf.f7, hf.f8, by decide, by decide, hf.f9⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    certIssued := some false
    baseOn := some 20130322
    transferOn := some 20160819
    transferMade := some true
    priceDueOn := some 20160922
    demandOn := some 20161011
    cureDays := some 7
    rescindedOn := some 20180409
    priceUnpaid := some true
    resalePerfected := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CorpNullity.Cases.C2017Na23555
