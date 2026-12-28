import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 1971-05-15 선고 71마251 (경매개시결정이의기각결정에대한재항고)

원문: precedent-kr `민사/대법원/대법원_1971-05-15_71마251.md` (sha256 `7769c0d3e33fe8dd…`).
문장 대장: `docs/mort360/ledger/71마251.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C71Ma251

namespace I1

/-!
## 쟁점 71마251-1 — hold-out(사후 검증)

법원의 결론: 근저당권의 소멸(말소)을 구할 수 있다
[s16] 원문: "그 초과액 까지도 변제하지 아니하면 그 근저당권 소멸을 청구할 수 없다는 취지로 판시하였음은 현행 우리 민법이 인정한 근저당의 효력에 관한 법리를 오해한 위법이 있다"

**미증명** (no_facts): 항고인이 피담보채무를 인수하지 않았다는 사실을 말하는 구절이 없다. 최고액만 갚고 소멸을 청구하려면 제3취득자가 채무를 인수하지 않았어야 하는데(인수하면 채무자의 지위로 바뀐다), s10은 경매개시결정 기입등기 뒤에 부동산을 취득해 등기했다는 것만 말한다. s16의 "제3취득자인 항고인"은 제364조의 지위에 대한 법원의 평가라 인수하지 않았다는 사실로 옮기지 않았다. 인수하지 않았다는 사실이 있으면 결론이 나온다는 것까지만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "채권담보 극도액 금 390만원으로 하는 근저당권설정계약을 하고" -/
  f1 : w.kind = some .keun
  /-- [s10] 원문: "채권담보 극도액 금 390만원" -/
  f2 : w.maxAmount = some 3900000
  /-- [s10] 원문: "1965.8.9. 위 부동산에 대한 임의경매신청을 하여" -/
  f3 : w.event .ownAuction = some 19650809
  /-- [s10] 원문: "위의 경매개시결정 기입등기 후인" -/
  f4 : w.commenced = some true
  /-- [s10] 원문: "1968.9.24. 본건 부동산을 취득하여 그 소유권 이전등기를 하고" -/
  f5 : w.party = some .acquirer
  /-- [s10] 원문: "경매비용금 65,000원" -/
  f6 : w.costs = some 65000
  /-- [s10] 원문: "합계금 3,965,000원을 변제공탁을 하였으며" -/
  f7 : w.paid = some (.amount 3965000)
  /-- [s16] 원문: "제3취득자인 항고인이 변제공탁 하였다는 사실" -/
  f8 : w.paidBy = some .claimant

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.debtAssumed = some false → Discharged w := by
  intro h
  refine ⟨Or.inr (Or.inl ⟨.ownAuction, Or.inl ⟨19650809, hf.f3⟩, hf.f4⟩), ⟨.claimant, hf.f8, by simp, fun _ => ⟨.acquirer, hf.f5, by simp⟩⟩, Or.inr ⟨hf.f1, hf.f8, Or.inr ⟨hf.f5, h⟩, ?_⟩⟩
  exact Or.inr ⟨3965000, 3900000, 65000, hf.f7, hf.f2, Or.inl ⟨hf.f6, by decide⟩, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .keun
    maxAmount := some 3900000
    event := fun c => if c = .ownAuction then some 19650809 else none
    commenced := some true
    party := some .acquirer
    costs := some 65000
    paid := some (.amount 3965000)
    paidBy := some .claimant }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Mortgage.Cases.C71Ma251
