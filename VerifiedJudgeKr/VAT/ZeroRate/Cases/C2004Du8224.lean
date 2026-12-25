import VerifiedJudgeKr.VAT.ZeroRate.Rules

/-!
# 대법원 2005-02-18 선고 2004두8224 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-02-18_2004두8224.md` (sha256 `c82fc03753699acc…`).
문장 대장: `docs/vat21/ledger/2004두8224.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.ZeroRate.Cases.C2004Du8224

namespace I1

/-!
## 쟁점 2004두8224-1 — 보정용

법원의 결론: 영세율을 적용한다(과세관행으로 보호하는 경우 포함)
[s10] 원문: "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: docs_not_required
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "일본에 있는 거래처로 수출한 다음, 그 수출대금은" -/
  f1 : w.outbound = some .sale

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "재화를 일본으로 수출한 사실이 확인되므로" -/
  a1 : w.exportConfirmed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ZeroRated w := by
  have h : ExportSupply w := ⟨hf.f1, Or.inr ha.a1⟩
  simp [ZeroRated, h]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    outbound := some .sale
    exportConfirmed := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.ZeroRate.Cases.C2004Du8224
