import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2017-12-13 선고 2015두1984 (법인세징수처분및증권거래세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-12-13_2015두1984.md` (sha256 `ba877e6f32a7fcde…`).
문장 대장: `docs/cit93/ledger/2015두1984.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2015Du1984

namespace I1

/-!
## 쟁점 2015두1984-1 — 검증용(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하다
[s24] 원문: "원심이 같은 취지에서"

이 판결이 스스로 세운 법리로 증명함: merger_transfer
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "원고에게 이 사건 주식의 이전이 내국법인이 발행한 유가증권의 양도에 해당한다는 이유로" -/
  f1 : w.asserted = .securities
  /-- [s20] 원문: "주식회사 한국약품의 상장주식" -/
  f2 : w.krShares = true
  /-- [s20] 원문: "피합병법인이 보유하던 주식회사 한국약품의 상장주식 5,800,000주" -/
  f3 : w.transfer = .merger
  /-- [s20] 원문: "원고에게 이전되었고" -/
  f4 : w.marketTrade = some false

theorem holding (w : World) (hf : Findings w) : Source .territorial w := by
  simp only [Source, hf.f1, SecuritiesSource]
  exact ⟨Or.inl hf.f2, by simp [hf.f3], Or.inl hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .securities
    krShares := true
    transfer := .merger
    marketTrade := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C2015Du1984
