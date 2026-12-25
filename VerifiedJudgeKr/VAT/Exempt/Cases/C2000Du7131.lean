import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 2001-03-15 선고 2000두7131 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-03-15_2000두7131.md` (sha256 `4a50b267bd72c481…`).
문장 대장: `docs/vat26/ledger/2000두7131.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C2000Du7131

namespace I1

/-!
## 쟁점 2000두7131-1 — 보정용

법원의 결론: 면세 대상이 아니다
[s8] 원문: "중간수집판매상의 공급 단계에서까지 그 밀기울의 공급에 관한 부가가치세가 면세된다고 볼 수는 없다"

이 판결이 스스로 세운 법리로 증명함: incidentalOwnMain
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "밀기울을 면세로 공급받아 이를 다시 제3자에게 전매하는 중간수집판매상" -/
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

end I1

end VJK.VAT.Exempt.Cases.C2000Du7131
