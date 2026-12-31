import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2026-04-02 선고 2025다219931 (회사에관한소송[이사 보수에 관한 주주총회 결의 시에 주주 겸 이사인 자가 상법 제368조 제3항의 특별이해관계인으로서 의결권이 제한되는지 여부가 문제 된 사건])

원문: precedent-kr `민사/대법원/대법원_2026-04-02_2025다219931.md` (sha256 `4a7c84d3b521103e…`).
원심: 서울고등법원 2025-10-30 선고 2025나206327, precedent-kr `민사/하급심/서울고등법원_2025-10-30_2025나206327.md` (sha256 `431a34eab1ea83bf…`).
제1심: 서울중앙지방법원 2025-02-07 선고 2024가합70522, precedent-kr `민사/하급심/서울중앙지방법원_2025-02-07_2024가합70522.md` (sha256 `878d7d642a14f0b2…`).
문장 대장: `docs/shmeet376/ledger/2025다219931.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2025Da219931

namespace I1

/-!
## 쟁점 2025다219931-1 — 검증용(사후 검증)

법원의 결론: 문제된 의결권은 행사할 수 없다
[s11] 원문: "상법 제368조 제3항에 따라 의결권 행사가 제한되는 특별이해관계인에 해당함에도"

이 판결이 스스로 세운 법리로 증명함: own_pay
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "피고 대표이사인 소외인은 이사 보수한도액을 정하는 이 사건 주주총회 결의에 대하여" -/
  f1 : w.tie = some .ownPay
  /-- [s11] 원문: "이사 보수한도액을 정하는 이 사건 주주총회 결의" -/
  f2 : w.matter = some .officerPay
  /-- [제1심 서울중앙지방법원 2025-02-07 선고 2024가합70522 · b20] 원문: "원고(발행주식 총수의 24%)의 반대에도 불구하고, 소외인의 찬성(발행주식 총수의 76%)으로 승인결의가 이루어졌다"
  상급심이 수긍함: [s12] "원심의 판단은 정당하고" -/
  f3 : w.noOtherVoter = some false

theorem holding (w : World) (hf : Findings w) : VoteBarred w := by
  exact Or.inr (Or.inr (Or.inl ⟨⟨_, hf.f1⟩, fun b => by simp [BlockWaived, hf.f3] at b⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tie := some .ownPay
    matter := some .officerPay
    noOtherVoter := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2025다219931-2 — 검증용(사후 검증)

법원의 결론: 결의에 하자(취소·부존재·무효 사유)가 있다
[s11] 원문: "이 사건 주주총회 결의는 위법하여 취소되어야 한다"

이 판결이 스스로 세운 법리로 증명함: own_pay
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "피고 대표이사인 소외인은 이사 보수한도액을 정하는 이 사건 주주총회 결의에 대하여" -/
  f1 : w.tie = some .ownPay
  /-- [s11] 원문: "이사 보수한도액을 정하는 이 사건 주주총회 결의" -/
  f2 : w.matter = some .officerPay
  /-- [s11] 원문: "자신의 주식에 대한 의결권을 행사하였으므로" -/
  f3 : w.limitedVoted = some true
  /-- [제1심 서울중앙지방법원 2025-02-07 선고 2024가합70522 · b20] 원문: "원고(발행주식 총수의 24%)의 반대에도 불구하고, 소외인의 찬성(발행주식 총수의 76%)으로 승인결의가 이루어졌다"
  상급심이 수긍함: [s12] "원심의 판단은 정당하고" -/
  f4 : w.noOtherVoter = some false
  /-- [s11] 원문: "이 사건 주주총회 결의는 위법하여 취소되어야 한다고 판단하였다" -/
  f7 : w.suitKind = some .cancel
  /-- [제1심 서울중앙지방법원 2025-02-07 선고 2024가합70522 · b16] 원문: "피고의 정기주주총회가 개최된 2024. 3. 29. 당시"
  상급심에서 파기·배척되지 않음: 원심이 제1심의 기초사실을 그대로 인용했고(a16), 상고이유는 의결권 제한의 법리만 다투었다(s10-s12). -/
  f8 : w.meetingDate = some 20240329
  /-- [제1심 서울중앙지방법원 2025-02-07 선고 2024가합70522 · b21] 원문: "원고는 이 사건 결의가 있었던 날로부터 2개월 내인 2024. 5. 27. 이 사건 소를 제기하였다"
  상급심에서 파기·배척되지 않음: 원심이 제1심의 기초사실을 그대로 인용했고(a16), 상고이유는 의결권 제한의 법리만 다투었다(s10-s12). -/
  f9 : w.suitFiled = some 20240527
  /-- [제1심 서울중앙지방법원 2025-02-07 선고 2024가합70522 · b14] 원문: "원고는 아래와 같이 피고의 주식을 보유한 피고의 주주이다"
  상급심에서 파기·배척되지 않음: 원심이 제1심의 기초사실을 그대로 인용했고(a16), 상고이유는 의결권 제한의 법리만 다투었다(s10-s12). -/
  f10 : w.plaintiff = some .shareholder
  /-- [제1심 서울중앙지방법원 2025-02-07 선고 2024가합70522 · b14] 원문: "원고는 아래와 같이 피고의 주식을 보유한 피고의 주주이다"
  상급심에서 파기·배척되지 않음: 원심이 제1심의 기초사실을 그대로 인용했고(a16), 상고이유는 의결권 제한의 법리만 다투었다(s10-s12). -/
  f11 : w.lostShares = some false

theorem holding (w : World) (hf : Findings w) : Cancelable w := by
  refine ⟨hf.f7, ⟨_, hf.f9⟩, ?_, ?_, Or.inl hf.f10, ?_⟩
  · exact Or.inr (Or.inl (Or.inr (Or.inr (Or.inl ⟨hf.f3, Or.inr (Or.inr (Or.inl ⟨⟨_, hf.f1⟩, fun b => by simp [BlockWaived, hf.f4] at b⟩))⟩))))
  · exact ⟨_, hf.f8, Or.inl ⟨_, hf.f9, Or.inl (by decide)⟩⟩
  · rintro ⟨_, hl⟩
    rw [hf.f11] at hl
    cases hl

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tie := some .ownPay
    matter := some .officerPay
    limitedVoted := some true
    noOtherVoter := some false
    suitKind := some .cancel
    meetingDate := some 20240329
    suitFiled := some 20240527
    plaintiff := some .shareholder
    lostShares := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.ShareholderMeeting.Cases.C2025Da219931
