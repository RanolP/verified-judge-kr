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
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (13개) -/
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

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "위 원고회사의 서울사무소는 원고회사의 분사무소에 해당한다고 풀이할 것이며" -/
  a1 : w.branchSubstance
  /-- [s14] 원문: "원고회사의 계속적이고 고정적으로 직접 그 업무에 사용되는 고정재산적 성질을 가진 부동산" -/
  a2 : w.ownUse

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Heavy w := by
  have ht : taxDate w = some 19820225 := by simp [taxDate, hf.f5, hf.f10]
  simp only [Heavy, hf.f4]
  refine ⟨?_, ?_, ?_⟩
  · simp only [TriggerMet, hf.f6]
    exact ⟨⟨.seoul, hf.f8, by simp [InMetro]⟩, ⟨ha.a1, Or.inr (Or.inr (Or.inr ⟨19820225, ht, by decide⟩))⟩, by simp [MovedHqWithinMetro, hf.f13]⟩
  · exact ⟨.seoul, hf.f9, by simp [InMetro], fun _ => rfl⟩
  · exact Or.inl (Or.inr (Or.inr (Or.inl ⟨⟨hf.f4, hf.f5⟩, Or.inr ⟨19820225, ht, by decide⟩, ⟨by simp [decreeHas, hf.f2], Or.inl ⟨19820225, ht, by decide⟩⟩, ⟨19780723, 19820218, hf.f7, hf.f11, by decide, by decide⟩, ha.a2⟩)))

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
    branchSubstance := True
    ownUse := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C84Nu687
