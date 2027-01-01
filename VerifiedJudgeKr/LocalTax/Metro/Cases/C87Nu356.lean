import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1987-08-25 선고 87누356 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-08-25_87누356.md` (sha256 `859946272900b092…`).
문장 대장: `docs/metro13/ledger/87누356.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C87Nu356

namespace I1

/-!
## 쟁점 87누356-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s10] 원문: "같은법시행령 제102조 제2항의 규정에 비추어 원심의 판단은 옳게 수긍이 가고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (12개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "지방세법 제138조 제1항 제3호" -/
  f1 : w.basis = .metroCorp
  /-- [s8] 원문: "피고가 등록세의 중과세율을 적용하여 이 사건 과세처분을 한 것" -/
  f2 : w.tax = .registration
  /-- [s8] 원문: "서울 중구 주교동 19의 1에 본점을 두고 업무를 처리하다가 1979.3.12 본점을 경기 포천으로 이전하면서 그 후에도 계속 종래의 본점자리에 서울사무소를 두고 회사업무를 처리하던중" -/
  f3 : w.eventKind = .branch
  /-- [s8] 원문: "서울 중구 주교동 19의 1에 본점을 두고 업무를 처리하다가 1979.3.12 본점을 경기 포천으로 이전하면서 그 후에도 계속 종래의 본점자리에 서울사무소를 두고 회사업무를 처리하던중" -/
  f5 : w.eventPlace = some .seoul
  /-- [s8] 원문: "1984.3.7 서울 중구 충무로 4가 2의 22에 이 사건 대지와 건물을 취득하여 그 등기를 마치고" -/
  f6 : w.propPlace = some .seoul
  /-- [s8] 원문: "1984.3.7 서울 중구 충무로 4가 2의 22에 이 사건 대지와 건물을 취득하여 그 등기를 마치고" -/
  f7 : w.acqDate = some 19840307
  /-- [s8] 원문: "1984.3.7 서울 중구 충무로 4가 2의 22에 이 사건 대지와 건물을 취득하여 그 등기를 마치고" -/
  f8 : w.regDate = some 19840307
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f10 : w.branchIsMovedHq = none
  /-- [s8] 원문: "1979.3.12 본점을 경기 포천으로 이전하면서 그 후에도 계속 종래의 본점자리에 서울사무소를 두고 회사업무를 처리하던중" -/
  f11 : w.officeFacts = some .staffed
  /-- [s8] 원문: "이 사건 대지와 건물을 취득하여 그 등기를 마치고 서울사무소를 옮겨 이곳을 사업장으로 하여" -/
  f12 : w.usePurpose = some .ownOffice
  /-- [s8] 원문: "1979.3.12 본점을 경기 포천으로 이전하면서 그 후에도 계속 종래의 본점자리에 서울사무소를 두고" -/
  f13 : w.branchFirstDate = some 19790312

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "그날 서울의 본점자리에 서울지점 또는 분사무소를 설치하였다고 보아야 할 것이고" -/
  a1 : w.eventDate = some 19790312

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Heavy w := by
  have ht : taxDate w = some 19840307 := by simp [taxDate, hf.f2, hf.f8]
  simp only [Heavy, hf.f1]
  refine ⟨?_, ⟨.seoul, hf.f6, by simp [InMetro], fun _ => rfl⟩, ?_⟩
  · simp only [TriggerMet, hf.f3]
    refine ⟨⟨.seoul, hf.f5, by simp [InMetro]⟩, ⟨by simp [hf.f11], Or.inr (Or.inr ⟨Or.inr ⟨19840307, ht, by decide⟩, fun e he => ?_⟩)⟩, by simp [MovedHqNotBranch, hf.f10], by simp [MovedBranchNotNew, hf.f13, hf.f7]⟩
    rw [ha.a1] at he
    cases he
    decide
  · exact Or.inl (Or.inr (Or.inr (Or.inl ⟨⟨hf.f1, hf.f2⟩, Or.inr ⟨19840307, ht, by decide⟩, ⟨by simp [decreeHas, hf.f9], Or.inl ⟨19840307, ht, by decide⟩⟩, ⟨19790312, 19840307, ha.a1, hf.f7, by decide, by decide⟩, by simp [hf.f12, UseQualifies]⟩)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    eventKind := .branch
    eventDate := some 19790312
    eventPlace := some .seoul
    propPlace := some .seoul
    acqDate := some 19840307
    regDate := some 19840307
    officeFacts := some .staffed
    usePurpose := some .ownOffice
    branchFirstDate := some 19790312 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C87Nu356
