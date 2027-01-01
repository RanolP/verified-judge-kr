import VerifiedJudgeKr.VAT.ZeroRate.Rules

/-!
# 대법원 2001-03-13 선고 99두9247 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-03-13_99두9247.md` (sha256 `6a4a84487474339e…`).
문장 대장: `docs/vat21/ledger/99두9247.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.ZeroRate.Cases.C99Du9247

namespace I1

/-!
## 쟁점 99두9247-1 — 보정용

법원의 결론: 영세율을 적용하지 않는다
[s8] 원문: "국내반입조건부인지 여부에 관계없이 영세율 적용대상 과세거래로 볼 수 없고"

이 판결이 스스로 세운 법리로 증명함: processing_export
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고가 임가공을 목적으로 이 사건 원단을 수출하여" -/
  f1 : w.outbound = some .processing
  /-- [m1] 원문: "구 부가가치세법시행령(1999. 12. 31. 대통령령 제16661호로 개정되기 전의 것) 제24조 제1항" -/
  f2 : w.decreeBefore = some 16661

theorem holding (w : World) (hf : Findings w) : ¬ ExportSupply w := by
  simp [ExportSupply, BeforeProcessingRule, hf.f1, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    outbound := some .processing
    decreeBefore := some 16661 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.ZeroRate.Cases.C99Du9247
