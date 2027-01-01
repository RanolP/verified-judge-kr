import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2005-05-12 선고 2005다1827 (토지인도등)

원문: precedent-kr `민사/대법원/대법원_2005-05-12_2005다1827.md` (sha256 `363fcf689057f562…`).
문장 대장: `docs/coown265/ledger/2005다1827.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2005Da1827

namespace I1

/-!
## 쟁점 2005다1827-1 — hold-out(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정된다
[s10] 원문: "특정승계인인 원고와 위 소외 8의 공유지분에 관한 특정승계인인 피고에 대하여도 승계된다고 할 것"

이 판결이 스스로 세운 법리로 증명함: pact_succession
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "공유물인 이 사건 토지의 사용수익·관리에 대한 특약을 한 사실을 인정할 수 있고" -/
  f1 : w.pact = some true
  /-- [s10] 원문: "나머지 공유자들의 공유지분에 관한 특정승계인인 원고" -/
  f2 : w.pactSuccessor = some true
  /-- [s11] 원문: "위와 같은 특약의 내용을 잘 알고 있음에도 특약 후 위 소외 8을 제외한 나머지 공유자들인 누이들로부터 그들의 공유지분을 증여받아" -/
  f3 : w.successorKnew = some true
  /-- [s10] 원문: "위 소외 8의 공유지분에 관한 특정승계인인 피고" -/
  f4 : w.beneficiarySuccessor = some true

theorem holding (w : World) (hf : Findings w) : PactBindsBoth w := by
  exact ⟨⟨hf.f1, Or.inr ⟨hf.f2, Or.inr hf.f3⟩⟩, hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    pact := some true
    pactSuccessor := some true
    successorKnew := some true
    beneficiarySuccessor := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2005다1827-2 — hold-out(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s12] 원문: "피고에 대하여 이 사건 건물의 철거 및 토지의 인도를 구할 수 없다고 할 것이다"

**미증명** (rule_gap): 쟁점은 과반수 지분권자가 된 원고가 종전 특약을 바꿀 만한 사정이 있는지다. 규칙은 과반수가 종전 특약을 바꾸는 요건을 옮기지 않았다. 특약이 피고의 사용을 정한 협의로 이어진다고 받으면 인도청구가 안 된다는 것만 부분 증명했는데, 규칙에서는 특약을 바꿀 사정이 있어도 같은 결론이 나오므로 법원의 이유를 재현한 것이 아니다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "과반수 지분권자인 원고" -/
  f1 : w.claimantShare = some .overHalf
  /-- [s10] 원문: "위 소외 8의 공유지분에 관한 특정승계인인 피고" -/
  f2 : w.party = some .coOwner
  /-- [s10] 원문: "공유물인 이 사건 토지의 사용수익·관리에 대한 특약을 한 사실을 인정할 수 있고" -/
  f3 : w.pact = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.decidedForParty = some true → w.decidedForClaimant ≠ some true → ¬ DeliveryAt 20200520 w := by
  intro h hd
  show ¬ DeliveryOld w
  rintro ⟨-, o | o | o | o⟩
  · have := o.1
    simp [hf.f2] at this
  · have := o.2.2.2
    simp [h] at this
  · have := o.2.2.2
    simp [h] at this
  · exact hd o.2.2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimantShare := some .overHalf
    party := some .coOwner
    pact := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2005다1827-3 — hold-out(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정된다
[s16] 원문: "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍이 가고"

**미증명** (other): 순환: 대금분할이 옳은지가 상고이유로 다투어졌고, 경매를 허용하는 요건은 현물분할이 물리적으로 곤란하고 사회·경제적으로 비합리적이라는 원심의 평가뿐이다. 이것을 w.inKindImpracticable로 받으면 다툰 점의 결론을 전제로 넣는 것이 된다. 가격배상으로 풀 수 있는 경우가 아니라는 판단 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "대금분할의 방법에 의하는 것이 상당하다고 판단하였다" -/
  f1 : w.method = some .auction

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := some .auction }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.CoOwnership.Cases.C2005Da1827
