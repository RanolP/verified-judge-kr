import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1985-02-08 선고 84누410 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-02-08_84누410.md` (sha256 `eed1a94f429e625c…`).
문장 대장: `docs/pit96/ledger/84누410.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C84Nu410

namespace I1

/-!
## 쟁점 84누410-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s25] 원문: "실지거래가액을 확인하고서도 기준시가에 의하여 그 양도차익을 1,744,672원으로 보고 이에 대하여 한 양도소득세의 부과처분을 적법하다고 한 조치는 위 소득세법에 있어서의 양도 차익산정에 관한 법리를 오해하고 심리를 다하지 아니한 위법을 범하였다고 할 것이니"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (12개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "1982.1.4 소외 권 숙현에게 대금 9,200,000원에 양도하였음에도" -/
  f1 : w.transferDate = some 19820104
  /-- [s8] 원문: "1982.1.4 소외 권 숙현에게 대금 9,200,000원에 양도하였음에도" -/
  f2 : w.transferPrice = some 9200000
  /-- [s8] 원문: "소외 장옥기로부터 대금 10,800,000원에 매수하였다가" -/
  f3 : w.acqPrice = some 10800000
  /-- [s8] 원문: "자산양도차익예정신고나 과세표준확정신고를 하지 아니한 사실" -/
  f4 : w.prelim = .none
  /-- [s8] 원문: "자산양도차익예정신고나 과세표준확정신고를 하지 아니한 사실" -/
  f5 : w.final = .none
  /-- [s25] 원문: "기준시가에 의하여 그 양도차익을 1,744,672원으로 보고 이에 대하여 한 양도소득세의 부과처분" -/
  f6 : w.assessed = .standard
  /-- [s12] 원문: "기준시가에 의하여 산출한 양도차익 1,744,672원" -/
  f7 : w.standardGain = some 1744672
  /-- [s25] 원문: "이 사건 대지 및 건물" -/
  f8 : w.asset = .realty
  /-- [s8] 원문: "소외 장옥기로부터 대금 10,800,000원에 매수하였다가" -/
  f9 : w.acquiredFrom = .individual
  /-- [s8] 원문: "소외 권 숙현에게 대금 9,200,000원에 양도" -/
  f10 : w.transferredTo = .individual
  /-- [m2] 원문: "구 소득세법(1980.12.13 법률 제3271호) 제23조" -/
  f11 : w.lawAsOf = some 3271
  /-- [m4] 원문: "구 소득세법시행령(1980.12.31 대통령령 제10120호) 제170조" -/
  f12 : w.decreeAsOf = some 10120

theorem holding (w : World) (hf : Findings w) : Unlawful w := by
  simp only [Unlawful, hf.f6]
  refine Or.inl ⟨Or.inl ?_, ⟨_, hf.f2⟩, ⟨_, hf.f3⟩⟩
  simp [OldActualEra, LawLacks, Lacks, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19820104
    transferPrice := some 9200000
    acqPrice := some 10800000
    standardGain := some 1744672
    lawAsOf := some 3271
    decreeAsOf := some 10120 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C84Nu410
