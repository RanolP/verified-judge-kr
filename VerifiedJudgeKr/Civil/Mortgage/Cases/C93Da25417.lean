import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 1994-05-10 선고 93다25417 (근저당권설정등기말소)

원문: precedent-kr `민사/대법원/대법원_1994-05-10_93다25417.md` (sha256 `dd2236ac3d0bd72b…`).
문장 대장: `docs/mort360/ledger/93다25417.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C93Da25417

namespace I1

/-!
## 쟁점 93다25417-1 — hold-out(사후 검증)

법원의 결론: 근저당권의 소멸(말소)을 구할 수 없다
[s14] 원문: "원고로서는 피고에 대한 피담보채무가 소멸하였다는 사정만으로는 그 말소등기를 청구할 수 없다"

이 판결이 스스로 세운 법리로 증명함: subrogee_paid
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "각 1, 2, 3번공동근저당권설정등기를 경료하고" -/
  f1 : w.kind = some .keun
  /-- [s9] 원문: "피고은행은 공동담보물인 이 사건 제1 내지 5부동산에 대하여 따로 따로 임의 경매신청을 하는 바람에" -/
  f2 : w.happened .ownAuction = some true
  /-- [s9] 원문: "각 그 경매절차가 별도로 진행된 결과" -/
  f3 : w.commenced = some true
  /-- [s9] 원문: "각 그 배당절차에서 피담보채권을 전부 변제받고" -/
  f4 : w.paid = some .whole
  /-- [s9] 원문: "이 사건 제2 내지 5부동산에 대한 경매절차가 먼저 종료되어 각 그 배당절차에서 피담보채권을 전부 변제받고" -/
  f5 : w.paidBy = some .otherSurety

theorem holding (w : World) (hf : Findings w) : ¬ w.noRecourse → ¬ Discharged w := by
  exact not_discharged_of_otherSurety hf.f5

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .keun
    happened := fun c => if c = .ownAuction then some true else none
    commenced := some true
    paid := some .whole
    paidBy := some .otherSurety }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 93다25417-2 — hold-out(사후 검증)

법원의 결론: 후순위저당권자가 다른 부동산의 저당권에서 변제받을 수 있다
[s14] 원문: "위 물상보증인들에게 이전된 위 근저당권들에 대하여 물상대위를 할 수 있다"

이 판결이 스스로 세운 법리로 증명함: via_surety
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "각 1, 2, 3번공동근저당권설정등기를 경료하고" -/
  f1 : w.jointLien = some true
  /-- [s9] 원문: "이 사건 제2 내지 5부동산에 대한 경매절차가 먼저 종료되어" -/
  f2 : w.dist = some .sequential
  /-- [s14] 원문: "물상보증인인 위 소외 1, 소외 2, 소외 3" -/
  f3 : w.ownerA = some .surety
  /-- [s9] 원문: "각각 원고, 소외 1, 같은 소외 2, 같은 소외 3 소유의 판시 별지목록 제1, 2, 4, 5기재 부동산" -/
  f4 : w.ownerB = some .surety
  /-- [s9] 원문: "각각 원고, 소외 1, 같은 소외 2, 같은 소외 3 소유의 판시 별지목록 제1, 2, 4, 5기재 부동산" -/
  f5 : w.sameSurety = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "각 자기의 책임분담액을 초과하는 금액(그 구체적인 액수는 이 사건 제1부동산이 경매되어야 확정될 것이다)의 한도에서" -/
  a1 : w.overShare

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ w.noRecourse → ViaSurety w := by
  exact fun hn => ⟨hf.f1, hf.f2, hf.f3, hn, Or.inr ⟨hf.f4, hf.f5, ha.a1⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    jointLien := some true
    dist := some .sequential
    ownerA := some .surety
    ownerB := some .surety
    sameSurety := some false
    overShare := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 93다25417-3 — hold-out(사후 검증)

법원의 결론: 후순위저당권자가 다른 부동산의 저당권을 대위할 수 없다
[s14] 원문: "이 사건 제3부동산에 설정되어 있는 저당권은 민법 제368조 제2항이 적용되지 아니하므로 소멸하였다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "각 1, 2, 3번공동근저당권설정등기를 경료하고" -/
  f1 : w.jointLien = some true
  /-- [s9] 원문: "이 사건 제2 내지 5부동산에 대한 경매절차가 먼저 종료되어" -/
  f2 : w.dist = some .sequential
  /-- [s14] 원문: "채무자 소유의 이 사건 제3부동산" -/
  f3 : w.ownerA = some .debtor
  /-- [s9] 원문: "각각 원고, 소외 1, 같은 소외 2, 같은 소외 3 소유의 판시 별지목록 제1, 2, 4, 5기재 부동산" -/
  f4 : w.ownerB = some .surety

theorem holding (w : World) (hf : Findings w) : ¬ JuniorReachesOther w := by
  exact not_reaches_of_debtor_surety hf.f3 hf.f4

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    jointLien := some true
    dist := some .sequential
    ownerA := some .debtor
    ownerB := some .surety }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.Mortgage.Cases.C93Da25417
