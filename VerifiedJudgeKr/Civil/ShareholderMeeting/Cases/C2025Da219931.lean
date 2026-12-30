import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2026-04-02 선고 2025다219931 (회사에관한소송[이사 보수에 관한 주주총회 결의 시에 주주 겸 이사인 자가 상법 제368조 제3항의 특별이해관계인으로서 의결권이 제한되는지 여부가 문제 된 사건])

원문: precedent-kr `민사/대법원/대법원_2026-04-02_2025다219931.md` (sha256 `4a7c84d3b521103e…`).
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

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "피고 대표이사인 소외인은 이사 보수한도액을 정하는 이 사건 주주총회 결의에 대하여" -/
  f1 : w.tie = some .ownPay
  /-- [s11] 원문: "이사 보수한도액을 정하는 이 사건 주주총회 결의" -/
  f2 : w.matter = some .officerPay

theorem holding (w : World) (hf : Findings w) : VoteBlocked w := by
  exact Or.inr (Or.inr (Or.inl ⟨_, hf.f1⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tie := some .ownPay
    matter := some .officerPay }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2025다219931-2 — 검증용(사후 검증)

법원의 결론: 결의에 하자(취소·부존재·무효 사유)가 있다
[s11] 원문: "이 사건 주주총회 결의는 위법하여 취소되어야 한다"

**미증명** (no_facts): 의결권을 제한하지 않는 특별한 사정(이해관계 있는 주주를 빼면 행사할 주주가 없는 등)이 없다는 구절이 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "피고 대표이사인 소외인은 이사 보수한도액을 정하는 이 사건 주주총회 결의에 대하여" -/
  f1 : w.tie = some .ownPay
  /-- [s11] 원문: "이사 보수한도액을 정하는 이 사건 주주총회 결의" -/
  f2 : w.matter = some .officerPay
  /-- [s11] 원문: "자신의 주식에 대한 의결권을 행사하였으므로" -/
  f3 : w.limitedVoted = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.noOtherVoter = some false → CancelGround w := by
  intro h
  exact Or.inr (Or.inl (Or.inr (Or.inr (Or.inl ⟨hf.f3, Or.inr (Or.inr (Or.inl ⟨⟨_, hf.f1⟩, fun b => by simp [BlockWaived, h] at b⟩))⟩))))

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tie := some .ownPay
    matter := some .officerPay
    limitedVoted := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.ShareholderMeeting.Cases.C2025Da219931
