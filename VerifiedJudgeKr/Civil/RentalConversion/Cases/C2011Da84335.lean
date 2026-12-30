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

**미증명** (no_facts): 계속 거주했다는 구절이 없다. 제21조 제2항의 거주하는 임차인은 분양전환 당시까지 본인이나 동거하던 세대원이 계속 거주한 임차인인데(2016다252560 s30), 이 판결은 '분양전환 당시 이 사건 아파트에 거주하는 임차인에 속하는'(s34)이라고만 했다. 계속 거주했다면 주택을 소유했어도 자격이 있다는 데까지 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s33] 원문: "국민주택기금의 지원을 받아 827세대의 아파트를 건설한 사실" -/
  f1 : w.publicBuilt = some true
  /-- [s33] 원문: "평창토건은 2006. 12. 26. 부도를 내고 2008. 4. 25. 파산선고를 받았으나" -/
  f2 : w.landlordDefault = some true
  /-- [s33] 원문: "일부 세대를 ‘주택공급에 관한 규칙’이 정한 선착순의 방법에 따라 유주택 임차인들로 충원한 사실" -/
  f3 : w.route = some .firstCome
  /-- [s33] 원문: "2009. 1. 30. 평창토건에 대하여 승인된 분양전환가격에 따라 해당 아파트를 매도할 것을 청구한 사실" -/
  f4 : w.basis = some (.dated 20090130)

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.residesAtConv = some true → w.resided = some true → Eligible w := by
  intro hr hc
  have hg : Governs w .act2008 := by simp [Governs, basisLaw, lawAt, hf.f4]
  exact ⟨hf.f1, Or.inl ⟨hf.f2, hr, by simp [hc], by simp [TenancyOk, hf.f3], Or.inl hg⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true
    landlordDefault := some true
    route := some .firstCome
    basis := some (.dated 20090130) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2011다84335-2 — 검증용(사후 검증)

법원의 결론: 매도청구권이 있다
[s34] 원문: "이러한 원고들이 법 제5항, 제8항이 정한 절차에 따라 직접 분양전환승인을 받아 매도청구권을 행사한 이상"

**미증명** (no_facts): 승인 뒤 임대사업자가 정한 기간(이 판결이 인용한 제8항은 6개월, s23) 이상 응하지 않았다는 구절이 없다. 분양전환 요구에 응하지 않았다는 구절(s33)은 승인 전의 일이다. 원고들이 계속 거주했다는 구절도 없다(쟁점 1). 그 사실들이 있으면 매도청구권이 선다는 데까지 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s33] 원문: "국민주택기금의 지원을 받아 827세대의 아파트를 건설한 사실" -/
  f1 : w.publicBuilt = some true
  /-- [s33] 원문: "평창토건은 2006. 12. 26. 부도를 내고 2008. 4. 25. 파산선고를 받았으나" -/
  f2 : w.landlordDefault = some true
  /-- [s33] 원문: "일부 세대를 ‘주택공급에 관한 규칙’이 정한 선착순의 방법에 따라 유주택 임차인들로 충원한 사실" -/
  f3 : w.route = some .firstCome
  /-- [s33] 원문: "2009. 1. 30. 평창토건에 대하여 승인된 분양전환가격에 따라 해당 아파트를 매도할 것을 청구한 사실" -/
  f4 : w.basis = some (.dated 20090130)
  /-- [s33] 원문: "이 사건 아파트 임차인대표회의가 2008. 7. 4. 울산 북구청장으로부터 직접 분양전환승인을 받은 사실" -/
  f5 : w.approvalByTenant = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.residesAtConv = some true → w.resided = some true → w.landlordDeclined = some true → SellClaim w := by
  intro hr hc hd
  have hg : Governs w .act2008 := by simp [Governs, basisLaw, lawAt, hf.f4]
  exact ⟨Or.inl hg, ⟨hf.f1, Or.inl ⟨hf.f2, hr, by simp [hc], by simp [TenancyOk, hf.f3], Or.inl hg⟩⟩, hf.f5, hd⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true
    landlordDefault := some true
    route := some .firstCome
    basis := some (.dated 20090130)
    approvalByTenant := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.RentalConversion.Cases.C2011Da84335
