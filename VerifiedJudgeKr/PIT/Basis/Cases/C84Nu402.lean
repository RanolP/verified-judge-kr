import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1984-10-10 선고 84누402 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-10-10_84누402.md` (sha256 `bae493df3ace7699…`).
문장 대장: `docs/pit96/ledger/84누402.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C84Nu402

namespace I1

/-!
## 쟁점 84누402-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s15] 원문: "피고가 위 토지의 취득가액이 불분명한 경우로 보아 기준시가에 따라 그 취득가액을 산정하여 세액을 산출부과한 이 사건 처분을 위법하다고 판단한 조치는 위에서 본 법리에 따른 것으로서 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법 (1980.12.13 법률 제3271호로 개정되기 전의 것) 제45조" -/
  f1 : w.lawBefore = some 3271
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.transferDate = none
  /-- [s15] 원문: "원고가 위 토지를 증여받아 취득한 1977.3.10" -/
  f3 : w.acqMode = some .gift
  /-- [s17] 원문: "원고가 이 사건 토지 도합 80평을 취득한 후, 소외 서부흥업주식회사에 금 8,000,000원에 매도하였고" -/
  f4 : ∃ p, w.transferPrice = some p
  /-- [s15] 원문: "취득가액이 불분명한 경우로 보아 기준시가에 따라 그 취득가액을 산정하여 세액을 산출부과한 이 사건 처분" -/
  f5 : w.acqUsed = some .standard

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "도합 금 3,120,000원 상당이라 봄이 상당하다" -/
  a1 : w.normalAcqValue = some 3120000

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : AcqStdWrong w := by
  exact ⟨by simp [OldActualEra, LawLacks, Lacks, hf.f2, hf.f1], Or.inr hf.f3, Or.inl ⟨_, ha.a1⟩, hf.f4, hf.f5⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 3271
    acqMode := some .gift
    transferPrice := some 2400000
    acqUsed := some .standard
    normalAcqValue := some 3120000 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C84Nu402
