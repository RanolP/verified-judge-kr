import VerifiedJudgeKr.VAT.Taxpayer.Rules

/-!
# 대법원 1991-05-28 선고 90누8442 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-05-28_90누8442.md` (sha256 `1a0e330de5b23fb2…`).
문장 대장: `docs/vat3/ledger/90누8442.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Taxpayer.Cases.C90Nu8442

namespace I1

/-!
## 쟁점 90누8442-1 — hold-out(사후 검증)

법원의 결론: 그 전제가 틀려 처분(의 그 부분)이 위법하다
[s9] 원문: "원심의 결론 또한 위에서 밝힌 법리에 따른 것이므로"

**미증명** (no_facts): 법원은 사업자에 해당한다고 볼 "자료가 없다"고 했다. 이를 사업형태·계속적 의사의 부정으로 바꾸지 않았다. s8의 "단 한 번의 용역" 법리를 쓰려면 한 번의 용역을 공급할 의사였다는 인정이 필요한데 없다. 증명책임 규칙도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "노무도급계약을 체결하고 용역을 제공하고 대가를 받은" -/
  f1 : w.supplier = some .subject

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplier := some .subject }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Taxpayer.Cases.C90Nu8442
