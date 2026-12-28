import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2018-06-28 선고 2017다250127 (청구이의)

원문: precedent-kr `민사/대법원/대법원_2018-06-28_2017다250127.md` (sha256 `b076fe5dcf04e87d…`).
문장 대장: `docs/rent21/ledger/2017다250127.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2017Da250127

namespace I1

/-!
## 쟁점 2017다250127-1 — 검증용(사후 검증)

법원의 결론: 우선 분양전환 대상자가 아니다
[s21] 원문: "구 임대주택법 제21조 제1항에 따라 우선분양전환권을 가지는 임차인에 해당하지 아니하므로"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이 사건 아파트는 국민주택기금의 자금을 지원받아 건설된 건설임대주택으로" -/
  f1 : w.publicBuilt = some true
  /-- [s19] 원문: "2015. 11. 12. 피고와 사이에 분양대금을 9,900만 원으로 하여 이 사건 아파트에 관한 일반분양계약을 체결하였다" -/
  f2 : w.basis = some (.dated 20151112)
  /-- [s17] 원문: "피고는 제3자에게 이 사건 아파트를 전대한 후 2014. 12. 3.에 비로소 이 사건 아파트에 주민등록을 하고 입주하는 등" -/
  f3 : w.resided = some false

theorem holding (w : World) (hf : Findings w) : ¬ HomelessTrack w := by
  have hg : Governs w .act2008 := by simp [Governs, basisLaw, lawAt, hf.f2]
  rintro ⟨L, hL, -, -, hc | hd | hx⟩
  · have := hc.1; simp [hf.f3] at this
  · have := hd.1; simp [hf.f3] at this
  · cases governs_unique w hL hg
    have := hx.2.1; simp [hf.f3] at this

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true
    basis := some (.dated 20151112)
    resided := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017다250127-2 — 검증용(사후 검증)

법원의 결론: 산정기준 초과를 이유로 무효가 되지 않는다
[s22] 원문: "피고는 원고에 대하여 구 임대주택법에서 정한 분양전환가격 산정기준의 준수를 요구할 수 없다는 이유로"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "2015. 11. 12. 피고와 사이에 분양대금을 9,900만 원으로 하여 이 사건 아파트에 관한 일반분양계약을 체결하였다" -/
  f1 : w.basis = some (.dated 20151112)
  /-- [s19] 원문: "피고가 우선분양전환권이 있는 임차인이 아니라는 이유로 2015. 11. 12. 피고와 사이에 분양대금을 9,900만 원으로 하여 이 사건 아파트에 관한 일반분양계약을 체결하였다" -/
  f2 : w.priorityBuyer = some false
  /-- [s19] 원문: "원고는 2015. 11. 10. 이 사건 아파트에 관하여 관할관청으로부터 분양전환승인을 받은 다음" -/
  f3 : w.approvalDate = some 20151110
  /-- [s19] 원문: "2015. 11. 12. 피고와 사이에 분양대금을 9,900만 원으로 하여 이 사건 아파트에 관한 일반분양계약을 체결하였다" -/
  f4 : w.saleDate = some 20151112

theorem holding (w : World) (hf : Findings w) : ¬ ExcessVoid w := by
  have hg : Governs w .act2008 := by simp [Governs, basisLaw, lawAt, hf.f1]
  have hl : ¬ Lapsed w := by
    refine not_lapsed_of_early w hg hf.f3 hf.f4 ?_
    intro n hn
    simp only [addMonths, Date] at *
    omega
  have hr := not_regulated_of_nonpriority w hf.f2 (fun h => hl h.2.2.2.2.1)
  rintro (⟨hc, -⟩ | ⟨⟨ht, -⟩ | hn, -⟩)
  · exact hr (Or.inl hc)
  · exact hr (Or.inr ht)
  · exact absurd (governs_unique w hg hn.1) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some (.dated 20151112)
    priorityBuyer := some false
    approvalDate := some 20151110
    saleDate := some 20151112 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.RentalConversion.Cases.C2017Da250127
