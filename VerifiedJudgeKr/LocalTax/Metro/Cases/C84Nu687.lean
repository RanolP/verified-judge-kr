import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1985-04-23 선고 84누687 (등록세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-04-23_84누687.md` (sha256 `4fd785a2cd5d7438…`).
문장 대장: `docs/metro13/ledger/84누687.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C84Nu687

namespace I1

/-!
## 쟁점 84누687-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s14] 원문: "지방세법상 중과세의 대상이 되는 것임이 명백하다 할 것이므로"

이 판결이 스스로 세운 법리로 증명함: branch_office_meaning, lease_property_use
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (16개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s13] 원문: "위 지방세법 제138조 제1항 제3호에 관한 이와 같은 해석" -/
  f4 : w.basis = .metroCorp
  /-- [s13] 원문: "위 지방세법 제138조 제1항 제3호에 관한 이와 같은 해석" -/
  f5 : w.tax = .registration
  /-- [s14] 원문: "원고회사가 1978.7.23 서울사무소를 설치한 후" -/
  f6 : w.eventKind = .branch
  /-- [s14] 원문: "원고회사가 1978.7.23 서울사무소를 설치한 후" -/
  f7 : w.eventDate = some 19780723
  /-- [s11] 원문: "1978.7.23 이래 서울특별시 중구 충무로 3가 60의 1 소재 극동빌딩에 본점의 영업부, 무역부, 경리부의 일부와 관계 임원실을 수용 배치시킨 서울사무소를 두고 운영하여 오다가" -/
  f8 : w.eventPlace = some .seoul
  /-- [s11] 원문: "1982.2.18 서울특별시 중구 장충동 1가 57의 9대 126평 3홉과 그 지상 5층 건물 연건평 378평 2작을 금 430,000,000원에 취득하여" -/
  f9 : w.propPlace = some .seoul
  /-- [s14] 원문: "1982.2.25에 그 취득등기를 마친" -/
  f10 : w.regDate = some 19820225
  /-- [s11] 원문: "1982.2.18 서울특별시 중구 장충동 1가 57의 9대 126평 3홉과 그 지상 5층 건물 연건평 378평 2작을 금 430,000,000원에 취득하여" -/
  f11 : w.acqDate = some 19820218
  /-- [s11] 원문: "1982.5.1 남산세무서장으로부터 원고회사 서울사무소장 명의로 사업장 소재지를 이 사건 부동산 소재지로 표기하여 부동산임대업을 목적으로 한 사업자등록증을 교부받고" -/
  f12 : w.branchRegistered = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f13 : w.branchIsMovedHq = none
  /-- [s11] 원문: "서울특별시 중구 충무로 3가 60의 1 소재 극동빌딩에 본점의 영업부, 무역부, 경리부의 일부와 관계 임원실을 수용 배치시킨 서울사무소를 두고 운영하여 오다가" -/
  f14 : w.officeFacts = some .staffed
  /-- [s11] 원문: "같은 건물의 4층과 5층에 위 서울사무소를 이사 입주시키고 1982.5.1 남산세무서장으로부터 원고회사 서울사무소장 명의로 사업장 소재지를 이 사건 부동산 소재지로 표기하여 부동산임대업을 목적으로 한 사업자등록증을 교부받고 위 건물의 1,2,3 각 층을 임대하였다" -/
  f15 : w.usePurpose = some .officeAndLease
  /-- [s11] 원문: "1978.7.23 이래 서울특별시 중구 충무로 3가 60의 1 소재 극동빌딩에" -/
  f16 : w.branchFirstDate = some 19780723

theorem holding (w : World) (hf : Findings w) : Heavy w := by
  have ht : taxDate w = some 19820225 := by simp [taxDate, hf.f5, hf.f10]
  simp only [Heavy, hf.f4]
  refine ⟨?_, ?_, ?_⟩
  · simp only [TriggerMet, hf.f6]
    refine ⟨⟨.seoul, hf.f8, by simp [InMetro]⟩, ⟨by simp [hf.f14], Or.inr (Or.inr ⟨Or.inr ⟨19820225, ht, by decide⟩, fun e he => ?_⟩)⟩, by simp [MovedHqNotBranch, hf.f13], by simp [MovedBranchNotNew, hf.f16, hf.f11]⟩
    rw [hf.f7] at he
    cases he
    decide
  · exact ⟨.seoul, hf.f9, by simp [InMetro], fun _ => rfl⟩
  · exact Or.inl (Or.inr (Or.inr (Or.inl ⟨⟨hf.f4, hf.f5⟩, Or.inr ⟨19820225, ht, by decide⟩, ⟨by simp [decreeHas, hf.f2], Or.inl ⟨19820225, ht, by decide⟩⟩, ⟨19780723, 19820218, hf.f7, hf.f11, by decide, by decide⟩, by simp [hf.f15, UseQualifies]⟩)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    eventKind := .branch
    eventDate := some 19780723
    eventPlace := some .seoul
    propPlace := some .seoul
    regDate := some 19820225
    acqDate := some 19820218
    branchRegistered := some true
    officeFacts := some .staffed
    usePurpose := some .officeAndLease
    branchFirstDate := some 19780723 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C84Nu687
