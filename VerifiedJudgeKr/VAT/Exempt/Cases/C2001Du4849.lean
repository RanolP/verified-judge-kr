import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 2002-11-08 선고 2001두4849 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-11-08_2001두4849.md` (sha256 `35f66a99c29060fd…`).
문장 대장: `docs/vat26/ledger/2001두4849.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C2001Du4849

namespace I2

/-!
## 쟁점 2001두4849-2 — 보정용

법원의 결론: 면세 대상이 아니다
[s13] 원문: "의료보건용역에 필수적으로 부수되는 재화 등을 공급한 것이라고 보기는 어렵다"

이 판결이 스스로 세운 법리로 증명함: incidentalOwnMain
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "의료보건용역을 제공하는 진주의료원과는 독립하여 자신의 계산하에 그 구내식당을 임차한 다음" -/
  f1 : w.suppliesMain = false

theorem holding (w : World) (hf : Findings w) : ¬ IncidentalExempt w := by
  simp [IncidentalExempt, Incidental, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.Exempt.Cases.C2001Du4849
