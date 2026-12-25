import VerifiedJudgeKr.VAT.ZeroRate.Rules

/-!
# 대법원 2010-04-15 선고 2007두19294 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-04-15_2007두19294.md` (sha256 `74f5dd932ce6f1b5…`).
문장 대장: `docs/vat21/ledger/2007두19294.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.ZeroRate.Cases.C2007Du19294

namespace I1

/-!
## 쟁점 2007두19294-1 — 보정용

법원의 결론: 영세율을 적용한다(과세관행으로 보호하는 경우 포함)
[s12] 원문: "영세율이 적용되어 온 과세관행에 포섭될 수 있다고 본 결론은 정당한 것으로 수긍할 수 있다"

**미증명** (rule_gap): 다툼은 제3자에게 용역을 제공하고 상계로 대금을 받은 이 거래가 비과세관행에 들어가는지다. 증명하던 목표는 관행의 세 요소 판단을 전제로 받아 그대로 묶은 것이고, 이 거래가 그 관행의 범위에 드는지는 규칙에 없다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "원고에 대하여도 지속적으로 영세율 적용대상 거래로 보아 과세하지 아니하였으며" -/
  a1 : w.longNonTax
  /-- [s11] 원문: "영세율을 적용한다는 의사를 대외에 표시하여 왔고" -/
  a2 : w.intentShown
  /-- [s11] 원문: "일반납세자에게도 정당한 것으로 이의 없이 받아들여져" -/
  a3 : w.generallyAccepted

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    longNonTax := True
    intentShown := True
    generallyAccepted := True }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.ZeroRate.Cases.C2007Du19294
