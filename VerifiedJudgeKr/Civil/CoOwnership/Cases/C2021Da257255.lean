import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2021-12-16 선고 2021다257255 (건물인도)

원문: precedent-kr `민사/대법원/대법원_2021-12-16_2021다257255.md` (sha256 `fae375862a4c3050…`).
문장 대장: `docs/coown265/ledger/2021다257255.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2021Da257255

namespace I1

/-!
## 쟁점 2021다257255-1 — 검증용(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정된다
[s23] 원문: "원심의 이러한 판단은 정당하고, 거기에 공유물의 보존행위에 관한 법리를 오해한 잘못이 없다"

**미증명** (vocab_gap): 피고는 임대차 기간이 끝난 임차인이다(s9). Party에는 공유자에게서 허락받은 제3자(licensee)와 허락받지 않은 제3자(stranger)만 있고, 허락받았다가 그 권원이 끝난 점유자를 나타낼 값이 없다. stranger로 옮기면 인정사실(임차인)보다 더 말하게 되고, licensee로 옮기면 2분의 1 지분권자는 과반수가 아니어서 DeliveryNew가 부정되어 법원과 반대가 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고와 그의 남편은 이 사건 건물을 1/2 지분씩 매수하고 2018. 9. 18. 지분이전등기를 마침" -/
  f1 : w.claimantCoOwner = some true
  /-- [s10] 원문: "원고와 그의 남편은 이 사건 건물을 1/2 지분씩 매수하고 2018. 9. 18. 지분이전등기를 마침" -/
  f2 : w.claimantShare = some (.frac 1 2)

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimantCoOwner := some true
    claimantShare := some (.frac 1 2) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2021다257255-2 — 검증용(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s28] 원문: "지분 비율인 1/2에 해당하는 월 1,650,000원만큼만 반환을 청구할 수 있다"

이 판결이 스스로 세운 법리로 증명함: money_divided
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "원고는 홀로 당사자가 되어 피고를 상대로 이 사건 건물의 인도와 차임 상당 부당이득의 반환을 구하는 이 사건 소를 제기하였다" -/
  f1 : w.solo = some .money
  /-- [s10] 원문: "원고와 그의 남편은 이 사건 건물을 1/2 지분씩 매수하고 2018. 9. 18. 지분이전등기를 마침으로써" -/
  f2 : w.claimantCoOwner = some true
  /-- [s10] 원문: "원고와 그의 남편은 이 사건 건물을 1/2 지분씩 매수하고" -/
  f3 : w.claimantShare = some (.frac 1 2)
  /-- [s25] 원문: "차임 상당액인 월 3,300,000원의 비율로 계산한 돈" -/
  f4 : w.monthlyGain = some 3300000
  /-- [s28] 원문: "원고는 남편의 소송대리인이나 선정당사자가 되지 않았으므로" -/
  f5 : w.claimsForOthers = some false

theorem holding (w : World) (hf : Findings w) : w.indivisibleAgreed ≠ some true → MoneyOwnPart 1650000 w := by
  intro h
  exact ⟨hf.f2, hf.f1, hf.f5, h, 1, 2, 3300000, hf.f3, hf.f4, by decide, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    solo := some .money
    claimantCoOwner := some true
    claimantShare := some (.frac 1 2)
    monthlyGain := some 3300000
    claimsForOthers := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CoOwnership.Cases.C2021Da257255
