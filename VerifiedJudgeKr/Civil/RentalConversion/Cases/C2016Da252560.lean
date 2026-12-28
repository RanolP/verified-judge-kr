import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2021-09-30 선고 2016다252560 (소유권이전등기등)

원문: precedent-kr `민사/대법원/대법원_2021-09-30_2016다252560.md` (sha256 `a20c0f48c7410b7a…`).
문장 대장: `docs/rent21/ledger/2016다252560.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2016Da252560

namespace I1

/-!
## 쟁점 2016다252560-1 — 보정용

법원의 결론: 우선 분양전환 대상자다
[s26] 원문: "따라서 유주택자인 임차인들에게도 우선분양전환권이 있다"

**미증명** (no_facts): 원고 1·5가 분양전환 당시 그 주택에 거주했다는 인정(residesAtConv)이 판결문에 없다. 또 임대사업자의 부도 등에 해당하는지가 이 쟁점에서 다툰 점("임대사업자의 부도 등"의 의미와 요건)이라, 이자 연체 구절(s25)을 landlordDefault로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "공공건설임대주택인 이 사건 임대사업아파트를 건설하여" -/
  f1 : w.publicBuilt = some true
  /-- [s15] 원문: "임대의무기간 5년의" -/
  f2 : w.dutyYears = some 5

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true
    dutyYears := some 5 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2016다252560-2 — 보정용

법원의 결론: 우선 분양전환 대상자가 아니다
[s31] 원문: "원고 2는 우선분양전환권이 없다"

**미증명** (other): 순환: 장인이 거주하게 한 것이 임차인의 거주에 해당하는지(임차인 본인이나 동거하던 세대원의 거주인지, 금지된 전대인지)가 다툰 점이라 resided·residesAtConv = some false를 전제로 받을 수 없다. 전대 금지(옛 제19조)를 어긴 임차인의 자격은 규칙에도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "공공건설임대주택인 이 사건 임대사업아파트를 건설하여" -/
  f1 : w.publicBuilt = some true
  /-- [s15] 원문: "임대의무기간 5년의" -/
  f2 : w.dutyYears = some 5

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true
    dutyYears := some 5 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2016다252560-3 — 보정용

법원의 결론: 우선 분양전환권이 소멸하지 않았다
[s40] 원문: "위 원고들의 우선분양전환권이 소멸하였다고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: lapse_from_notice
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s38] 원문: "2011. 12. 2. 비로소 분양전환승인이 되었다" -/
  f1 : w.approvalDate = some 20111202
  /-- [s39] 원문: "2011. 12. 28.과 같은 달 30일 위 원고들 임차 세대에 관하여 피고 4, 피고 8과 각각 분양전환계약을 체결하고" -/
  f2 : w.saleDate = some 20111228

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s82] 원문: "이 사건에는 위와 같이 개정된 법률이 적용되므로" -/
  a1 : Governs w .act2008

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Governs w .act2008 ∧ ¬ Lapsed w := by
  refine ⟨ha.a1, not_lapsed_of_early w ha.a1 hf.f1 hf.f2 ?_⟩
  intro n h
  simp only [addMonths, Date] at *
  omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    approvalDate := some 20111202
    saleDate := some 20111228
    citedLaw := some .act2008 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base, Governs]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2016다252560-4 — 보정용

법원의 결론: 우선 분양전환권이 소멸하지 않았다
[s40] 원문: "위 원고들의 우선분양전환권이 소멸하였다고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: lapse_from_notice
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s38] 원문: "2011. 12. 2. 비로소 분양전환승인이 되었다" -/
  f1 : w.approvalDate = some 20111202
  /-- [s39] 원문: "2011. 12. 28.과 같은 달 30일 위 원고들 임차 세대에 관하여 피고 4, 피고 8과 각각 분양전환계약을 체결하고" -/
  f2 : w.saleDate = some 20111230

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s82] 원문: "이 사건에는 위와 같이 개정된 법률이 적용되므로" -/
  a1 : Governs w .act2008

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Governs w .act2008 ∧ ¬ Lapsed w := by
  refine ⟨ha.a1, not_lapsed_of_early w ha.a1 hf.f1 hf.f2 ?_⟩
  intro n h
  simp only [addMonths, Date] at *
  omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    approvalDate := some 20111202
    saleDate := some 20111230
    citedLaw := some .act2008 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base, Governs]

#assert_no_extra_axioms consistent

end I4

namespace I5

/-!
## 쟁점 2016다252560-5 — 보정용

법원의 결론: 매각(분양전환) 계약이 무효다
[s85] 원문: "피고 반석주택이 위 피고들과 체결한 각 분양전환계약은 강행규정인 구 임대주택법 제21조 제1항, 제2항에 반하여 무효이다"

이 판결이 스스로 세운 법리로 증명함: breach_void
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s85] 원문: "피고 반석주택이 피고 2 등과 분양계약을 체결한 세대에는 우선분양전환권이 있는 임차인들이 있으므로" -/
  f1 : w.soldToThird = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s82] 원문: "이 사건에는 위와 같이 개정된 법률이 적용되므로" -/
  a1 : Governs w .act2008
  /-- [s85] 원문: "우선분양전환권이 있는 임차인들이 있으므로" -/
  a2 : Eligible w
  /-- [s85] 원문: "우선분양전환권이 있는 임차인들이 있으므로" -/
  a3 : ¬ Lapsed w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : BreachVoid w := by
  exact ⟨ha.a2, hf.f1, ha.a3, Or.inl ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true
    residesAtConv := some true
    landlordDefault := some true
    citedLaw := some .act2008
    soldToThird := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨by simp [model, World.base]⟩, ⟨by simp [Governs, model, World.base], ⟨by simp [model, World.base], Or.inr (Or.inl ⟨by simp [model, World.base], by simp [model, World.base], by simp [TenancyOk, model, World.base], Or.inl (by simp [Governs, model, World.base])⟩)⟩, ?_⟩⟩
  rintro ⟨L, n, s, -, -, hn, -⟩
  simp [model, World.base] at hn

#assert_no_extra_axioms consistent

end I5

end VJK.Civil.RentalConversion.Cases.C2016Da252560
