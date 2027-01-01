import VerifiedJudgeKr.Admin.TaxAction.Rules

/-!
# 대법원 1987-04-14 선고 83누112 (부가가치세환급거부처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-04-14_83누112.md` (sha256 `e9853e420e3c94d1…`).
문장 대장: `docs/adm19/ledger/83누112.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.TaxAction.Ledger.Cases.C83Nu112

namespace I1

/-!
## 쟁점 83누112-1 — hold-out(사후 검증)

법원의 결론: 그 행위(부분)는 항고소송의 대상이 된다
[s9] 원문: "원고는 피고를 상대로 하여 이러한 수정신고에 따른 환급거부처분의 취소를 구하는 소송을 제기할 수 있다"

이 판결이 스스로 세운 법리로 증명함: amended_return
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "피고의 환급거부결정" -/
  f1 : w.act = some .refusalReply
  /-- [s9] 원문: "환급하여 달라는 취지의 수정신고" -/
  f2 : w.request = some .refundAmendedReturn
  /-- [s9] 원문: "그 수정신고기간내에" -/
  f3 : w.withinAmendPeriod = some true
  /-- [s10] 원문: "피고의 환급거부결정" -/
  f4 : w.refused = some true
  /-- [s9] 원문: "부가가치세의 확정신고를 마친바 있는" -/
  f5 : w.tax = some .vat

theorem holding (w : World) (hf : Findings w) : Reviewable w := by
  exact .refundAmendedReturn .vat hf.f5 rfl hf.f1 hf.f2 hf.f3 hf.f4

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .refusalReply
    request := some .refundAmendedReturn
    withinAmendPeriod := some true
    refused := some true
    tax := some .vat }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.TaxAction.Ledger.Cases.C83Nu112
