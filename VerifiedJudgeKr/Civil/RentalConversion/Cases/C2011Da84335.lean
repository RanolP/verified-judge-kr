import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2012-11-29 선고 2011다84335 (소유권이전등기)

원문: precedent-kr `민사/대법원/대법원_2012-11-29_2011다84335.md` (sha256 `3f28b07d0b66b25c…`).
문장 대장: `docs/rent21/ledger/2011다84335.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2011Da84335

namespace I1

/-!
## 쟁점 2011다84335-1 — 검증용(사후 검증)

법원의 결론: 우선 분양전환 대상자다
[s34] 원문: "주택 소유 여부에 관계없이 법 제21조 제2항에 따라 해당 아파트를 우선 분양전환받을 권리가 있고"

**미증명** (no_facts): 판결은 법률 제8966호 제21조를 적용했지만, 규칙에서 그 법이 정해지려면 임대사업자가 시행 전에 분양전환계획서를 낸 일이 없고(oldPlanFiled) 2021. 3. 23.까지 미완료인 주택이 아니어야(pending2021) 한다. 두 가지를 말하는 구절이 없다. 이 두 가지만 있으면 부도 경로로 자격이 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s33] 원문: "국민주택기금의 지원을 받아 827세대의 아파트를 건설한 사실" -/
  f1 : w.publicBuilt = some true
  /-- [s33] 원문: "평창토건은 2006. 12. 26. 부도를 내고 2008. 4. 25. 파산선고를 받았으나" -/
  f2 : w.landlordDefault = some true
  /-- [s34] 원문: "그 분양전환 당시 이 사건 아파트에 거주하는 임차인에 속하는 원고들은" -/
  f3 : w.residesAtConv = some true
  /-- [s33] 원문: "일부 세대를 ‘주택공급에 관한 규칙’이 정한 선착순의 방법에 따라 유주택 임차인들로 충원한 사실" -/
  f4 : w.route = some .firstCome
  /-- [s33] 원문: "2009. 1. 30. 평창토건에 대하여 승인된 분양전환가격에 따라 해당 아파트를 매도할 것을 청구한 사실" -/
  f5 : w.convDate = some 20090130

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.oldPlanFiled ≠ some true → w.pending2021 ≠ some true → Eligible w := by
  intro ho hp
  have hg : Governs w .act2008 := by simp [Governs, hf.f5, lawAt, ho, hp]
  have he : Eligible w :=
    ⟨hf.f1, Or.inr (Or.inl ⟨hf.f2, hf.f3, by simp [TenancyOk, hf.f4], Or.inl hg⟩)⟩
  exact he

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true
    landlordDefault := some true
    residesAtConv := some true
    route := some .firstCome
    convDate := some 20090130 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2011다84335-2 — 검증용(사후 검증)

법원의 결론: 매도청구권이 있다
[s34] 원문: "이러한 원고들이 법 제5항, 제8항이 정한 절차에 따라 직접 분양전환승인을 받아 매도청구권을 행사한 이상"

**미증명** (no_facts): 승인 뒤 임대사업자가 4개월 이상 응하지 않았다(landlordDeclined4)는 구절이 없다. 분양전환 요구에 응하지 않았다는 구절(s33)은 승인 전의 일이다. 이 판결은 제8항의 기간을 6개월로 적었다(s23). 판결은 법률 제8966호 제21조를 적용했지만, 규칙에서 그 법이 정해지려면 임대사업자가 시행 전에 분양전환계획서를 낸 일이 없고(oldPlanFiled) 2021. 3. 23.까지 미완료인 주택이 아니어야(pending2021) 한다. 두 가지를 말하는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s33] 원문: "국민주택기금의 지원을 받아 827세대의 아파트를 건설한 사실" -/
  f1 : w.publicBuilt = some true
  /-- [s33] 원문: "평창토건은 2006. 12. 26. 부도를 내고 2008. 4. 25. 파산선고를 받았으나" -/
  f2 : w.landlordDefault = some true
  /-- [s34] 원문: "그 분양전환 당시 이 사건 아파트에 거주하는 임차인에 속하는 원고들은" -/
  f3 : w.residesAtConv = some true
  /-- [s33] 원문: "일부 세대를 ‘주택공급에 관한 규칙’이 정한 선착순의 방법에 따라 유주택 임차인들로 충원한 사실" -/
  f4 : w.route = some .firstCome
  /-- [s33] 원문: "2009. 1. 30. 평창토건에 대하여 승인된 분양전환가격에 따라 해당 아파트를 매도할 것을 청구한 사실" -/
  f5 : w.convDate = some 20090130
  /-- [s33] 원문: "이 사건 아파트 임차인대표회의가 2008. 7. 4. 울산 북구청장으로부터 직접 분양전환승인을 받은 사실" -/
  f6 : w.approvalByTenant = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.oldPlanFiled ≠ some true → w.pending2021 ≠ some true → w.landlordDeclined4 = some true → SellClaim w := by
  intro ho hp hd
  have hg : Governs w .act2008 := by simp [Governs, hf.f5, lawAt, ho, hp]
  have he : Eligible w :=
    ⟨hf.f1, Or.inr (Or.inl ⟨hf.f2, hf.f3, by simp [TenancyOk, hf.f4], Or.inl hg⟩)⟩
  exact ⟨hg, he, hf.f6, hd⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true
    landlordDefault := some true
    residesAtConv := some true
    route := some .firstCome
    convDate := some 20090130
    approvalByTenant := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.RentalConversion.Cases.C2011Da84335
